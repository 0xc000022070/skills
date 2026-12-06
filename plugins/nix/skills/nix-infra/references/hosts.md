# Hosts: install, provision, deploy

## Getting NixOS onto the box

- The provider ships a NixOS image (AWS AMIs, some VPS panels): boot it and
  import its profile, e.g. `"${modulesPath}/virtualisation/amazon-image.nix"`
  on EC2. Do not hand-write a hardware config for it.
- No NixOS image: install over the provider's Linux with nixos-anywhere and a
  disko layout. Check the provider's console access first; a broken network
  config after install is only fixable from there.
- The first SSH key reaches root through the provider (cloud-init, key pair,
  panel). After the first rebuild NixOS owns `authorizedKeys`; keep the key in
  the config or you lock yourself out.

## Repo shape

The Nix side follows `nix-layout`. Next to it:

```
secrets/             agenix
tofu/modules/host/   shared provider resources
tofu/<env>/          one root per environment, its own state and variables.tf
```

Adding a machine is a host file plus its `nixosConfigurations` entry. If it
needs more, the shared module is wrong.

## OpenTofu

- Roots share the module and nothing else. Separate state is what makes a
  staging apply unable to touch prod.
- Never commit tfstate; it holds attributes in plaintext.
- Read every `must be replaced` line before applying.
- Keep the IP in its own resource (EIP, floating or reserved IP) so DNS
  survives a recreated machine.
- Ignore image changes (`lifecycle { ignore_changes = [ami] }` or the
  provider's equivalent). The image matters only at first boot; adopting a new
  one replaces the machine.
- A DNS record carrying non-HTTP ports must not be proxied (Cloudflare
  `proxied = false`).

## Deploying to aarch64 from an x86_64 workstation

The obvious route often does not work:

```sh
nixos-rebuild switch --flake .#<host> --target-host root@<fqdn>   # may be fine
nixos-rebuild switch --flake .#<host> --build-host root@<fqdn>    # trap
```

nixos-rebuild-ng re-executes itself from the nixos-rebuild in the target
config. For an aarch64 target that build runs under binfmt emulation and
evaluation crawls or hangs; it reads like a slow build. Pass `--no-reexec`.

Two routes that do work:

- **Build on the machine.** Ship the tree and rebuild locally there. Robust,
  and the binary cache serves the heavy packages anyway:

  ```sh
  tar czf - --exclude=.git --exclude=.terraform . \
    | ssh root@<fqdn> 'mkdir -p /root/infra && tar xzf - -C /root/infra'
  ssh root@<fqdn> 'NIX_CONFIG="experimental-features = nix-command flakes" \
      nixos-rebuild switch --flake /root/infra#<host>'
  ```

- **Emulate locally**: `boot.binfmt.emulatedSystems = [ "aarch64-linux" ]` on
  the workstation. Slower per build, but keeps the deploy one command.

Never build an application on a small instance. Build it in CI or locally for
`aarch64-linux` and let the host pull the result.

### Small instances cannot evaluate a large closure

A 2 GB machine OOMs during evaluation. Declare swap in the host file — but
note the ordering problem: on a **fresh** instance the swapfile does not exist
until the first successful rebuild, which is the rebuild that needs it. Create
it by hand once:

```sh
fallocate -l 4G /var/swapfile.bootstrap
chmod 600 /var/swapfile.bootstrap
mkswap /var/swapfile.bootstrap && swapon /var/swapfile.bootstrap
```
