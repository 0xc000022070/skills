# A flake inside a project repo

The repo is about some software; Nix only packages and deploys it.

```
flake.nix          inputs and outputs wiring; no derivation bodies
flake.lock
nix/package.nix    callPackage style, upstreamable to nixpkgs as is
nix/module.nix     NixOS or home-manager module, when the project ships a service
nix/devshell.nix
nix/patches/<pkg>/<intent>.patch
```

- Skip any file the project does not need. A flake with only a package has
  only `nix/package.nix`.
- Outputs: `packages.<system>.default`, `overlays.default`, and
  `nixosModules.default`, `homeModules.default` or `darwinModules.default`
  when a module exists.
- `package.nix` takes its deps as arguments and reads no flake inputs.
- Systems from `lib.genAttrs` rather than flake-utils.
