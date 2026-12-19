# JS / pnpm / Expo

Use the manager whose lockfile exists. npm (`npm outdated`, `npm update`),
yarn (`yarn up`) and bun (`bun update`) follow the same rules; the notes
below are pnpm's.

## pnpm

- Publish time: `pnpm view <name> time --json`. OSV ecosystem: `npm`.
- Batch: `pnpm up -r` stays inside the declared ranges and updates
  `catalog:` entries in `pnpm-workspace.yaml`. `--latest` crosses majors:
  only with `majors`, one package at a time (`pnpm up -r --latest <name>`).
- `pnpm outdated` may list versions `minimumReleaseAge` will refuse.
- Keep root dependencies that exist only to satisfy peers.
- Patches live in `pnpm-workspace.yaml` (or `pnpm.patchedDependencies` in
  `package.json`); a bumped patched package needs its patch re-made or
  dropped.
- pnpm may reformat `package.json`; restore unrelated formatting.
- A `trustPolicy: no-downgrade` failure ("high-risk trust downgrade") blocks
  every resolve. Report it with the package's provenance history; do not
  disable the policy.
- Audit: `pnpm audit` before and after.

## Expo

- `pnpm exec expo install --check` decides SDK-pinned versions; do not bump
  them by hand. react, react-dom and @types/react move with react-native.
- Native modules and patched packages: unverified without a device run.
