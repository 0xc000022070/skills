---
name: nix-triage
description: Diagnoses a pasted Nix build failure or eval warning, names the failing derivation and what pulls it in, and picks a fix without running the build. Use when the user pastes a Nix error.
allowed-tools: Read Grep Glob Edit Bash(nix:*) Bash(nix-store:*) Bash(gh:*) Bash(git log:*)
disable-model-invocation: false
metadata:
  author: Luis Quiñones
  version: "1.0.0"
  category: nix
---

# Nix triage

The user pastes a failing `nixos-rebuild`, `home-manager switch`,
`darwin-rebuild` or `nix build` output, or an eval warning. Find the cause and
fix it without running the build: a full build can take 30 minutes.

## Steps

1. Read the log from the bottom up. Name the first derivation that failed, not
   the dependents listed after it.
2. Find the config path that pulls it in: `nix why-depends --derivation
   .#<toplevel> <drv>` (without `--derivation` it builds first), `nix-store -q --referrers` on the failed `.drv`, or grep the
   repo. Report the chain: `pdal <- gdal <- qgis <- home/modules/...`.
3. Check upstream: read the locked rev in `flake.lock`, then the input's newer
   commits, issues and PRs (`gh`). A fix after the locked rev means the bump is
   the fix.
4. Pick one fix, in this order:
   - **Bump** the one input that carries the fix (`nix flake update <input>`).
   - **Patch** a small code issue: the `nix-patch` skill.
   - **Override** a hash mismatch, a flaky test (`doCheck = false`) or a missing
     flag, in the repo's overlay (path: the `nix-layout` skill).
   - **Comment out** the package with `# until <issue/PR> is fixed`, only when
     nothing uses it.
5. Eval warnings: find the source with `--show-trace`. Fix it in this repo or
   name the input that owns it. Never patch an input to silence a warning.
6. Say which fix and why, then stop. Deploying is the `nix-rebuild` skill, and
   only when asked.

## Rules

- Fix only the reported failure. A second failure behind it is a new report.
- Find store paths with `nix path-info .#<attr>`. Never `ls /nix/store | grep`.
- Darwin: evaluate anywhere unless IFD needs Darwin; build on a Mac.
