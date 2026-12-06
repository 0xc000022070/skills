---
name: nix-infra
description: Provision, secure and deploy NixOS servers you rent, a VPS or cloud instance on any provider. Covers install, OpenTofu, agenix secrets, ingress and services. Plain module edits use nix-layout.
allowed-tools: Read Grep Glob Edit Write Bash(nix:*) Bash(tofu:*) Bash(git status:*) Bash(git diff:*) Bash(git log:*) Bash(getent:*) Bash(ssh-keyscan:*) Bash(dig:*)
disable-model-invocation: false
metadata:
  author: Luis Quiñones
  version: "1.0.0"
  category: nix
---

# NixOS servers

A rented machine (VPS, cloud instance, dedicated box) configured by NixOS. Two
systems may touch it, with a boundary that must not blur:

| Layer | Owns | Never |
|---|---|---|
| provisioner (OpenTofu, or the provider's panel) | the machine, its IP, firewall/security group, DNS | configuring the OS |
| NixOS (`hosts/`, `modules/`) | packages, users, sshd, firewall, units, databases, proxy, backups | creating provider resources |

A host file is imports, a hostname and what is unique to that machine. Shared
shape lives in modules. A new infra repo follows the dendritic layout of the
`nix-layout` skill; an existing one keeps its own. Read the repo's `AGENTS.md`
first: it owns scope and naming.

## Route the work

| Task | Read |
|---|---|
| Getting NixOS onto a box, Tofu state and roots, remote deploys, small machines | [hosts.md](references/hosts.md) |
| AWS specifics: S3 state, SSO credentials, EC2 traps, security groups | [aws.md](references/aws.md) |
| Secrets, recipients, rotation, empty `/run/agenix` | [agenix.md](references/agenix.md) |
| PostgreSQL, PgBouncer, Redis, Caddy | [services.md](references/services.md) |

## Change ladder

Do not claim a rung you have not observed, or infer a later one from an earlier.

| Rung | Proven by |
|---|---|
| Nix evaluates | `nix flake check --no-build`, every host |
| Tofu parses | `tofu validate`, `tofu fmt -check` |
| Tofu does what you meant | `plan` shows no replacement you did not ask for |
| Resources exist | `apply` succeeded, outputs resolve |
| Name resolves | `getent hosts <fqdn>` returns the IP; not reachability |
| Host reachable | a **port answers**; DNS and ICMP prove nothing |
| Closure deployed | `nixos-rebuild switch` exited 0 **on the target** |
| Unit runs the new config | `systemctl show -p ActiveEnterTimestamp` moved |
| Service accepts the credential | a client authenticates end to end |

A rebuild that exits 0 often leaves a service on the *previous* secret: only
the file under `/run/agenix` changed, not the unit's store path.

## Hard rules

- **Never declare a secret a host cannot decrypt.** agenix skips it quietly:
  the file is missing and its consumer fails. Split declarations per host or
  environment.
- **A rebuild does not restart a unit when only secret content changed.**
  Restart it and authenticate to prove it.
- **Timed out and refused are different.** Refused: the host is up, nothing
  listens. Timed out: a packet was dropped, a provider firewall almost always.
- **A `/32` allowlist for a home connection is a time bomb.** CGNAT leases
  rotate. Pin the ISP's allocation, or go key-only SSH and keep the allowlist for
  password-auth ports.
- **Staging's wide ingress never reaches prod.** One Tofu root and state per
  environment; check which root you are editing.
- A tree shipped to the host without `.git` sees every file, uncommitted edits
  included.
- **Never build an application on a small server.** Build it elsewhere for the
  target system and let the host pull it.
- One variable per apply. A change that moved three things and failed tells you
  nothing.

## Verify

```sh
nix flake check --no-build
nix eval .#nixosConfigurations.<host>.config.<option>
tofu -chdir=tofu/<root> plan                 # read every replacement line
timeout 5 ssh -o BatchMode=yes root@<fqdn> true
ssh root@<fqdn> systemctl show -p ActiveEnterTimestamp <unit>
```

## Done means

Name the rung reached and its evidence. A secret change reports the new value's
state, the restart and the authentication. An ingress change reports the source
tested and from where. A `plan` never applied, a unit never restarted or a port
never dialled from outside is not done.
