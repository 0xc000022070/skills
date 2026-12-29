---
name: nix-patch
description: Changes upstream software with an intent-named .patch wired through an overlay, made from a temporary clone. Use when asked to patch a package or change how a program behaves.
allowed-tools: Read Grep Glob Edit Write Bash(git clone:*) Bash(git log:*) Bash(nix:*)
disable-model-invocation: false
metadata:
  author: Luis Quiñones
  version: "1.0.0"
  category: nix
---

# Nix patch

Change upstream software with a `.patch` file applied through an overlay. Not
a wrapper, not a vendored package.

## Where things go

| Layout (see `nix-layout`) | Patch | Wiring |
|---|---|---|
| host config (split, dendritic or flat) | `overlays/patches/<pkg>/<intent>.patch` | `overlays/nixpkgs.nix` |
| project flake | `nix/patches/<pkg>/<intent>.patch` | the overlay in `flake.nix` or `nix/package.nix` |

- The file name states what the patch makes the program do
  (`show-worktree-path.patch`), never a ticket, a date or `fix.patch`.
- Append to `patches` in an `overrideAttrs` block. Reuse the package's block if
  there is one.
- When other repos consume this overlay, the patch applies there too. Never
  duplicate it in a consumer.

## Steps

1. Clone upstream to `./<name>` in the repo root. It is a reference copy: never
   commit, package or wire it in.
2. Check out the exact rev nix builds, from `flake.lock` or the package's `src`,
   and apply the `patches` the package already has. A patch made against
   another tree fails at `patchPhase`. No git source: `nix develop .#<attr>`,
   then `unpackPhase` and `patchPhase`.
3. Edit the clone, then `git -C ./<name> diff > <patch path>`. One intent per
   patch; split a change that does two things.
4. Add the path to the package's `patches`.
5. Updating a patch: regenerate it from the clone. Never hand-edit hunks.
6. Build only that package: `nix build .#<attr>`.
7. Commit with the scope sibling patches use: `git log --oneline -- <patch dir>`.
8. Delete the clone, or say it is still there.

## Not this skill

A version bump, a hash fix or a disabled check is an attribute override, with no
patch file. It still goes in the wiring file from the table above, not in a
module.
