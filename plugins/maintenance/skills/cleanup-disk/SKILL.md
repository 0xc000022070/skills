---
name: cleanup-disk
description: Free disk space on a Linux or macOS machine, local or over ssh, and stop what filled it. Detects the OS, filesystem, Nix and toolchains, reads existing cleanup automation, separates rebuildable data from data that needs approval, checks for live users, and proves the gain. Use when a disk is full or nearly full, or when asked to free space, clean up a computer, or explain what is eating storage.
argument-hint: "[host]"
allowed-tools: Read Grep Glob Bash(df:*) Bash(du:*)
disable-model-invocation: false
metadata:
  author: Luis Quiñones
  version: "1.0.0"
  category: maintenance
---

# Cleanup disk

Find what grew, free it, then fix what made it grow. A cleanup that leaves the
leak running is not done.

## 1. Pick the host

The optional argument is a hostname, an ssh alias, or `all`. Without it, use the
host named in the request, else the local machine.

- Read the user's own notes first: agent instructions, memory, a host skill.
  They override this skill on paths, exclusions and approvals.
- `all`: take the hosts from those notes, else from the ssh config and the VPN's
  device list. In the second case show the list and wait for a yes: an ssh config
  can hold production servers. Skip offline machines, devices owned by someone else, and
  phones.
- Remote: `ssh -o BatchMode=yes -o ConnectTimeout=10 <host>`, so a missing key
  fails instead of hanging. Survey hosts in parallel; delete on one at a time.
- Root: always `sudo -n`, local or remote, because an agent shell has no terminal
  for the prompt. If it fails, report that step as needing the user.

## 2. Detect the mix

```sh
uname -sm; cat /etc/os-release 2>/dev/null; df -h; df -i; mount
ls -d /nix/store /opt/homebrew /usr/local/Homebrew 2>/dev/null
for c in nix docker podman flatpak snap brew; do command -v "$c"; done
```

A remote shell may have a short PATH, so a missing command does not prove a
missing tool. Read every reference that matches. A Mac with Nix and Xcode needs
three of them.

| Found | Read |
|---|---|
| Linux, any distribution or board | [linux.md](references/linux.md) |
| macOS | [macos.md](references/macos.md) |
| `/nix/store`, on any OS | [nix.md](references/nix.md) |
| Compilers, mobile SDKs, containers, games | [toolchains.md](references/toolchains.md) |

## 3. Survey

1. **Automation.** Look for timers, launchd jobs and cleanup tools, and read their
   logs. They show what was already tried and what keeps coming back.
2. **Volumes.** Know which directories share a disk. Freeing space on one volume
   does nothing for another.
3. **Largest directories.** `du -x` from the mount point of the full volume, then
   descend. That is not always `/`: on macOS it is `/System/Volumes/Data`, and on
   an ephemeral root it is the persistent mount. Run it from a script and keep
   the output: agent shells may alias or shorten `ls`, `find` and `du`.
4. **Leaks.** Many same-sized directories with recent dates mean something is
   still writing. Find the writer before deleting.

Nothing is deleted in this step. A question ("what is using space?", "anything
else?") ends here with a list.

### Disk at 0 bytes

Free one large, certain, rebuildable item first so tools work again, then
survey. Write notes to a RAM-backed path, such as `/dev/shm` on Linux, or only
to the conversation on macOS. Files written while the disk was full may be
truncated; check them afterwards.

## 4. Act by tier

**Tier 1, run it.** Rebuildable or downloadable, and nothing is using it: build
caches, package manager caches, temp files whose owner is dead. Only when the
user asked for space to be freed.

**Tier 2, offer it.** One numbered list with size, what is lost, and the command.
The user answers with numbers. Covers project build output, logs, games,
unused SDKs and app runtimes, container images, rollback generations, and old
worktrees.

**Tier 3, explicit yes for that item.** Databases, container volumes, VM,
emulator and simulator state, device backups, partitions and volumes, OS
updates, and anything you cannot explain.

Leave out gains under about 100 MB. Prefer the specific subdirectory to a whole
cache root.

### Never open or delete

- Documents, downloads, pictures, mail, and the contents of synced folders.
- Credentials, keys, keystores, wallets and password stores, even if they look
  abandoned. Do not `cat`, `tar` or recursively grep a whole home directory:
  that reads them all, and some may be decoys that raise an alarm. `du` and
  `stat` only read metadata.
- Shell history, agent transcripts, and small unknown application state.
- Scratch directories that belong to another running agent or session.

## 5. Check before each deletion

- **In use.** List matching processes and their working directory. Hold back only
  the item in use, and say so.
- **Devices.** A booted emulator or simulator may belong to someone else's run.
- **Git.** Check `git status --porcelain --ignored`, unpushed or detached commits,
  and stashes. `git worktree remove` deletes ignored files without a warning, so
  look for `.env` files and local databases first. List a dirty or broken
  worktree; never force it.
- **Links and mounts.** Resolve symlinks and bind mounts. Two paths may be one
  directory, and an unmounted external drive looks empty.
- **Declared state.** Something managed by Nix, Ansible or a dotfiles repo comes
  back on the next apply. Change the declaration too.
- **Age.** Directory mtime is a weak signal. Toolchains and emulator images look
  cold while in use. Prefer a last-run record.

Use absolute paths and batch approved deletions into few commands. If one is
denied, stop and report it; do not look for another way to delete the same thing.

## 6. Prove and prevent

- Compare `df` before and after, per volume. A tool's "reclaimable" number is an
  estimate: it can be wrong by an order of magnitude with hard links or snapshots.
- Fix the source in the repo that owns it, and show that it no longer grows.
- For growth that always returns, extend the automation that exists. No one-off
  cron jobs or temporary workarounds.
- Report what was freed, what was held back and why, and the cause.
- Leave the machine usable: no stopped services, open dialogs or leftover scripts.
