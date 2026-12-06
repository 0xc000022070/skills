# nix-darwin

On the Mac itself: `sudo darwin-rebuild switch --flake .#<host>`, then Verify.

From Linux: evaluating the `drvPath` works unless IFD or a fetcher needs
Darwin; building does not. Build and switch on the Mac.

## Transport traps

- Some ssh servers (Tailscale SSH on macOS, tailscale#18256) report exit
  status 0 whatever the remote command did. Read an in-band `echo "x:$?"`, never the ssh status.
- A non-interactive ssh to macOS gets no `/opt/homebrew/bin` on PATH.
- Never `pkill -f "nix build"` over ssh; it matches its own shell.

## Get the tree onto the Mac

Build from a checkout on the Mac. If it is a mirror (lsyncd, rsync), check it
is current: a stale tree builds the old config and succeeds. md5 the changed
files on both sides, or rsync:

```sh
rsync -az --delete --no-owner --no-group --exclude='result*' --exclude='.direnv/' ./ <mac>:<checkout>/
```

Inputs that point at another repo on GitHub see only what is pushed: push,
`nix flake update <input>` (works from Linux), sync the lock, rebuild.

## Build and switch

```sh
ssh <mac> 'cd <checkout> && darwin-rebuild build --flake .#<host> > /tmp/build.log 2>&1; echo "build:$?"'
ssh <mac> 'cd <checkout> && diff -rq /run/current-system/Library/LaunchDaemons result/Library/LaunchDaemons'
```

A changed daemon that carries your ssh session (tailscaled, sshd) cuts it: the
user switches at the console. Otherwise switch detached; a foreground switch
can drop the session mid-activation:

```sh
printf '%s\n' "$PW" | ssh <mac> 'cd <checkout> && (sudo -S -p "" nohup darwin-rebuild switch --flake .#<host> > /tmp/switch.log 2>&1 < /dev/stdin &)'
```

Poll `pgrep -f "darwin-rebuild switch"`, then grep the log for `error`.

## Verify

- `readlink -f /etc/profiles/per-user/<user>/bin/<prog>` equals the built path.
- An interrupted activation leaves old launchd daemons, and a reboot does not
  re-run it: `sudo /nix/var/nix/profiles/system/activate`.
- A menu bar app that misbehaves: `pkill -x`, then `open -n -a`.
- `rm <checkout>/result`.
