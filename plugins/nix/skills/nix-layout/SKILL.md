---
name: nix-layout
description: Decides where Nix code goes and how it is written, in system configs and in flakes inside software repos. Use when adding a package, module, host, script or flake.
allowed-tools: Read Grep Glob Edit Write
disable-model-invocation: false
metadata:
  author: Luis Quiñones
  version: "1.0.0"
  category: nix
---

# Nix layout

## Rule zero

In an existing repo, its own layout wins. Fill gaps with this skill. Never move
files the task did not ask to move. The repo's `AGENTS.md` or `CLAUDE.md`
outranks this skill.

One misplaced file is not a layout. If the task touches it, name the mismatch
and the path it belongs at. If the task is to bring the repo in line with these
conventions, check where each file lives as well as what it contains, and move
what is misplaced.

## Pick the layout, then read one reference

| The repo has | Layout | Read |
|---|---|---|
| separate system and home trees, a standalone `homeConfigurations` output | split config | [split-config.md](references/split-config.md) |
| `flake-parts` and files declaring `flake.modules.<class>.<name>` | dendritic | [dendritic.md](references/dendritic.md) |
| a `flake.nix` in a repo about some software | project flake | [project-flake.md](references/project-flake.md) |
| hosts built with plain `nixosSystem` or `darwinSystem` from a flat `configuration.nix`, home-manager as a module | flat host config | keep it flat: `modules/<name>.nix`, `overlays/nixpkgs.nix`, `pkgs/<name>/` |
| no `flake.nix` (channels, npins, `default.nix`) | non-flake | keep it; the rules below still apply |

A new host repo is dendritic. A new flake in a software repo is a project flake.
Split config is for one large workstation config that outgrew dendritic.

## Which repo gets the change

Change only the repo whose hosts use the result. A repo consumed by others as a
flake input is not a shared library: add a package there only when its own
hosts use it too.

## Getting software

Take the first rung that works:

1. nixpkgs has the package or a module (`services.<name>`): use it.
2. Configure it through the module's options.
3. Bump a version, fix a hash or skip checks with an attribute override in the
   overlay: `overlays/nixpkgs.nix` in any host config, the overlay in
   `flake.nix` or `nix/package.nix` in a project flake. A module may import
   that file into `nixpkgs.overlays`; it does not define overrides itself.
4. Change behavior with a `.patch` file (the `nix-patch` skill).
5. Not in nixpkgs: package it under `pkgs/third-party/<name>`.
6. Own software: `pkgs/<name>/`, self-contained, its modules inside it.

Patch, do not wrap. A wrapper is allowed only for:

- `wrapProgram` inside a derivation you own, to put runtime deps on PATH;
- binary-only upstream code with no source to patch;
- config upstream reads only from env or flags, when no module option sets it.

## Scripts

1. No script: put the command in the option itself (`ExecStart`, a keybind, a hook).
2. One command: inline it.
3. Several commands: `writeShellApplication` with `runtimeInputs`. It puts
   them on PATH (`inheritPath = false` drops the rest), sets strict mode and
   shellchecks at build time. Not `writeShellScript(Bin)`, which has neither;
   keep that for non-bash or sourced scripts.
4. Real logic (parsing, state, long loops): a compiled program in
   `pkgs/<name>/`, not an interpreted script.

## Style

- Package lists: `with pkgs; [jq go ripgrep]`, scoped to the list. Not
  `[pkgs.jq pkgs.go]`, and never `with pkgs;` over a whole file.
- New flakes: per-system attrs from `lib.genAttrs` or flake-parts `systems`,
  not flake-utils.
