# Rust / cargo

Export `CARGO_BUILD_JOBS=4` and a stable `CARGO_TARGET_DIR`; never run two
cargo builds at once.

## Measure

- Shipped size: build the release binaries/libs that ship, `strip -o` copies.
- Per crate: `CARGO_PROFILE_RELEASE_STRIP=false cargo bloat --release --crates
  [-p <bin> | --lib]`. A profile with `strip = true` leaves bloat nothing to read.
- Duplicates: `cargo tree -d -e normal --target all`.
- Build cost: cold `cargo build --release` time in a fresh target dir with a
  warm registry, and the crate count in `Cargo.lock`.
- Cross-compiled artifacts (Android/iOS cdylibs): the host build is a proxy;
  say so.

## Levers

- **Features and backends first.** `default-features = false`, and pick the
  backend already linked elsewhere (e.g. jsonwebtoken on `aws_lc_rs` when
  rustls already links aws-lc-rs drops the whole RustCrypto stack).
  Feature unification across the workspace decides what actually builds.
- Unused: `cargo machete` (stable), `cargo udeps` (nightly).
- Remove with `cargo remove`.
- Do not swap the TLS provider to ring for size: it loses post-quantum hybrid
  key exchange.

## Equivalence

For a backend or major swap, a throwaway crate depending on both versions
under renamed packages (`old = { package = "<crate>", version = "<v>" }`)
compares outputs. Hash tokens and secrets in-shell; tool output may redact them.

## Upgrades

- `cargo update` for the semver-compatible batch; `cargo update -p <name>
  --precise <v>` for one crate.
- In 0.x the minor is the major.
- Hold crates that must match a framework's transitive version (e.g.
  tungstenite with axum) and exact pins (`=x.y.z`, uniffi).
- Changelogs: Context7 often lacks crates; read CHANGELOG in
  `~/.cargo/registry/src/*/<crate>-<v>/` or `gh api repos/<o>/<r>/releases`.
- Audit: `cargo audit` before and after.
- Codegen (uniffi): regenerate bindings before and after and `diff -r`.
- Nix `cargoLock.lockFile` needs no hash, but git dependencies need
  `outputHashes`; `cargoHash` needs the mismatch dance.

Check the project for its own deps-update skill or routine first; its rules win.
