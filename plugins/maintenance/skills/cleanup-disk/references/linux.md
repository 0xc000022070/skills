# Linux

## Layout

- `findmnt --real` and `findmnt -t tmpfs`: which paths share a device. With
  bind mounts or an ephemeral root, `/home`, `/nix` and `/tmp` may all sit on one
  disk while `/` is RAM.
- `/tmp` is RAM on some systems and disk on others. Check before counting on
  a reboot to clear it, or on it being free to write to.
- `du -x` stays on one filesystem. It skips other mounts and can count a bind
  mount of the same filesystem twice.
- Inodes run out separately: `df -i`. Usual cause: small files in caches.

## When df and du disagree

- Deleted files still open: `sudo -n lsof +L1`. Restart the owner to release them.
- Files hidden under a mount point.
- btrfs: use `btrfs filesystem usage <mount>`. Snapshots keep deleted data:
  `sudo -n btrfs subvolume list -s <mount>`. Deleting a snapshot is tier 3.
- ZFS: `zfs list -o space`.
- ext4 reserves about 5% for root, so users hit "full" early.

## System data

| Target | Command | Tier |
|---|---|---|
| Journal | `journalctl --disk-usage`, then `sudo -n journalctl --rotate --vacuum-size=<agreed>`. Make it last with `SystemMaxUse` | 2 |
| Core dumps | `coredumpctl list`, `/var/lib/systemd/coredump` | 2 |
| Debian, Ubuntu | `sudo -n apt-get clean` | 1 |
| Fedora | `sudo -n dnf clean packages` | 1 |
| Arch | `sudo -n paccache -rk2` | 1 |
| Orphan packages | the package manager's autoremove, after reading its list | 2 |
| Flatpak runtimes | `flatpak uninstall --unused`; add `-y` once the list is approved | 2 |
| Old snap revisions | `snap list --all`, the `disabled` rows; `sudo -n snap remove <name> --revision=<n>` | 2 |
| Swap files | `swapon --show`; explain, do not delete | 3 |
| Leaked NixOS VM images | `/tmp/nix-vm.*`, with no qemu running | 1 |
| Anything else in `/var/tmp` | it is meant to survive reboots; find the owner | 2 |

## /boot

It is small and fills by itself. Remove old kernels through the package manager,
or old generations on NixOS. Never delete its files by hand, and never remove the
running kernel (`uname -r`).

## Boards

On Raspberry Pi, Jetson and similar: storage is often an SD card or eMMC. Keep
surveys light and avoid rewriting large files. The firmware partition is off
limits. If the machine is a remote builder, check that no build is running.
