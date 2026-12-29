# Dendritic

Every `.nix` file under `modules/` is a flake-parts module, loaded
automatically by a collector (import-tree, or the repo's own) next to
`flake-parts.flakeModules.modules`. There is no import list to edit. Upstream:
https://github.com/mightyiam/dendritic.

The tree below sorts by class. Upstream also sorts by feature: one file sets
the nixos, darwin and homeManager parts of a feature at once. Follow the repo.

```
flake.nix                            inputs, the collector, the *Configurations outputs
modules/<class>/hosts/<host>.nix     a host: imports features and profiles by name
modules/<class>/profiles/<name>.nix  a bundle of features
modules/<class>/features/<name>.nix  one concern
modules/options/<class>/<name>.nix   custom option declarations
pkgs/<name>/, pkgs/third-party/<name>/
overlays/nixpkgs.nix                 overrides and patch wiring
secrets/
```

`<class>` is `nixos`, `darwin` or `home`; the module key is `nixos`,
`darwin` or `homeManager`. Some repos keep a flat `modules/<class>/` without
the three subdirectories: follow the repo.

A feature declares one named module:

```nix
{...}: {
  flake.modules.nixos.minecraft = {
    services.minecraft-server.enable = true;
  };
}
```

A host imports it by name:

```nix
{inputs, ...}: {
  flake.modules.nixos.myhost = {
    imports = with inputs.self.modules.nixos; [base minecraft];
  };
}
```

- Adding a feature is one new file plus its name in the host's `imports`.
- Keep the attr name derived from the file name, the way sibling files do.
- `git add` new files; flakes see only tracked files.
- A host becomes a system in `flake.nix` or a module:
  `nixosConfigurations.myhost = lib.nixosSystem { modules = [inputs.self.modules.nixos.myhost]; };`
