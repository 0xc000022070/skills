# Space

- Dry run first: `nix-collect-garbage --delete-older-than <N>d --dry-run` prunes nothing, generations included.
- Root's `nix-collect-garbage -d` prunes only `/nix/var/nix/profiles`. Standalone home-manager generations in `~/.local/state/nix/profiles` need the user's own run; until then they stay GC roots.
- Find what pins the store: `nix-store --gc --print-roots | grep -v -e '^/proc' -e censored`. Look for stale `result` links, `.direnv` dirs and old out-links.
- Biggest closures: `nix path-info -S <root>`.
- Deleting generations removes rollback targets. Ask before.
