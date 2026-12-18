# Measured cost

One case: a JSON reconcile step that runs once per activation, on x86_64, with no change to apply.

| | Shell + `jq` | Perl + C JSON module | Python |
|---|---|---|---|
| Time | 1x | about 1.3x | about 2.2x to 2.7x |
| Peak memory | 4-6 MiB | 9-13 MiB | 24-26 MiB |
| Nix closure | 37 MiB | 108 MiB | 210 MiB |

Bare `perl` started in 1.8 ms and `jq` in 2.6 ms. Perl spent its time loading modules and parsing JSON in Perl.

Perl was still chosen. It gave one process, built-in locking and named functions, where the alternative was a `jq` program inside shell inside Nix.

The numbers belong to that job. For another one, measure time, peak memory and closure size before claiming a tool is cheaper.
