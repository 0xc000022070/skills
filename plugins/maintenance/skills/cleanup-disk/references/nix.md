# Nix

Applies to NixOS, nix-darwin, and Nix on any other distribution.

## Collect

- Pruning generations (the tier 2 flags below) is separate for root and for each
  user. Root's run prunes the profiles under
  `/nix/var/nix/profiles`. It does not reach `~/.local/state/nix/profiles`, where
  standalone home-manager and `nix profile` keep generations. Until both run,
  those stay pinned.
- Respect the retention already configured (`nix.gc.options`). Plain
  `nix-collect-garbage` removes only unreachable paths: tier 1. On a builder or
  a slow board, look through `nix-store --gc --print-dead` first for kernels and
  images that would take hours to rebuild.
- `--delete-older-than <N>d` and `-d` remove rollback targets: tier 2, unless
  the configured policy already does the same.
- GC also removes `--no-link` builds and `.drv` files. Root what is still needed:
  `nix-store --realise <path> --add-root <link>`.
- Do not move an indirect root. GC stops seeing it; create it again instead.

## Measure the real gain

With store optimisation, dead paths share files with live ones, so summed sizes
overstate the gain. This counts only blocks whose links are all dead. It needs GNU
find 4.9 or later. macOS does not ship it: use `nixpkgs#findutils`, or skip the
estimate and compare `df` afterwards.

```sh
nix-store --gc --print-dead 2>/dev/null | tr '\n' '\0' \
  | find -files0-from - -type f -printf '%i %n %b\n' \
  | awk '{c[$1]++; n[$1]=$2; b[$1]=$3}
         END {for (i in c) if (c[i] >= n[i]-1) t += b[i]; printf "%.1f GiB\n", t*512/2^30}'
```

## When GC frees little

Something pins the store:

```sh
nix-store --gc --print-roots | grep -v -e '^/proc' -e censored
nix --extra-experimental-features nix-command path-info -Sh <store-path>
```

The store path is the right side of each `->`.

- `result` links and unused `.direnv` directories: tier 2. A link may hold a
  kernel or an image that takes hours to rebuild.
- Old system, home-manager and `nix profile` generations.
- Running processes: they keep their paths until they exit.

## Sources of growth

- `nix develop path:.` copies the whole directory into the store, ignored files
  included, again after every change. Use the flake from a git checkout.
- Repeated image, VM test and cross builds.
- A failed or interrupted build can leave its build directory behind. Do not
  clear the configured `build-dir` while the daemon is building.

## Per platform

- **NixOS:** a full `/boot` comes from too many generations. With approval, delete
  old system generations as root, then run
  `/run/current-system/bin/switch-to-configuration boot` to rewrite the entries.
  Keep the booted system. `configurationLimit` on the boot loader prevents it.
- **macOS:** `/nix` is its own APFS volume but shares the container's free space.
  GC can stop with "Operation not permitted" on dead `.app` bundles: the process
  that deletes them needs the App Management or Full Disk Access permission.
- **Other distributions:** Nix and the system package manager each need their own
  pass.

If the disk is at 0 bytes, GC itself may fail. Free something outside the store
first.

Never delete from `/nix/store` with `rm`.
