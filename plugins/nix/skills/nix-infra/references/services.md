# Services on a server

- PostgreSQL, PgBouncer and Redis bind to localhost. Caddy is the only public
  ingress. A host that binds a database publicly is an explicit, documented
  exception — check `AGENTS.md` before assuming a new one is allowed.
- **Set role passwords out of band** with `ALTER ROLE`, piped from agenix.
  `ensureUsers` either cannot set them or (26.05+ `ensureClauses.password`)
  puts them in the world-readable store.
- **PgBouncer's userlist holds a SCRAM verifier copied out of the running
  server** — read it after the `ALTER ROLE`, never invent it:

  ```sh
  sudo -u postgres psql -Atc \
    "SELECT concat('\"<role>\" \"', rolpassword, '\"') FROM pg_authid WHERE rolname='<role>'"
  ```

  The verifier is `SCRAM-SHA-256$<iters>:<salt>$<StoredKey>:<ServerKey>`. It
  lets PgBouncer *verify* a client but cannot be used to *log in* — deriving
  ClientProof needs ClientKey, and `StoredKey = H(ClientKey)` is one-way. It
  is still an offline brute-force target, so treat it as a secret.
- **Role count follows topology.** Separate app and admin roles when a pooler
  sits in front; without one, one role is enough.
- A beta PostgreSQL pulled from `nixpkgs-unstable` has no on-disk format
  guarantee against the eventual release. Expect a dump/restore and say so in
  the docs rather than discovering it at upgrade time.
- Migrations connect straight to PostgreSQL, never through the pooler.

