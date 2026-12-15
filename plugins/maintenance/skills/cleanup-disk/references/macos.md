# macOS

## Layout

- APFS volumes in one container share free space. Do not add up `Avail`.
  The volume that matters is `/System/Volumes/Data`; `diskutil apfs list` shows
  the rest.
- Space can stay held after a delete by local snapshots:
  `tmutil listlocalsnapshots /`. Time Machine ones expire by themselves;
  `tmutil thinlocalsnapshots <mount>` drops restore points, tier 3. Finder also counts purgeable space as free;
  trust `df`.
- Check `mount` for external drives. Caches are often moved there, so clearing
  them may not help the internal disk.
- BSD tools differ from GNU: no `du --max-depth` (use `-d`), no `find -printf`.

## Over ssh

- Privacy controls (TCC) block protected folders. "Operation not permitted" means
  the size is unknown, not zero. Report the gap.
- Homebrew and Nix may be missing from a non-interactive PATH. Look in
  `/opt/homebrew/bin` (Apple silicon), `/usr/local/bin` (Intel),
  `/run/current-system/sw/bin` (nix-darwin) and
  `/nix/var/nix/profiles/default/bin`.
- `/usr/sbin/lsof +D <dir>` shows who uses a directory.

## Targets

| Target | Command or path | Tier |
|---|---|---|
| Xcode build data | `~/Library/Developer/Xcode/DerivedData` | 1 |
| Simulators without a runtime | `xcrun simctl list devices unavailable`, then `xcrun simctl delete unavailable`. Deletes their data; a runtime may only be missing after an Xcode update | 3 |
| Homebrew | `brew cleanup --prune=all` | 1 |
| Trash | `~/.Trash`, and `.Trashes` on external drives; report the size only | 3 |
| Device symbols | `~/Library/Developer/Xcode/iOS DeviceSupport` | 2 |
| Archives | `~/Library/Developer/Xcode/Archives`; holds symbols of shipped builds | 3 |
| Simulator runtimes | `xcrun simctl runtime list`; look for duplicates | 3 |
| Simulator data | `xcrun simctl erase <udid>` | 3 |
| iPhone backups | `~/Library/Application Support/MobileSync/Backup` | 3 |

DerivedData can be elsewhere:
`defaults read com.apple.dt.Xcode IDECustomDerivedDataLocation`. Check that no
`xcodebuild` is running first.

## System space

- A downloaded macOS update can hold tens of gigabytes. Installing it releases
  the space. It needs a reboot, so ask.
- Never delete update files, system snapshots, or anything in Preboot, Recovery
  or the sealed system volume by hand.
- Before removing an APFS volume, match its UUID, confirm it is not mounted or in
  `/etc/fstab`, and get a yes for that volume.
