# AWS

The generic Tofu rules are in [hosts.md](hosts.md). These are AWS's own.

## The bucket is created out of band

State cannot manage the bucket that holds it — the chicken-and-egg is real, so
it is created once by hand with versioning, encryption and public access
blocked. Versioning is the recovery path for truncated or corrupted state;
leave it on.

Lock with `use_lockfile = true` (S3 conditional writes). A DynamoDB table is
not needed; Terraform 1.11+ deprecates it.

## Credentials: the failure you will actually hit

`aws s3 ls` working while tofu says "No valid credential sources found" means
the tool's SDK cannot read the CLI's session. `aws login` sessions need a
recent provider and backend (OpenTofu 1.12+, Terraform 1.15+); `aws sso login`
works everywhere. For older tools, bridge into the environment:

```sh
eval "$(aws configure export-credentials --format env)"
```

An expired session reports `Your session has expired` on any call, including
`sts get-caller-identity` — check that first when tofu cannot authenticate,
before suspecting the backend config. Reauthentication is interactive and
browser-based; it cannot be done from an agent's shell.

## Resource traps

- **`key_name` is ForceNew on `aws_instance`.** Renaming the key pair
  *replaces the machine*. The AMI hands this key to root on first boot, which
  is what makes the first `nixos-rebuild` possible — after that it is inert,
  but the dependency remains in state.
- **EC2 key pair names are per account and Region.** Two roots there need two
  names for the same key.
- **`lifecycle { ignore_changes = [ami] }` is deliberate.** NixOS publishes a
  new AMI weekly; adopting one would replace the instance, and the AMI only
  matters at first boot. Never "fix" a plan by removing this.
- **The EIP exists so DNS survives instance recreation.** Destroying and
  recreating an instance is cheap; losing the address is not.
- IMDSv2 is required (`http_tokens = "required"`). Leave it.

Read every `must be replaced` line in a plan before applying. A one-character
variable edit that replaces a database host is a plan you were shown and
approved.

## Security groups

Stateful and allow-only, with a rule budget (60 inbound per group by default).
Country allowlists do not fit; do not build one. The region says nothing about
who must connect in.

For a home operator, a `/32` breaks when the ISP rotates the lease. Prefer
key-only SSH with port 22 open, an allowlist of the ISP's block, or Tailscale.
Keep source filtering for password-auth ports, and record the reason in the
variable's comment.

## Diagnosing "I cannot reach the host"

In order, because each step rules out a layer:

```sh
getent hosts <fqdn>                                # DNS -> expected EIP?
timeout 5 ssh -o BatchMode=yes -o ConnectTimeout=5 root@<fqdn> true
curl -s https://checkip.amazonaws.com              # did *your* address move?
```

- **Timed out** — a packet was dropped. Security group first, host firewall
  second. If DNS still resolves to the right EIP, the instance is almost
  certainly alive and you are the thing that changed.
- **Refused** — you reached the host and nothing is listening. sshd down, or
  the wrong port.
- **DNS wrong** — the EIP moved or the record drifted; a `plan` will say.

Do not open the AWS console before making this distinction. The failure mode
names the layer.
