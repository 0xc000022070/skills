# Remote NixOS

Evaluate locally, build and activate on the target:

```sh
printf '%s\n' "$PW" | nixos-rebuild switch --flake .#<host> \
  --build-host <host> --target-host <host> --sudo --ask-sudo-password \
  > /tmp/remote.log 2>&1; echo "remote:$?"
```

- A target of another architecture (an aarch64 board from an x86_64 laptop)
  builds on itself. Do not build its closure locally without binfmt.
- nixos-rebuild-ng re-executes itself from the target config; for another
  architecture that runs emulated and hangs. Pass `--no-reexec`.
- The password pipe works only without a controlling TTY (getpass reads
  `/dev/tty` first). `--sudo` needs 25.11+; 26.11 renames it `--elevate=sudo`
  and keeps the alias.
- A small board is slow. Check `ssh <host> 'pgrep -a nix'` before starting; a
  running build makes a second one crawl.
- home-manager as a NixOS module deploys with the same switch.
- Verify: `ssh <host> 'readlink /run/current-system; systemctl --failed'`.
- ssh hanging after "Server accepts key" is often an agent waiting on a
  pinentry nobody sees. With the user away, use `-o IdentityAgent=none -o
  BatchMode=yes`, also in `NIX_SSHOPTS`.
