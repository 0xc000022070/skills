---
name: nix-upgrade
description: Upgrades nixpkgs, home-manager and nix-darwin in a flake, fixes what breaks, deploys, and reports security fixes and news against the config. Use when asked to upgrade or bump the system.
allowed-tools: Read Grep Glob Edit Bash(nix:*) Bash(gh:*) Bash("${CLAUDE_SKILL_DIR}/scripts/stale-inputs.sh" *) Bash(jq:*) Bash(git log:*) Bash(git diff:*) Bash(df:*)
disable-model-invocation: false
metadata:
  author: Luis Quiñones
  version: "1.0.0"
  category: nix
---

# Nix upgrade

## Preferences

Default to the newest rev of every input and fix forward. Pin back only with
the user's approval.

## Detect

```sh
uname -s; hostname
for c in nixos darwin home; do nix eval --json ".#${c}Configurations" --apply builtins.attrNames 2>/dev/null; done
```

The host decides the deploy (the `nix-rebuild` skill). A flake that consumes
another of the user's repos as an input: upgrade that one first. No match or
several: ask.

## Before

Tell the user, then proceed. Stop only if a disruption applies.

- Uncommitted changes here and in any consumed repo. Name the ones not yours.
- Pins, patches and local packages the bump may obsolete.
- Switch disruptions: GPU driver or kernel (reboot), compositor config (reload),
  pinentry (gpg cache dropped), the network daemon on a remote host (session drops).
- Which inputs move, that sudo is needed, that aarch64-darwin builds from source.
- `df -h /nix`: the build needs room for a second closure. Short: read
  [space.md](references/space.md) first.
- Stale inputs by commit count: `"${CLAUDE_SKILL_DIR}/scripts/stale-inputs.sh"`
  (needs `jq`, `gh`). Skip plumbing
  (`systems`, `flake-parts`). Offer app inputs at least 2 weeks or 50 commits
  behind, with numbers; bump only the ones picked.

## Bump and build

1. Record the old revs from `flake.lock` and list its root inputs; `nix flake
   update <name>` only warns on a name that does not exist.
2. NixOS: `nix flake update nixpkgs home-manager`. Darwin: `nixpkgs nix-darwin
   home-manager`, then inputs from other repos this config consumes.
3. Build with `--keep-going` and a kept out-link; `--no-link` results were GC'd
   before the switch:
   ```sh
   nix build --keep-going --out-link /tmp/up .#nixosConfigurations.<host>.config.system.build.toplevel \
     .#homeConfigurations.<user>.activationPackage > /tmp/up.log 2>&1; echo "build:$?"
   ```
   Darwin: `nix eval --raw .#darwinConfigurations.<host>.config.system.build.toplevel.drvPath`
   catches removed options from Linux unless IFD needs Darwin; the build runs
   on the Mac.
4. Fix breakages at their cause with `nix-triage` and `nix-patch`. Check the
   repo's notes for known breakages first.
5. Deploy with `nix-rebuild`. `rm /tmp/up /tmp/up-*` after; they are GC roots.

## After

Overlay review and the news report: [after.md](references/after.md).

## Rollback

`git checkout <old> -- flake.lock`, or `nix flake lock --override-input <input>
github:<owner>/<repo>/<rev>`. Or undo the config change and switch again.
