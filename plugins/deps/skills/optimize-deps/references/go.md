# Go modules

## Measure

```sh
bash <this skill dir>/scripts/go-sizes.sh <module dir> <./cmd/pkg> <out dir>
```

It prints the stripped binary size (`-trimpath -ldflags="-s -w"`) and writes
`bymod.tsv` (on-disk symbol bytes per module, from `go tool nm -size` mapped
through `go list -deps`), `pkgcount.txt` (linked packages per module) and
`bss-large.tsv`.

- BSS symbols take no file bytes; they cost memory only. The script excludes them.
- nm attribution misses pclntab and type metadata: the real saving is often
  ~2x the attributed one. Report the stripped binary delta as the headline.
- If the project ships through Nix (`buildGoModule`), cross-check the size of
  the built binary.

## Levers

- **Standard library already linked.** `go list -deps` shows whether
  `encoding/json`, `crypto/rand`, etc. are in the graph already; swapping a
  drop-in third-party package for it costs 0 bytes (goccy/go-json →
  encoding/json saved 17%).
- The linker removes dead code per symbol; there are no barrels. Heavy costs
  come from whole subpackages, reflection-heavy APIs and `text/template` method
  calls that disable dead-code elimination.
- Ban a removed module with depguard/gomodguard only if the repo runs
  golangci-lint in CI.
- Classify: cgo vs pure Go, OS-specific files (build tags), std vs third party.

## Apply and verify

- `go mod tidy`, then `git diff go.mod go.sum`: tidy can move unrelated
  indirect entries.
- Gates: `gofmt`/`gofumpt -l`, `go vet ./...`, `go build ./...`, `go test ./...`,
  golangci-lint only if CI runs it.
- Nix: any go.mod change breaks `vendorHash`; take the new hash from the
  mismatch and build.

## Upgrades

- `go list -m -u all` lists test-only indirect modules outside the build graph;
  filter with `go mod why -m <mod>`.
- Pseudo-versions (`v0.0.0-date-hash`) have no changelog; a module pinned by
  another direct dependency (MVS) moves with that dependency.
- A major is a new import path (`/vN`): one per commit.
- Audit: `govulncheck ./...`.
