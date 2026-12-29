# Split config

One large workstation config where NixOS and home-manager are separate outputs
deployed separately.

```
flake.nix                   wiring; host and user metadata may sit in a data file
system/hosts/<host>/
system/modules/<area>/      NixOS modules (boot, core, desktop, fs, hardware, programs)
system/options/
home/modules/<area>/        home-manager modules
home/options/
home/profiles/<user>/
overlays/nixpkgs.nix        overrides and patch wiring
overlays/patches/<pkg>/<intent>.patch
pkgs/<name>/                own software, with hm-modules/ and nixos-modules/ inside
pkgs/third-party/<name>/
lib/, secrets/
```

- A package's modules live in `pkgs/<name>/hm-modules` or `nixos-modules`,
  not under `home/modules`.
- `pkgs/` and `overlays/` may be flakes of their own that other repos consume.
  An overlay patch then applies on every consumer; never copy it into them.
- The system switch does not deploy home. Say which deploy a change needs (the
  `nix-rebuild` skill).
- Do not copy the system/home split into small repos. `overlays/` and `pkgs/`
  keep the same paths there.
