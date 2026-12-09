# 0035: TLC module errors are evaluation failures

**Authors:** Josh Vera and Claude

**Status:** Implemented

**Date:** 2026-12-09

## Context

TLC reports an evaluation error that a standard-module operator raises, such as
`Head(<<>>)` or `x % 0` in `Next`, under a `TLC_MODULE_*` error constant. Most of those
constants are missing from `EC.ExitStatus.errorConstantToExitStatus`, so TLC exits with
the general status 255. The same error in `Init` is reported under 2103 and exits 75
([tlc-002][tlc-002]).

`TlcOutcomeClassifier.classifyErrorCode` followed TLC's exit status, so the TLC stage
recorded these entries as crashes (`02tlc-crash`). The aggregator does not compare a
crash, so a generic checker that reports the same error as an evaluation failure was
never compared with TLC there. The 500k Spock campaign ([spock-03][spock-03]) left
2,654 TLC crashes uncompared, which it attributes to tlc-002.

`EC.TLC_INTEGER_TOO_BIG` already had the same problem and is special-cased.

## Decision

The in-process TLC worker classifies every `TLC_MODULE_*` constant that TLC maps to
status 255 as a `spec_eval` failure, as it does `TLC_INTEGER_TOO_BIG`.
`TlcOutcomeClassifier.MODULE_ERRORS` reads the constants from `EC` by name, so a
constant that a later TLC adds is covered without an allowlist. Every other status-255
error code stays a crash.

The stored diagnostic still begins with `TLC error code N mapped to exit status 255`, so
the original status stays visible.

## Deviation

This revises the TLC stage's outcome policy, which until now followed TLC's own exit
status apart from integer overflow. It is a workaround for an open TLC finding, not a
fix: tlc-002 stays open, and the triager keeps its tlc-002 crash signatures for corpora
recorded before this change.

The command-line classifier of [ADR 0033][adr-0033] (`classifyCommandLine`, probe P2)
is unchanged. It sees only the exit status, not the error constant, so it keeps the
decision that every exit 255 except integer overflow is a crash.

## Consequences

- Entries whose module error lies in `Next` or an invariant now reach `02tlc-fail` and
  the aggregator. A checker that reports the error as an evaluation failure agrees with
  TLC, and one that passes or finds a counterexample is a deviation.
- Errors of Community Modules overrides that are TLC defects, [tlc-016][tlc-016] and
  [tlc-017][tlc-017], become aggregator deviations instead of crashes. The aggregator
  signatures in `script/triager.py` already classify both.
- `GraphModuleCheckersTest` no longer exempts these crashes.

[tlc-002]: ../../findings/TLC/tlc-002.md
[tlc-016]: ../../findings/TLC/tlc-016.md
[tlc-017]: ../../findings/TLC/tlc-017.md
[spock-03]: ../reports/spock-03-pbt.md
[adr-0033]: 0033-generic-checker.md
