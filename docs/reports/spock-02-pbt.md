# spock-02: a 100,000-entry pbt campaign of TLC against Spock

This report covers the first long campaign of TLC against Spock as the generic checker
([ADR 0033](../decisions/0033-generic-checker.md)), run on joshvera's fork. Setup and
terminology follow [spock-01](spock-01-pbt.md). Spock reads no TLA<sup>+</sup>, so every
disagreement comes from one of three sources: a Spock defect, a translator defect
(`redteam/fuzztla/tla2spock.py` in joshvera/spock), or a semantic difference.

## Summary

- **No disagreement was attributed to Spock.** 99,605 entries were compared, and 25 disagreed. Spock crashed on 2.
  Every Spock-side cause was in the translator. joshvera/spock
  [PR 79](https://github.com/joshvera/spock/pull/79) fixes 20 of the 25 and both crashes.
  Each fixed entry was rerun against the verdict TLC recorded for it, and TLC was rerun to
  locate each error.
- **Five remain.**
  - Three are an order difference between initial states.
  - One is a value Spock cannot express; the translator now refuses it.
  - One is the known printer defect [`apalache-printer-009`](../../findings/apalache-printer/apalache-printer-009.md), which makes TLC check a different module from the IR.
- **Spock is cheap here.** Its summed worker time was 2 h 12 min, against TLC's 7 h 40 min.
  That includes translation, which runs in Python for each entry.

## Setup

| Item | Value |
|---|---|
| Technique, kind | `pbt`, `module`; `ignore = ["unbound", "exotic"]` |
| Generic checker | `properties = false`, `apalache = false`, `fairness = false`; `timeout_sec = 60`, `max_heap_mb = 0`, Spock address space 4,096 MB |
| Workers | `MAX_CPUS=3`: tlc 1, generic 3, `run --max-cpus=3` |
| TLC | `TLC2 Version 2026.12.06.053005 (rev: ee917f6)` |
| FuzzTLA | joshvera/model-checker-hardening `4db5488` (`4db5488140a07c1df9b31897fa1b9fbf920c3fdf`) |
| Spock | joshvera/spock `2531072` (`25310722c6ddab8d40f0e642f0ebe2f0bf39b8cd`), `--profile gate`, Rust 1.97.1; rechecks with the same binary and the translator at `8a1e789` |
| Apalache | not run |
| Machine | Apple M4 Max, 16 cores, 128 GiB; OpenJDK 25.0.5.1 |
| Run | 2026-12-07 01:18 to 04:58 UTC, `redteam/fuzztla/run-local.sh 100000`, seed 7999367159882842052, 99 generations |

## Outcomes

| Checker | Pass | Cex | Fail | Crash | Summed worker time |
|---|---:|---:|---:|---:|---|
| TLC | 20,850 | 29,219 | 49,538 | 355 | 7 h 40 min |
| Spock | 20,854 | 29,216 | 49,890 | 2 | 2 h 12 min |

The aggregator compared 99,605 entries: 99,580 agree and 25 differ. The quality gate kept 2,684.

## Disagreements fixed in the translator

All of these are TLC rules the translator did not implement. The PR states each rule, and the
IR test cases cover them.

| Rule (TLC) | Entries |
|---|---|
| `Int`, `Nat` and `STRING` as values: `IsFiniteSet(Nat)` is FALSE, and `Int \intersect S` and `S \ Nat` enumerate the finite side | 8 |
| Every binder domain of `{e : x \in S, y \in T}`, every factor of `S \X T`, and every domain of `[x \in S, y \in T \|-> e]` is evaluated, even after an empty one | 8 |
| `DOMAIN [x \in S \|-> e]` builds the function, evaluating `e` at every `x` | 3 |
| `<<[x \in S \|-> e], ...>>[i]` evaluates `e` only if `i` picks that function | 1 |
| `(-1)^1692523605` and `1^5043575` (Spock crashes: one recursive call per unit of the exponent hit the 100,000-call limit; TLC, run on them afterwards, errors in both, and so does Spock now) | 2 crashes |

Entries that TLC errors on and Spock passes are the soundness-relevant kind. All of them were
in the second and third rows: Spock skipped an evaluation that TLC performs.

## Remaining disagreements

1. **Order of initial states** (`7f095de8`, `b670e514`, `54565034`;
   [conformance note](../../conformance/initial-state-order-error-or-violation.md)). The invariant fails with
   an evaluation error in one initial state and is FALSE in another. TLC checked the violating
   state first and reports a counterexample. Spock checked the failing state first and reports
   `spec_eval`. Both verdicts are consistent with TLA<sup>+</sup>; they differ only in which
   state each tool checks first.
2. **`{Int}` as a set element** (`0b4ee514`). `\E p \in { e : m \in {Int}, n \in {1, 2, 3} }`
   with `m` unused. TLC holds `Int` as a value. Spock's sets are finite, so it cannot, and the
   translator failed there: a wrong answer on our side. The translator now refuses such a
   module (exit 1, a generic-checker crash the aggregator does not compare).
3. **A nested CASE printed without parentheses** (`327929dd`): the open finding
   [`apalache-printer-009`](../../findings/apalache-printer/apalache-printer-009.md). The IR has
   `CASE p -> (CASE q -> a [] r -> b) [] FALSE -> FALSE [] OTHER -> FALSE`. The printed module
   leaves out the parentheses. SANY therefore attaches the trailing arms to the inner CASE, and
   TLC errors with "Attempted to evaluate a CASE with no conditions true" (line 2794 of the
   module). Spock follows the IR and reports a counterexample. Every checker that reads the IR
   rather than the printed module would disagree with TLC here. The triager marked the entry
   `NEW`: the signatures for apalache-printer-009 match the parser failure it can cause (a
   label under a `CHOOSE`), but not an aggregator disagreement.

## Next

- Rerun at the translator in PR 79, then grow the corpus to 500,000 to 1,000,000 entries.
  That is the scale of upstream's Manyan and everystate campaigns.
- Give the triager a signature for aggregator disagreements caused by apalache-printer-009.
