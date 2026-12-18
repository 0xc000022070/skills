---
name: optimize-deps
description: Cuts what dependencies cost in JS/pnpm, Rust/cargo and Go projects. Measures each one's share of the shipped artifact, then drops, swaps or bumps it with before/after numbers. Use to shrink a bundle or binary, speed up a build, prune libraries, clear advisories or upgrade outside Nix.
allowed-tools: Read Grep Glob Edit Bash(pnpm:*) Bash(cargo:*) Bash(go:*) Bash("${CLAUDE_SKILL_DIR}/scripts/go-sizes.sh" *) Bash("${CLAUDE_SKILL_DIR}/scripts/metro-sizes.pl" *) Bash(git diff:*) Bash(git log:*)
disable-model-invocation: false
metadata:
  author: Luis Quiñones
  version: "1.0.0"
  category: dependencies
---

# Optimize dependencies

Bytes first, usage counts second. One heavy import path or backend usually
outweighs every small removal combined.

Ecosystem recipes (measuring, levers, upgrade rules):
[js.md](references/js.md), [rust.md](references/rust.md), [go.md](references/go.md).
Read the one that matches before step 1. A polyglot repo: one pass per ecosystem.

Builds are heavy. Run one build at a time; never two cargo/gradle/metro builds
in parallel.

Skill dir: `${CLAUDE_SKILL_DIR}`; references write it as `<skill-dir>`.

## 0. Baseline the gates

Before changing anything, run every gate on the starting commit: format,
typecheck, lint, tests, the shipping build, the advisory audit. Record what
already fails. Afterwards compare against that record, not against zero.
Check which gates CI runs; those are authoritative.

## 1. Measure

Build the artifact that ships, with whatever the recipe needs to attribute
bytes per dependency. Keep the exact command; every after-measurement reuses it.

Record total size and, per dependency, bytes, share and unit count (modules,
packages, crates). Note build time and dependency count when build cost matters.
Count only bytes that ship: on-disk size, not BSS or memory-only tables.

## 2. Inventory

- Read the manifests and lock-level config: overrides, patches, pins, feature
  flags, build-script allowlists, fixed-output hashes in Nix files.
- Per dependency: call sites and the symbols used.
- Who pulls it in: the direct dependency that drags a heavy transitive one.
  The second-biggest win is usually a transitive chain behind one call site.
- Classify per the recipe (native/FFI vs pure, peer, polyfill, feature-gated).

## 3. Decide

Rank by bytes from step 1. Pull the ecosystem's lever before the library:

- JS: the import path (barrels, locales).
- Rust: features and backends (`default-features`, the crypto/TLS backend
  already linked elsewhere).
- Go: a standard library package that is already linked costs 0 bytes.

**Drop or replace with in-repo code** when all hold:
- pure code (no native/FFI), 1–2 symbols or a few call sites;
- the replacement is ≤ ~50 lines, or something already linked covers it
  (stdlib, another direct dependency, or the library's own dependency, which
  then becomes direct);
- the saving is ≥ ~0.5% of the artifact. Below that, new code is not worth it
  even when every other rule holds.

**Patch instead** when the cost sits in one internal file of the library and
the repo already carries patches; replace when the used surface is tiny.

**Keep** native modules, peers another package needs at the root, and
polyfills whose consumer cannot be verified without a device.

**Leave alone** when the cost is inside the library's own entry and only a
resolver alias would help, when the lighter path is private (not exported),
or when the lighter variant is a different API that the call sites in use do
not fit. A near drop-in that covers every call site in use is a swap, not a
rewrite.

**Never trade security for bytes**: no weaker crypto, TLS without post-quantum
key exchange, or dropped validation.

Present one ranked list with numbers, size candidates and upgrades in separate
sections; the user picks. With no user available, apply these rules and record
the list.

## 4. Upgrade

- Patch and minor: in batches, each gated by the step 0 gates.
- Major (in 0.x, a minor counts as major; in Go, a new `/vN` import path):
  one package per commit, only if published ≥ 3 days ago by the registry's
  timestamp and with no open advisory (OSV: `curl -s https://api.osv.dev/v1/query
  -d '{"version":"<v>","package":{"name":"<name>","ecosystem":"<eco>"}}'`).
  Read its changelog (Context7, else the registry source or GitHub releases).
- Hold what moves in lockstep with a framework or SDK, and exact pins that
  need a device or codegen run; the recipe lists them.
- Read the lockfile diff of every batch: transitive minors and downgrades ride
  along.
- Run the ecosystem audit before and after; report the delta.

## 5. Apply

- Use the package manager, then diff the manifest and lockfile; managers
  reformat and pull extras.
- Rewrite call sites; fix test mocks and stubs that named the old package.
- A replaced patched dependency loses its patch entry.
- A repo built with Nix: update the fixed-output hash (`vendorHash`,
  `cargoHash`, `npmDepsHash`, pnpm deps hash) from the mismatch and build
  the package. A frozen-lockfile install must pass.
- A dependency feeding codegen (FFI bindings, API clients): regenerate before
  and after and diff the output.

## 6. Verify

- **Equivalence before swapping.** Run old and new side by side on the
  project's real inputs and compare output byte for byte. Compute expected
  values by running the original, never by hand. Store large outputs as a
  sha256. Random outputs: compare shape and invariants instead.
- The step 0 gates; only new failures count. Run affected test suites, then
  the full suite once at the end; rerun a timeout before calling it a failure.
- Native changes and visual replacements need a device run; defer and say so
  when none is available.
- An independent reviewer subagent hunts regressions and false positives.
- Re-measure with the step 1 command. Report before/after: total, each touched
  dependency, audit count.

## 7. Land

One commit per logical change, files staged by name. Never bypass a
supply-chain policy (trust policy, release age, audit) to land; report it.
