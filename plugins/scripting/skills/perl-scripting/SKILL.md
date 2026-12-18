---
name: perl-scripting
description: Picks Perl, shell or another tool for a script and keeps the Perl maintainable. Use before writing a script, hook, linter or text-munging one-liner.
allowed-tools: Read Grep Glob Edit Write
disable-model-invocation: false
metadata:
  author: Luis Quiñones
  version: "1.0.0"
  category: scripting
---

# Perl Scripting

Choose the tool first. Then write the script so the next change is small. This skill is about those two decisions, not about syntax.

## Choose the tool

| Use | When |
|---|---|
| The editor tool | The job is one edit in one file. |
| Shell | The script only runs existing commands in order. |
| `jq` | JSON that another program owns is read or rewritten. |
| Perl | Text goes in and findings or text come out: hooks, linters, fixtures, probes, repo tools. |
| Python | The job needs a library, floats, a YAML, TOML or XML parser, or typed data. |
| A compiled language | It is a product: long-lived, concurrent or performance-critical. |

Before creating a file, check that no hook or rule bans its language.

**Leave shell for Perl** when the script needs any of these:

- an array, a lookup table or a `while read` loop;
- three or more of `grep`, `sed`, `awk` and `cut` in one pipe;
- quoting nested across two languages;
- a function worth testing alone;
- error handling beyond `set -e`.

**Prefer Perl to Python** for scripts because:

- it starts faster and needs no venv, pip or lockfile;
- its core modules cover JSON, hashing, locking, temp files, sockets and tests;
- it is usually installed wherever git is, so a hook adds no dependency.

Speed alone is not a reason to switch. Small C tools start in milliseconds, and shell with `jq` beat Perl on time in the one case measured: see [references/cost.md](references/cost.md). When cost is the argument, measure it.

## Shape the script

Adding a rule should take one new sub and one list entry. This layout gives that:

```perl
#!/usr/bin/env perl
use strict;
use warnings;

# 1. Settings: every limit and pattern has a name.
my $MAX_LINE = 120;
my $TODO     = qr/\bTODO\b/;

# 2. Helpers: report, read, run a command.
my $errors = 0;
sub error { my ($file, $msg) = @_; print "$file: $msg\n"; $errors++ }

sub load {
  my $file = shift;
  open my $fh, '<:encoding(UTF-8)', $file or die "$file: $!\n";
  return { file => $file, lines => [<$fh>] };
}

# 3. One sub per rule, over data that was loaded once.
sub check_length {
  my $f = shift;
  error($f->{file}, "line over $MAX_LINE chars") if grep { length > $MAX_LINE } @{ $f->{lines} };
}

sub check_todo {
  my $f = shift;
  error($f->{file}, 'has a TODO; finish it or file an issue') if grep { /$TODO/ } @{ $f->{lines} };
}

my @CHECKS = (\&check_length, \&check_todo);

# 4. Main: run everything, report everything, exit once.
for my $file (@ARGV) {
  my $f = load($file);
  $_->($f) for @CHECKS;
}
exit($errors ? 1 : 0);
```

Keep to these rules:

- **Report every finding in one run.** A script that stops at the first one costs a run per problem.
- **Write messages that say what to do.**
- **Die when a pattern that must match finds nothing.** A stale regex otherwise passes forever.
- **Use core modules only,** unless the repo packages the dependency.
- **Write plain Perl.** No logic chained on implicit `$_`, no nested ternaries, no string `eval`.
- **Make writes repeatable.** A script that writes or deletes is safe to run twice and takes `--dry-run`.
- **Split at about 300 lines.** Shared helpers go in a `.pm` beside the script.

## Avoid the known traps

Each of these has already cost a debugging round.

| Trap | Do this |
|---|---|
| `$1` is overwritten by the next match, even inside a called sub. | Copy captures into named variables on the next line. |
| `Use of uninitialized value` | Test that the match succeeded; default with `//`. Never silence warnings. |
| `$` also matches before a trailing newline. | Validate with `\A` and `\z`. |
| Literal text breaks a regex: `{`, `.`, `/` in a path. | Wrap it in `\Q...\E`; write `s{...}{...}` for paths. |
| `length` counts bytes and `print` warns `Wide character`. | Decode input and encode output. Test with `ñ` in a path and in a value. |
| `JSON::PP` rounds long decimals and very large integers. | Carry numbers as text, or leave the job to `jq`. |
| A shell string built from file names runs as code. | Use the list form of `system` or `open` and check `$?`. |
| `perl -c` passes on a script that does nothing. | Run it on real input and on input that must fail. |

## Write one-liners that fail loudly

- Single-quote the program. Pass values in through `%ENV` or arguments, never through shell interpolation.
- Read a whole file with `-0777`. Bare `-0` splits on NUL and only looks the same.
- An in-place edit that matches nothing exits 0. Make it fail:

  ```sh
  perl -0777 -pi -e '$n += s{old}{new}g; END { die "no match\n" unless $n }' file
  ```

- Write a file instead when the program needs both quote types or a second line.

## Check before finishing

1. Run `perl -c`, then a real run, then a run that must fail.
2. Give branching logic a `t/*.t` with `Test::More`.
3. Run a hook three ways: nothing staged, one bad file staged, and its whole-repo mode.
