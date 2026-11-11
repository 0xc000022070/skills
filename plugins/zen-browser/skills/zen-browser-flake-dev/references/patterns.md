# Patterns to copy

When adding anything new, clone the closest existing pattern. Do not
invent new shapes.

## New per-profile option module

Template: `hm-module/keyboard-shortcuts.nix` (simplest complete example:
options → declared JSON → `mkStateUpdater` with a one-line jq filter).
Shape: module file taking `{config, lib, pkgs, ...}`, options via
`setAttrByPath modulePath { profiles = mkOption { type = attrsOf
(submodule ...); }; }`, activation under `config`. Register the import in
`hm-module/default.nix`. Required ids are `types.str` UUIDs supplied by
the user — never generated.

## Activation script contract

Never hand-roll it: every profile state-file writer is an instance of
`mkStateUpdater` (`hm-module/lib/state-writer.nix`); extend the factory.

1. Target file missing → `exit 0` (the browser creates it), or, with
   `initialFile`, install the declared JSON as the file.
2. Running guard → skip with a message. `lsof` on the profile's
   `.parentlock`, per profile. Never reintroduce process-name matching.
3. Backup → transform → non-empty output check → replace → drop backup;
   `restore_and_cleanup` trap restores the backup on any failure.
4. jq merge preserves unknown fields: upsert by id, `*`-merge objects so
   declared keys win and browser runtime state survives, append entries
   with unknown ids. Never rewrite whole structures.
5. Hook: `home.activation.<name>-<profile> = lib.hm.dag.entryAfter
   ["writeBoundary"]`; add the producing script's name to the
   `entryAfter` list when one state file depends on another (e.g.
   live-folders runs after `zen-sessions-<profile>`).
6. Compression: `compressed = true` (default) round-trips through
   `mozlz4a` / `mozlz4a -d`; `false` for plain-JSON files
   (`customKeys.json`). Manual inspection uses `dejsonlz4`.

## Managed-set pattern (flake-fetched content that must be removable)

`hm-module/mods.nix`: keep a `<thing>-nix-managed.json` in the profile
listing what nix installed; on activation diff it against the declared
list and delete de-listed entries from both the JSON registry and the
chrome dir. Sine variant in `sine.nix`. Without this, removing an option
from the config leaks the installed artifact forever.

## Force semantics (three tiers)

Copy from `session/pins.nix` + `session/store.nix`: plain declare (upsert only), `<x>Force` (prune
undeclared entries), `pinsForceAction = "demote"` (soft prune —
reclassify instead of delete, then rewrite `.index` 0..N per workspace).
Any new destructive option needs the demote-style soft alternative when
user data loss is plausible.

## Warnings vs assertions

Both live centrally in `hm-module/default.nix`. Warnings: no-op options,
misconfigurations that degrade (e.g. option ignored for a variant).
Assertions: platform limits, mutually exclusive options (sine × mods),
structural invariants (joinedTabs 2–3 tabs, sizes sum 100). Never inside
feature modules.

## User-overridable defaults

`mkDefault` everywhere the user may want to win: mimeapps values in
`default-browser.nix`, policy defaults (DisableAppUpdate,
DisableTelemetry) in `package.nix`. The `default-browser` VM check
verifies a user override beats the module.

## Package overrides chain (order matters)

`hm-module/package.nix`: unwrapped `.override {policies,
enablePrivateDesktopEntry}` → `applyEnv` overrideAttrs → optional sine
postInstall overrideAttrs → `wrapFirefox {icon}` → wrapper `.override
{extraPrefs, extraPrefsFiles, nativeMessagingHosts}` → optional nixGL.
Insert new hooks at the right layer: files into the lib dir →
postInstall on unwrapped; launcher env → gappsWrapperArgs in preFixup;
prefs/policies → wrapper.

## Test suite

Register in the suites map in `tests/default.nix`; a suite file returns
`{homeModule, testScript}`. Assert cold state first, then wrap with
`wrapWithX11` (Xvfb + 5s real Zen launch) to assert the state file
survives an actual browser run — this is what catches "browser resets the
file on unknown schema" bugs. In-VM inspection: `mozlz4a -d` + `jq` as
the test user. Model: `tests/pins-persistent.nix`.

When file contents are not enough proof (the browser may load the file
and ignore it), drive the live browser: `MOZ_REMOTE_ALLOW_SYSTEM_ACCESS=1
zen-beta --marionette` under Xvfb, then a raw-socket Marionette client in
chrome context reads DOM/manager state and sends key chords. Model:
`tests/keyboard-shortcuts.nix` + `tests/fixtures/keys-probe.pl` (the
`--remote-allow-system-access` flag is rejected; the repo's commit hook
bans Python, so fixtures are Perl/shell).

## Finishing checklist for any option change

`examples/NN-<feature>.nix` (next free number) → `nix run
.#docs-options` → `alejandra <files>` + `deadnix <files>` → targeted
check build. `docs/options.json` is gitignored: regenerate it, never
commit it.
