# Testing on chimera (aarch64, real browser)

`chimera`: Raspberry Pi 5, aarch64-linux, KVM, internet. Config
`github:luisnquin/rpi5-config` consumes this flake as input
`zen-browser-flake` and installs Zen through the HM module on a declared
profile (`modules/home/features/zen-browser.nix`, HM module `zenBrowser`).
It is the real-browser test target: change the flake, deploy, drive the
installed Zen over WebDriver against the real internet.

Live host: the `skinner` scheduler and the user's sessions run on it.
Deploying is the user's call; ask before `nixos-rebuild switch`.

## Units (luisnquin user, lingering, on demand)

| Unit | What |
|---|---|
| `zen-headless` | installed `zen-beta --headless --marionette` on the declared default profile, Marionette `127.0.0.1:2828`, chrome access allowed |
| `zen-webdriver` | `geckodriver --connect-existing`, W3C WebDriver `127.0.0.1:4444`; starting it starts `zen-headless` (BindsTo) |

No display needed: Firefox headless renders without X/Wayland.

## Test a change

1. Stop the browser so activation can write the profile (state writers
   skip a locked profile): `ssh chimera systemctl --user stop zen-headless`.
2. Deploy with the change, from rpi5-config, after the user's go-ahead:
   `nixos-rebuild switch --flake .#chimera --build-host chimera
   --target-host chimera --sudo --ask-sudo-password --override-input
   zen-browser-flake <ref>` with `<ref>` one of
   `'github:0xc000022070/zen-browser-flake?ref=refs/pull/<N>/head'`,
   `github:<owner>/zen-browser-flake/<branch>`, `path:<zen repo>`.
   Check the activation log for the writer's skip/fail lines.
3. Start and tunnel: `ssh chimera systemctl --user start zen-webdriver`,
   then `ssh -NL 4444:127.0.0.1:4444 chimera &`.
4. Drive with curl (every POST needs `Content-Type: application/json`):

```sh
c() { curl -s -H 'Content-Type: application/json' "$@"; }
S=$(c -XPOST localhost:4444/session -d '{"capabilities":{}}' | jq -r .value.sessionId)
c -XPOST localhost:4444/session/$S/url -d '{"url":"https://example.org"}'
c -XPOST localhost:4444/session/$S/execute/sync -d '{"script":"return document.title","args":[]}'
# browser UI (Zen chrome DOM, managers like gZenCompactModeManager):
c -XPOST localhost:4444/session/$S/moz/context -d '{"context":"chrome"}'
c -XPOST localhost:4444/session/$S/actions -d '{"actions":[...]}'   # key chords
c -XDELETE localhost:4444/session/$S
```

5. Leave it stopped: `ssh chimera systemctl --user stop zen-headless`.
   State files to inspect afterwards live in
   `~/.config/zen/default/` on chimera.

## Without deploying

| Need | Command (from) |
|---|---|
| PR builds inside the real config | `nix build --no-link .#nixosConfigurations.chimera.config.home-manager.users.luisnquin.home.activationPackage --override-input zen-browser-flake <ref>` (rpi5-config) |
| Hermetic regression check, aarch64 | `nix build .#checks.aarch64-linux.<suite> -L` (zen repo; NixOS VM on chimera, no network) |
| One-off browser, throwaway profile | on chimera: `MOZ_REMOTE_ALLOW_SYSTEM_ACCESS=1 $(nix build --no-link --print-out-paths <ref>#beta)/bin/zen-beta --headless --marionette --profile $(mktemp -d)` + `nix run nixpkgs#geckodriver -- --connect-existing --marionette-port 2828` |

Never `activate` a throwaway HM generation as luisnquin: `HOME=` is not
isolation, it replaces the real HM and packages profiles and stops user
units.

Cold store: chimera GCs daily (`--delete-older-than 3d`); the first build
after a quiet day downloads the full closure.
