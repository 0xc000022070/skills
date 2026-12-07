# JS / React Native / Expo

## Measure

Metro does not tree-shake: a barrel import ships the whole package. Export
with sourcemaps as plain JS so byte offsets match the map:

```sh
APP_VARIANT=development pnpm exec expo export --platform android \
  --source-maps --no-bytecode --output-dir <scratch>/export
perl <this skill dir>/scripts/metro-sizes.pl <export>/_expo/static/js/android/<bundle>.js
```

The map is an index map (`sections[]`, one per module); VLQ `mappings`
parsing does not apply. The script needs `jq` and `perl`.

Bytes and modules for one package or chain, grouped by subpath:

```sh
perl <this skill dir>/scripts/metro-sizes.pl <bundle>.js '<source-regex>'
```

Many modules for a small API surface means a barrel or locale import. To find
who imports a heavy transitive package, grep the importing module paths in the
map's `sourcesContent` or `rg` the package name under
`node_modules/.pnpm/*/node_modules/<direct-dep>`.

Web bundlers: emit sourcemaps, then `source-map-explorer` or the bundler's
visualizer.

## Levers

- **Import paths.** Rewrite barrel imports to per-module paths, then ban the
  barrel with the linter's restricted-imports rule and a reason message.
  Prove the rule fires with a throwaway file (`rm -f` it in a finally step)
  and confirm CI runs the lint. Check that test-file overrides do not switch
  the rule off where it matters.
- **Transitive chains.** A tiny direct dependency can drag a large chain
  through an optional feature (`react-native-qrcode-svg` pulled ~490 KB of
  CSS parsing through `react-native-svg/css` for a logo nobody passed).

## Known wins and traps

- `date-fns`: per-function `date-fns/<fn>` and `date-fns/locale/<code>`
  (1155 KB → 47 KB).
- Sentry browser/replay and `react-native-svg/css` bloat from their own entry
  files when imported directly; only an alias, a patch or dropping the
  importer helps.
- `libphonenumber-js` `min/exports/*` is not in its `exports` map.
- `zod/mini` is a different API. zod v4 classic ships every locale.

## Classify

JS-only vs native: `android/`, `ios/`, a podspec, `expo-module.config.json`.
Peers: `jq .peerDependencies node_modules/<dep>/package.json`.

## pnpm

- `nodeLinker: isolated`: peers another package needs stay declared at the
  root; transitive imports the app reaches directly fail to resolve.
- Patches live in `pnpm-workspace.yaml`. `minimumReleaseAge` applies to
  `add`, not to `outdated`.
- pnpm rewrites `package.json` formatting (arrays such as `buildFromSource`)
  on every `add`/`remove`; restore it each time.
- After a rebase that conflicts in `pnpm-lock.yaml`, take the target's lock
  and run `pnpm install --lockfile-only`, then `pnpm install
  --frozen-lockfile` must pass.
- A `trustPolicy: no-downgrade` failure ("high-risk trust downgrade") on a
  package already in the lock blocks every resolve. Report it with the
  package's provenance history; do not disable the policy.
- Linters through `pnpm exec`: the exit wrapper hides diagnostics; redirect
  output to a file and grep it for the rule name.
- Exclude agent worktrees (`.claude/worktrees`) from test discovery if they
  exist.

## Upgrades (Expo)

- `pnpm exec expo install --check` decides SDK-pinned versions; do not bump
  them by hand. react, react-dom and @types/react move with react-native.
- Native modules and patched packages: defer without a device run.
