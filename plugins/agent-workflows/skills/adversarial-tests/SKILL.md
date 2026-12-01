---
name: adversarial-tests
description: Write adversarial tests that attack a module's implicit assumptions through its public API, with boundary cases and language sanitizers; defects stay as expected-failure tests. Use for hardening error handling, boundary behavior, or hunting silent failures.
allowed-tools: Read Grep Glob Edit Write
disable-model-invocation: true
metadata:
  author: Luis Quiñones
  version: "1.0.0"
  category: development
  source: "Adapted from outlinedriven/odin-claude-plugin tests-adversarial (Apache-2.0)"
---

# Adversarial Tests

Goal is distrust, not coverage. Each test must be able to fail on a plausible
bug; a test that only restates the happy path is noise.

## Scope

- Target is the code the user named, or the current diff when none is named.
  Never sweep the repository.
- Write tests only. Do not edit production code. Do not commit.
- Use the project's existing test framework, layout, helpers and fakes. Add no
  dependency; if a property-based or fuzz library is already installed, use it.
- Deterministic only: no sleeps, real clocks, real network or real resource
  exhaustion. Drive timing, ordering and resource faults through an existing
  fake, injectable clock or seam. No seam means no test; record it as a
  finding.

## Procedure

1. **Read the target, its callers and its tests.** Learn what the code
   actually does, not what its docs claim, and which guards and tests exist.
2. **List assumptions.** For each public entry point, write down what it
   silently relies on, using the vectors below. Drop an assumption when a
   tested guard already enforces it, or when no caller or environment can
   plausibly violate it.
3. **Fix the expected behavior from evidence.** Take it from types, docs,
   callers or existing tests. When none of those says what a violation should
   do, record "unspecified behavior" and write no test.
4. **Rank and cap.** Order assumptions by likelihood times damage. Write the
   top five; list the rest as untested in the report.
5. **Write one violation test per chosen assumption.** Name it after the
   violation (`rejects_negative_quantity`, `survives_truncated_frame`).
   Assert the error type or variant, or the resulting state, never message
   text and never just "does not panic". Go through the public API; needing
   private access to trigger a failure is a finding, not a test.
6. **Boundaries from both sides.** For each limit N, one table-driven test
   over N-1, N, N+1 (for 0: -1, 0, 1).
7. **Run the new tests.** A test that passes must point to the guard line it
   exercises; if it can name none, it proves nothing, so delete it.
8. **Run a sanitizer** on the new tests only, and only when it applies: memory
   tools when the target has `unsafe` or manual memory, race tools when it has
   concurrency. Use the table below; a missing toolchain is a gap, not a
   failure.
9. **Classify each failing test.**
   - Test bug: fix the test.
   - Real defect (crash, silent corruption, wrong result, swallowed or
     generic error): keep it in a form that flips when fixed (`xfail(strict=True)`,
     `it.fails`, `test.failing`). Where the framework has none (Rust, Go),
     use `#[ignore = "defect: ..."]` or `t.Skip("defect: ...")` and name it in
     the report.

## Attack Vectors

| Class | Try |
|---|---|
| Data | 0, -1, -0, MAX/MIN, overflow, NaN, Infinity; empty string, whitespace, null byte, multi-byte and combining Unicode (emoji, ZWJ, RTL); empty, single, at-capacity collections; duplicates; deep nesting; self-referential data |
| Ordering | calls out of lifecycle order, repeated init, interleaved concurrent calls, reentrancy |
| Timing | timeout, early or late delivery, clock jump, expiry mid-operation |
| State | double close, use after close or dispose, read after error, mutation during iteration, half-written state after an interrupted write |
| Resources | file missing, permission denied, disk full, read-only fs, partial write, connection reset, DNS failure, pool exhausted |
| Protocol | truncated or malformed payload, duplicate or out-of-order message, missing ack, version mismatch, request after close, response after timeout |

## Sanitizers

| Language | Command |
|---|---|
| Rust, `unsafe` | `cargo +nightly miri test <filter>`; needs rustup nightly with the `miri` component; no FFI, little I/O |
| Rust, races | `RUSTFLAGS=-Zsanitizer=thread cargo +nightly test -Zbuild-std --target <host-triple> <filter>` |
| Go | `go test -race -run <pattern>` |
| C/C++ | build with `-fsanitize=address,undefined`; a separate `-fsanitize=thread` build for races |
| Swift | `swift test --sanitize=thread --filter <pattern>` |

`cargo +nightly` needs rustup; a Nix-provided cargo without it is a gap.

## Report

End with:

- Tests written: assumption, test name, guard line or defect.
- Assumptions untested (below the cap, unspecified, or no seam) and why.
- Defects: test name, input, observed vs expected, and the evidence for
  expected.
- Sanitizer results or gaps.
- Findings that need private access.
