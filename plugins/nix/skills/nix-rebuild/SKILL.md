---
name: nix-rebuild
description: Deploys a Nix change to a local or remote NixOS or nix-darwin host and proves it is live. Use when asked to rebuild, switch or deploy.
allowed-tools: Read Grep Glob Bash(nix:*) Bash(git status:*) Bash(git diff:*) Bash(readlink:*) Bash(systemctl:*)
disable-model-invocation: false
metadata:
  author: Luis Quiñones
  version: "1.0.0"
  category: nix
---

# Nix rebuild

A change is delivered when it runs on the host, not when it is committed.

## Pick the shape

The repo's `AGENTS.md` or the user's notes name the hosts and their commands.
Use those first. Otherwise:

| Target | Read |
|---|---|
| this machine, NixOS, with standalone home-manager or not | [local-nixos.md](references/local-nixos.md) |
| another NixOS machine over ssh (a board, a server) | [remote-nixos.md](references/remote-nixos.md) |
| a Mac with nix-darwin, here or over ssh | [darwin.md](references/darwin.md) |

A repo that deploys with deploy-rs, colmena or a non-flake entry point: use its
command. The rules and proof below still apply.

Rented servers with provisioning and secrets: the `nix-infra` skill.

## Rules

- Never type or echo a sudo password. Get it from the user's secret mechanism
  and pipe it: `printf '%s\n' "$PW" | sudo -S -p ''`.
- Flakes see only tracked files: `git add` new files. Staging is enough.
- Long builds go to a log with an in-band `echo "x:$?"`. Never pipe a running
  build into `| head`; it kills the build.
- Ask before deploying while another big build runs.
- A switch does not restart what it did not start: user agents that read
  config once (gpg-agent), daemons the compositor spawned. Restart them and say so.
- A kernel or GPU driver change needs a reboot. Say it; do not reboot.

## Prove it

- The new store path is live: `readlink -f` the binary, unit or `/run/current-system`.
- The behavior changed: run the thing.
- `systemctl [--user] --failed` is empty, or name what failed.
- Remove build out-links (`result*`); each is a GC root.
