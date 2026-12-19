---
name: upgrade-deps
description: Upgrades a project's dependencies across JS, Rust/cargo, Go, Dart/Flutter pub and Nix flake inputs. Takes every patch and minor, takes majors only when the first argument is majors, gates each step on the project's own checks and reports a verdict per package. Use when asked to update, bump or upgrade dependencies.
argument-hint: "[majors]"
allowed-tools: Read Grep Glob Edit Bash(pnpm:*) Bash(npm:*) Bash(yarn:*) Bash(bun outdated:*) Bash(bun update:*) Bash(cargo:*) Bash(go:*) Bash(gofmt:*) Bash(govulncheck:*) Bash(dart:*) Bash(flutter:*) Bash(nix:*) Bash(curl:*) Bash(gh api:*) Bash(git status:*) Bash(git diff:*) Bash(git log:*) Bash(git add:*) Bash(git commit:*)
disable-model-invocation: false
metadata:
  author: Luis Quiñones
  version: "1.0.0"
  category: dependencies
---

# Upgrade dependencies

Arguments: `$ARGUMENTS`. First argument exactly `majors` (or the request
says to take majors): majors may be taken. Otherwise majors are reported,
never taken. Never ask; these rules decide.

Ecosystem recipes (commands, holds, audits):
[js.md](references/js.md), [rust.md](references/rust.md),
[go.md](references/go.md), [dart.md](references/dart.md). Read the one that
matches first. A polyglot repo: one pass per ecosystem. A project's own
dependency-update notes win over this skill.

A flake that defines `nixosConfigurations`, `darwinConfigurations` or
`homeConfigurations` is a system config: out of scope; say so and stop.

## 0. Baseline the gates

Run every gate on the starting commit: format, typecheck, lint, tests, the
shipping build, the advisory audit. CI's gates are authoritative. A gate that
fails at baseline or cannot run leaves the packages it covers unverified;
later only new failures count.

## 1. Inventory

Per package: current, newest of the current major, newest overall, its
publish time (the recipe says where), and the advisories open against the
current and target versions. OSV in one call:
`curl -s https://api.osv.dev/v1/querybatch -d
'{"queries":[{"version":"<v>","package":{"name":"<name>","ecosystem":"<eco>"}}]}'`.

"Newest" is the newest stable release that is not yanked, retracted or
deprecated. In 0.x the minor is the major; in Go a new `/vN` path is a major.

Nix flake inputs: `nix flake update <input>` (older Nix: `nix flake lock
--update-input <input>`) counts as a minor; `published` is the locked
`lastModified`, advisories `n/a`. Changing a ref in `flake.nix` (release
branch, tag) is a major.

## 2. Take

- **Patch and minor**: the newest, in one batch per ecosystem, gated.
- **Major**: only with `majors`, and only when all hold:
  1. published at least 3 days ago by the registry's timestamp;
  2. no open advisory against it;
  3. its changelog read (a docs tool if present, else the registry source or
     GitHub releases) and the breaking changes fixed at the call sites;
  4. the gates pass with it.
  One major per commit. Otherwise keep the newest of the current major.
- **Hold** pre-releases, what moves in lockstep with a framework, SDK or
  toolchain, and exact pins; the recipes list them.
- Never bypass a supply-chain policy (release age, trust policy, audit) to
  take a version; hold it and name the policy.

## 3. Apply

- Use the package manager, then read the manifest and lockfile diff:
  transitive bumps, downgrades and reformatting ride along. A transitive
  major gets its own report row.
- A local patch the new version makes obsolete: diff upstream's code against
  the patched code and report every difference before dropping the patch.
- Built with Nix: update the fixed-output hash (`vendorHash`, `cargoHash`,
  `npmDepsHash`, pnpm deps hash) from the mismatch and build the package.
- A dependency feeding codegen: regenerate and diff the output.
- Fix test mocks and stubs the new version breaks.

## 4. Gate

Run the step 0 gates after each batch and each major. A batch that breaks a
gate: bisect it; the culprit goes back to its current version and the run goes
on with the rest. Rerun a timeout before calling it a failure.

Unverified (a gate failing at baseline, missing, or a native change with no
device): a patch or minor is taken as `taken, unverified: <gate>`; a major is
held.

## 5. Land

One commit for each ecosystem's patch and minor batch, one per major, the
body listing packages and versions. Stage only the files this run changed, by
name. Nothing taken: no commit.

## Report

One row per package with a newer version or a hold; already current ones are left out:

| package | ecosystem | from | to | kind | published | advisories | verdict |
|---|---|---|---|---|---|---|---|

`advisories`: every OSV id open against the current or target version, or
`none`. `verdict`: `taken`, `taken, unverified: <gate>`, or `held:
<reason>` (major not requested, too new, advisory, policy, lockstep, a
failing gate and which). Below it: the audit count before and after, and the
gates with their result.
