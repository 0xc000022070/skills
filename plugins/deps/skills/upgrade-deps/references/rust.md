# Rust / cargo

- Publish time: `created_at` in `https://crates.io/api/v1/crates/<name>/<v>`
  (send a User-Agent). OSV ecosystem: `crates.io`.
- Inventory: `cargo update --dry-run --verbose`.
- `cargo update` for the semver-compatible batch; `cargo update -p <name>
  --precise <v>` for one crate. A version requirement in `Cargo.toml` moves
  only for a major. With a pinned toolchain, resolve inside it.
- `rust-version` and `rust-toolchain.toml` are held; a crate that needs a
  newer Rust is held.
- Hold crates that must match a framework's transitive version (e.g.
  tungstenite with axum) and exact pins (`=x.y.z`, uniffi).
- Changelogs: read CHANGELOG in `~/.cargo/registry/src/*/<crate>-<v>/` or
  `gh api repos/<o>/<r>/releases`.
- Audit: `cargo audit` (or `cargo deny check advisories` when `deny.toml`
  exists) before and after; neither installed: OSV only.
- Codegen (uniffi): regenerate bindings before and after and `diff -r`.
- Nix `cargoLock.lockFile` needs no hash, but git dependencies need
  `outputHashes`.
