# Dart / Flutter pub

Flutter projects: `flutter pub` in place of `dart pub`.

- `dart pub outdated`: Upgradable is reachable within the constraints,
  Resolvable needs a constraint change (a major), Latest is pub.dev's newest.
- Patch and minor: `dart pub upgrade`, then `dart pub upgrade --tighten` so
  the lower bounds in `pubspec.yaml` match what resolved.
- Major: raise that one constraint in `pubspec.yaml` and `dart pub upgrade
  <name>`. `--major-versions` moves every major at once; use it only with
  `--dry-run` to list them. In a workspace both flags rewrite every member's
  pubspec.
- Hold what the Flutter SDK pins (`flutter_test` and `flutter` fix versions
  such as `meta`, `collection`, `vector_math`); they move with the SDK.
  The SDK constraint (`environment: sdk`) moves only with the toolchain.
- Publish time: `published` per version in
  `https://pub.dev/api/packages/<name>`. OSV ecosystem: `Pub`.
- Audit: `dart pub get` prints the advisories that affect the resolution.
  Do not add an advisory to `ignored_advisories` to take a version.
- Gates: `dart format --set-exit-if-changed .`, `dart analyze` (or
  `flutter analyze`), `dart test` / `flutter test`; codegen
  (`build_runner`) regenerated and diffed when a builder moved.
- Nix (`buildDartApplication`, `buildFlutterApplication`): regenerate the
  JSON lock the derivation imports from the new `pubspec.lock`; git
  dependencies need `gitHashes`.
