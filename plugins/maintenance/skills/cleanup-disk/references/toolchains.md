# Toolchains, devices and games

Paths are defaults. Check the environment for overrides such as
`CARGO_HOME`, `CARGO_TARGET_DIR`, `GRADLE_USER_HOME`, `ANDROID_HOME`, `ANDROID_AVD_HOME` and `XDG_CACHE_HOME`.

## Build caches

| Tool | Clear | Keep | Tier |
|---|---|---|---|
| Cargo, shared target | the target directory | `~/.cargo/bin`, credentials | 1 |
| Cargo registry | `~/.cargo/registry/src` and `cache` | `~/.cargo/bin`, credentials | 1 |
| Gradle | `~/.gradle/caches`, when no `GradleDaemon` process runs; `gradle --stop` only stops its own version | `wrapper`, `gradle.properties` | 1 |
| npm | `npm cache clean --force` | globals | 1 |
| pnpm | `pnpm store prune` | the store itself | 1 |
| Go | `go clean -cache` | module cache, unless large | 1 |
| uv, pip | `uv cache prune`, `pip cache purge` | virtualenvs | 1 |
| Project output | `target`, `node_modules`, `build`, `.dart_tool`, `Pods` | untracked sources | 2 |

Confirm that a project directory is ignored by git before calling it build
output: `git check-ignore <dir>`. Skip tools that sweep every project at once.

Parallel agents and worktrees often create a private build directory each. Look
for names like `target-*` in worktrees, caches and temp directories.

## Android

- `~/.android/avd`: emulator data, often the largest item. Wiping or deleting an
  AVD is tier 3. Two AVD paths may be one directory through a symlink.
- SDK `system-images` without an AVD that uses them: tier 2.
- Keep `adbkey`, `debug.keystore`, and the NDK and build tools that projects pin.

## Containers

- Read `docker system df -v` or `podman system df -v` first. Rootful and rootless
  Podman keep separate stores.
- Docker build cache: `docker builder prune -f`, tier 1. Not on Podman: there
  `builder prune` removes images. Unused images: tier 2.
- Large container logs: limit them in the logging config. Do not delete the file
  of a running container.
- Volumes are data: tier 3, listed by name. Do not use
  `docker system prune --volumes`.
- On macOS the containers live in a VM disk image that may not shrink by itself.

## Games

- Offer Steam games with size and last played date. Uninstall through Steam.
- Keep `steamapps/compatdata/<id>`: Proton saves live there, and not every game
  syncs to the cloud.

## Applications

Browser profiles, editors and chat clients hold user state. Close the application
and clear only its cache directory, or report the size and let the user decide.
