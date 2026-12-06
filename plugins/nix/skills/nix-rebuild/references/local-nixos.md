# Local NixOS

## Home-manager as a NixOS module

One switch deploys both:

```sh
printf '%s\n' "$PW" | sudo -S -p '' nixos-rebuild switch --flake .#<host> > /tmp/sys.log 2>&1; echo "sys:$?"
```

## Standalone home-manager

`homeConfigurations.<user>` is its own output; the system switch does not ship it.

| Changed | Run |
|---|---|
| system modules, a package's `nixos-modules/` | system switch |
| home modules, a package's `hm-modules/`, a package only home uses | home switch |
| packages used by both, overlays, `flake.lock` | both, system first |

```sh
home-manager switch --flake . > /tmp/hm.log 2>&1; echo "hm:$?"
```

## Traps

- After an input bump, root may lack the key for a private `git+ssh` input.
  Run `nix flake archive .` as the user first; root then finds the sources in
  the store.
- `--sudo` and `sudo -v` fail without a TTY; pipe the password to `sudo -S`.
- Waiting on a running system switch: poll `systemctl is-active
  nixos-rebuild-switch-to-configuration`; it vanishes when done, so read the
  result from `journalctl -u` on it. `kill -0` on a root pid returns EPERM.
- Check `readlink /run/current-system`; standalone home-manager also
  `home-manager generations | head -1`.
