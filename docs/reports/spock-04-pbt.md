# spock-04: a 1,000,000-entry pbt campaign of TLC against Spock

This report covers the third long campaign of TLC against Spock as the generic checker
([ADR 0033](../decisions/0033-generic-checker.md)) on joshvera's fork. Setup and terminology
follow [spock-03](spock-03-pbt.md). Run 1 stopped at 945,277 entries, when a TLC worker could
not start within 30 s ([issue 14](https://github.com/joshvera/model-checker-hardening/issues/14)).
Run 2 (`fuzztla run --continue`) completed the remaining entries. The report also corrects two
of spock-03's findings.

## Summary

- **One Spock-side miss of a TLC error, now fixed in the translator.** In 4 entries, TLC
  reported an evaluation error and Spock passed or found a counterexample: the translator
  short-circuited `TRUE \/ e` in an action where TLC evaluates `e`. This is the
  soundness-relevant direction. `script/spock` now matches TLC on all 4. No Spock engine
  defect was found.
- **45 disagreements among 989,887 compared entries.**
  - 25 are [`apalache-printer-009`](../../findings/apalache-printer/apalache-printer-009.md).
  - 9 are initial-state order differences.
  - 5 are `TRUE \/ e` in an action (fixed): 4 before the last assignment and 1 after it.
  - 4 are lazy function constructors, now a documented difference.
  - 2 are `Int` as a value (now refused).
- **With the translator at `ff89c00`**, the 45 become:
  - 6 refused;
  - 5 matching TLC;
  - 16 matching TLC on the module with the printer defect undone;
  - 18 differing as documented: 6 printer-009, 8 initial-state order, 4 lazy constructors.
- **Spock is cheap here.** Summed worker time was 1 d 16 h 31 min for Spock, against
  5 d 18 h 41 min for TLC.

## Setup

| Item | Value |
|---|---|
| Technique, kind | `pbt`, `module`, as in spock-03 |
| Workers | `MAX_CPUS=6`: tlc 1, tlcn 4, generic 6; `run --max-cpus=6` |
| TLC | `TLC2 Version 2026.12.06.053005 (rev: ee917f6)` |
| FuzzTLA | joshvera/model-checker-hardening `5642879` (`5642879f662e2db78ffefc40961d8b7df9a0d585`) |
| Spock | joshvera/spock `07d728b` (`07d728b24dd824eed546970dc6912a8641f03ce9`); translator `script/spock` at `5642879` |
| Rechecks | translator at `2d0ba55`, `edd74f6` and `ff89c00` on this branch, with the same Spock binary |
| Apalache | not run |
| Machine | Apple M4 Max, 16 cores, 128 GiB; OpenJDK 25 |
| Run | seed 6118643962744817830, 999 generations. Run 1: 2026-12-08 15:10 to 2026-12-10 23:49 UTC, 945,277 entries. Run 2 (`--continue`): 2026-12-11 08:18 to 10:20 UTC. Total elapsed 1 d 18 h 13 min |

Other jobs on the machine slowed the run from about 550 to under 20 entries a minute on
2026-12-09 and 2026-12-10, with load averages up to 276 on 16 cores. A TLC worker JVM then
took longer than the stage's 30 s `timeout_sec` to start, and FuzzTLA aborted the whole run.
The worker start shares the per-input timeout (issue 14).

## Outcomes

| Checker | Pass | Cex | Fail | Crash | Summed worker time |
|---|---:|---:|---:|---:|---|
| TLC | 274,110 | 197,815 | 521,735 | 6,024 | 5 d 18 h 41 min |
| Spock | 273,932 | 197,674 | 524,261 | 3,817 | 1 d 16 h 31 min |

Counts and times are FuzzTLA's, summed over both runs. The aggregator compared 989,887
entries: 989,842 agree and 45 differ. The quality gate kept 14,883. The parser rejected 316,
and 528 candidates matched a known-defect signature.

In run 1, of TLC's agreeing failures, 418,553 exit 75 (evaluation) and 75,929 exit 150 (parse or semantic
error). Spock's are all 75. TLC's crashes are mostly the exit 255 of
[`tlc-002`](../../findings/TLC/tlc-002.md). Since [ADR 0035](../decisions/0035-tlc-module-errors.md),
on main after this run started, those entries are classified as `spec_eval` and compared.

| Spock crashes | Entries |
|---|---:|
| Refused: `Int`, `Nat` or `STRING` as a value | 1,947 |
| Refused: `Int`, `Nat` or `STRING` as a set element | 1,499 |
| Refused: a function over `Int`, `Nat` or `STRING` as a value | 344 |
| Recursion deeper than 100,000 calls (exit 150) | 17 |
| Timed out at 60 s | 10 |

## Disagreements

| Class | Entries | With `ff89c00` |
|---|---:|---|
| `apalache-printer-009`, filed by the triager as `case-without-matching-arm` | 17 | 15 match TLC on the module with parentheses restored; 2 refused (`Int` as a value) |
| `apalache-printer-009`, by `shapes.py` | 8 | 7 as before (one, `f5c7607e`, matches TLC with parentheses restored); 1 refused |
| Initial-state order | 9 | 8 as before; 1 refused |
| `TRUE \/ e` in an action, `e` failing, before the last assignment | 4 | match TLC |
| `TRUE \/ e'` after the last assignment (spock-03's shape) | 1 | matches TLC |
| Lazy function constructor | 4 | as before, documented |
| `Int` as a value | 2 | refused |

1. **`apalache-printer-009`, 25 entries.** The triager filed 17 as
   `case-without-matching-arm` because TLC's diagnostic is "CASE with no conditions true".
   Each has an inner CASE as an arm's value, which Apalache prints without parentheses. With
   the inner CASE parenthesized, TLC gives Spock's verdict on all 17, and the same state counts
   on the 4 that pass. `shapes.py` now lets the printer shape win over the diagnostic class.
   Run 2 added `f5c7607e`: `Inv == CASE var1 -> CASE var1 -> var1 [] OTHER -> var1`.
2. **Initial-state order, 9 entries** (`40b26623`, `595237e8`, `86f5be7d`, `935e21fd`,
   `a60d66e0`, `a7c3d32d`, `b15ea6fc`, `bb9be78b`, `e00df014`;
   [conformance note](../../conformance/initial-state-order-error-or-violation.md)). TLC stops
   at a violation in its first initial state. With `-continue`, it reaches the evaluation error
   Spock reports.
3. **`TRUE \/ e` in an action, 4 entries** (`10316fa9`, `2df970f3`, `f4a81c72`, `4b69d9ff`).
   TLC enumerates the disjuncts of `Init` or `Next` as branches while some variable is
   unassigned, so it evaluates `e` even when the left disjunct is TRUE. Once every variable is
   assigned, it evaluates the conjunct as a Boolean and short-circuits. The translator
   short-circuited in both places. TLC failed (a CHOOSE without a witness, or a function
   applied outside its domain), and Spock completed. The translator now branches while a
   variable is unassigned and short-circuits after:

   ```tla
   Next == x < 3 /\ (TRUE \/ Head(Tail(<<1>>)) = 1) /\ x' = x + 1
   ```

   TLC exits 255, which is `spec_eval` since ADR 0035, and Spock now exits 75. With the
   disjunct after `x' = x + 1`, both pass. Run 2 added `02b66cba`, where the disjunct after
   the last assignment is primed; the translator had branched on it, and now short-circuits
   as TLC does.
4. **Lazy function constructors, 4 entries** (`09d36bbf`, `60f8e7f3`, `8aa3c546`,
   `9582c67a`). TLC builds `[x \in S |-> e]` without evaluating `e` until something forces the
   function. In these entries, the constructor sits in a record or tuple that nothing forces,
   and `e` fails. Spock builds maps eagerly (joshvera/spock RFD0004, "No lazy values") and
   fails. In TLA<sup>+</sup> the models are valid: `Head(<<>>)` is an unspecified value, so
   TLC's pass is right, and Spock's error is a false alarm, never a missed one. A refusal of
   every constructor with a partial body inside a tuple or record lost 13% of a
   5,000-entry sample of agreeing entries and still missed bodies passed in as operator
   arguments. So the difference is documented in
   [`lazy-function-constructor`](../../conformance/lazy-function-constructor.md) instead.
5. **`Int` as a value, 2 entries** (`46540741`, `61312912`). `Nat` as a CASE arm tested only by
   `\notin`, and `x' \in <<Int, ...>>[k]`. TLC holds the set and tests membership. The
   translator emitted a failure there; it now refuses (exit 1).

## Corrections to spock-03

- **Item 3, "TLC stage against TLC run alone"** (`4f7e01fe`, `e178480c`, `eaaa1d97`). The
  harness was right. The standalone reruns had passed `-nowarning`, which makes TLC evaluate
  `TRUE \/ e` after every variable is assigned
  ([issue 9](https://github.com/joshvera/model-checker-hardening/issues/9)). In TLC's default
  mode, which FuzzTLA uses, TLC short-circuits there. In these entries `e` contains a prime,
  and the translator branched on any disjunct with a prime. It now short-circuits once every
  variable is assigned, as TLC does.
- **Item 4, "Lazy function constructors".** The claim that TLC never evaluates a constructor's
  body inside a set was wrong. TLC evaluates the body whenever it compares or fingerprints the
  function, so `IsFiniteSet({[a \in {1} |-> Head(<<>>)]})` fails in TLC. What stays lazy is a
  constructor that nothing forces, such as a record field or tuple element not selected. Item 4
  of this report covers that.

## Rechecks

The translator at `ff89c00` was run on a 5,000-entry sample of agreeing entries (seed
20261211). It refused 48 of them (`Int` as a value). It changed no verdict against TLC's
stored one. On every passing entry, its generated and distinct state counts equal TLC's.

## Next

- Give worker startup its own timeout (issue 14).
- Look at the 17 entries where Spock hits its recursion limit; TLC's verdict on them was not
  recorded.
