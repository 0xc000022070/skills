# Go modules

- Publish time: `Time` in `go list -m -json <mod>@<v>`. OSV ecosystem: `Go`.
- Batch: `go get -u -t ./...`, then `go mod tidy` and `git diff go.mod
  go.sum`: tidy can move unrelated indirect entries. A bump that raises the
  `go` or `toolchain` line is held. `go.work`: one pass per module.
- `go list -m -u all` lists test-only indirect modules outside the build graph;
  filter with `go mod why -m <mod>`. Retracted: `go list -m -u -retracted all`.
- Pseudo-versions (`v0.0.0-date-hash`) have no changelog; a module pinned by
  another direct dependency (MVS) moves with that dependency.
- A major is a new import path (`/vN`): rewrite the imports.
- Gates: `gofmt`/`gofumpt -l`, `go vet ./...`, `go build ./...`,
  `go test ./...`, golangci-lint only if CI runs it.
- Audit: `govulncheck ./...` before and after; not installed: OSV only.
