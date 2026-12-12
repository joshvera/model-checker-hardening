# spock-03: a 500,000-entry pbt campaign of TLC against Spock

This report covers the second long campaign of TLC against Spock as the generic checker
([ADR 0033](../decisions/0033-generic-checker.md)), run on joshvera's fork. Setup and
terminology follow [spock-02](spock-02-pbt.md). Spock reads no TLA<sup>+</sup>, so every
disagreement comes from one of three sources: a Spock defect, a translator defect, or a
semantic difference. The translator was `redteam/fuzztla/tla2spock.py` in joshvera/spock during
the run. It now lives in this repository, at [`script/spock`](../../script/spock/README.md).

## Summary

- **No disagreement was attributed to Spock; 4 were unexplained when this report was
  written.** 496,375 entries were compared, and 44 disagreed. Every cause located was in the
  translator, the harness, or a value Spock cannot express. The 4 unexplained are the 3 TLC
  stage entries and `a939ad02` (see [After the report](#after-the-report)). 777 entries crashed in Spock.
  770 of those are the translator refusing `{Int}` as a set element, as intended.
- **The translator is fixed for 18 of the 44.** joshvera/spock
  [PR 93](https://github.com/joshvera/spock/pull/93) and this repository's `script/spock` at
  `c08a199` cover them: 14 now match TLC, and 4 are refused (exit 1, not compared). Each fixed
  entry was rerun with standalone TLC on its printed module.
- **26 remain, none a Spock defect.**
  - 17 are the known printer defect
    [`apalache-printer-009`](../../findings/apalache-printer/apalache-printer-009.md).
  - 2 are an initial-state order difference
    ([conformance note](../../conformance/initial-state-order-error-or-violation.md)).
  - 3 are entries where FuzzTLA's TLC stage disagrees with TLC run alone on the same printed
    module, and Spock agrees with TLC run alone.
  - 3 are a translator gap not yet fixed (lazy function constructors).
  - 1 is not pinned down.
- **Spock is cheap here.** Its summed worker time was 19 h 33 min, against TLC's 3 d 14 h 35 min.
  That includes translation, which runs in Python for each entry.

## Setup

| Item | Value |
|---|---|
| Technique, kind | `pbt`, `module`; `ignore = ["unbound", "exotic"]` |
| Generic checker | `properties = false`, `apalache = false`, `fairness = false`; `timeout_sec = 60`, `max_heap_mb = 0`, Spock address space 4,096 MB |
| Workers | `MAX_CPUS=6`: tlc 1, tlcn 4, apalache 6, generic 6; `run --max-cpus=6` |
| TLC | `TLC2 Version 2026.12.06.053005 (rev: ee917f6)` |
| FuzzTLA | joshvera/model-checker-hardening `4db5488` (`4db5488140a07c1df9b31897fa1b9fbf920c3fdf`) |
| Spock | joshvera/spock `d95fa15` (`d95fa1550e01263567b740f9034316ea887c4d13`), binary and translator, `--profile gate`, Rust 1.97 |
| Rechecks | translator at joshvera/spock `55db389` and `76a7679` (`76a76799b8ab69085038996d7131385b3ebf4ff6`) with the `d95fa15` binary; then this repository's `script/spock` at `891ddab` and `c08a199` (`c08a1992a1bdb7dafb38fc7838ec6e457647ebf3`) with Spock `2ae51fc` (`2ae51fc98354da92d2fe0a112fb1f1e2be582bc2`) |
| Apalache | not run |
| Machine | Apple M4 Max, 16 cores, 128 GiB; OpenJDK 25.0.5.1 |
| Run | seed 4007729851273737474, 499 generations. Run 1: 2026-12-07 15:02 to 2026-12-08 01:52 UTC, about 227,000 entries. Run 2 (`fuzztla run --continue`): 2026-12-08 02:26 to 12:47 UTC, paused by SIGSTOP from about 03:03 to 04:08 |

Run 1 ended with "TLC worker did not start within PT30S": other jobs on the machine had pushed
its load average to about 90 on 16 cores. The corpus was intact, and run 2 continued it. The
pause cost one entry, `66df6a2a`, a Spock timeout recorded at the moment of SIGCONT. Spock had
passed it.

## Outcomes

| Checker | Pass | Cex | Fail | Crash | Summed worker time |
|---|---:|---:|---:|---:|---|
| TLC | 143,717 | 91,780 | 261,647 | 2,654 | 3 d 14 h 35 min |
| Spock | 143,710 | 91,752 | 263,559 | 777 | 19 h 33 min |

The aggregator compared 496,375 entries: 496,331 agree and 44 differ. The quality gate kept
7,260. TLC's crashes are the known exit 255 of [`tlc-002`](../../findings/TLC/tlc-002.md), so those
entries were not compared.

| Spock crashes | Entries |
|---|---:|
| Refused: `Int`, `Nat` or `STRING` as a set element | 770 |
| `SUBSET` of more than 2^20 subsets (TLC errors on two; it had not finished the third after 240 s) | 3 |
| Recursion over 100,000 calls computing `255^1391747379` (TLC errors with an overflow; both refuse) | 1 |
| Timed out at 60 s: machine load (`07b71cab`), the pause (`66df6a2a`), and `UNION SUBSET` (`9584b94d`, fixed) | 3 |

## Disagreements fixed in the translator

| Rule (TLC) | Fix | Entries |
|---|---|---|
| `S \intersect T` and `S \ T` evaluate `T` even when `S` is empty, unless TLC keeps `T` lazy; `T \subseteq Nat` (or `Int`, `STRING`, `Seq(S)`) tests each element | PR 93 | 11 |
| `Int` as a value TLC holds (`x' = Int`, `Int \in S`, `[x \in Int \|-> e]`): refused, exit 1 | PR 93 | 4 |
| `x \in {Int, S}` compares `x` with `Int`, which is an error | `script/spock` `c08a199` | 3 |

Two more rules from PR 93 cover crashes: `SUBSET S` with 20 or more elements is an error, and
so is `UNION SUBSET S` from 17 on, where TLC's summed size passes 1,000,000.

Entries that TLC errors on and Spock passes are the soundness-relevant kind. Two causes
produced them. An empty left side of `\intersect` or `\` skipped an evaluation TLC performs,
and in 3 entries the translator dropped `Int` from an enumeration instead of comparing against
it.

`Int \union S` is now refused as well (exit 1): TLC keeps it as a lazy value. In `e45d94ca`
it fed an initial state that a later conjunct ruled out, so TLC passed while Spock failed.

## Remaining disagreements

1. **A nested CASE printed without parentheses**, 17 entries: the open finding
   [`apalache-printer-009`](../../findings/apalache-printer/apalache-printer-009.md), as in
   spock-02. SANY attaches the outer CASE's trailing arms, `OTHER` included, to the inner CASE.
   TLC then errors with "Attempted to evaluate a CASE with no conditions true". Spock follows
   the IR.
2. **Order of initial states** (`b1fb6081`, `ffc95eba`;
   [conformance note](../../conformance/initial-state-order-error-or-violation.md)). In both,
   `var0 \in {"", "1"}` and the invariant applies a function at `var0`. That is an error for
   one value and FALSE for the other. TLC checked `"1"` first.
3. **FuzzTLA's TLC stage against TLC run alone** (`4f7e01fe`, `e178480c`, `eaaa1d97`). Each
   module has a disjunct `TRUE \/ e` in `Next`, where `e` errors. TLC run alone on the printed
   module, with `-workers 1` and the same `tla2tools.jar`, errors on it, and so does Spock. The
   TLC stage reported a counterexample or a pass. The cause is in the harness, not in either
   checker, and is not yet located.
4. **Lazy function constructors** (`51d6cb83`, `f23fdd20`, likely `a939ad02`). TLC does not
   evaluate the body of `[x \in S |-> e]` until the function is applied. One example is a
   constructor inside a set, as in `IsFiniteSet({[a \in S |-> e]})`. Spock builds its maps
   eagerly, so an error in `e` that TLC never reaches fails the check. `a939ad02` may instead be
   an initial-state order difference. This gap is not fixed.

## Next

- Rerun the 44 disagreements and a fresh corpus with the translator in `script/spock`, which
  now includes the fixes above.
- Locate the TLC stage's difference from TLC run alone (item 3).
- Give the triager a signature for aggregator disagreements caused by apalache-printer-009.
  Those make up 17 of the 26 remaining disagreements.

## After the report

- The 3 TLC stage entries (item 3) are explained: the standalone reruns passed
  `-nowarning`, under which TLC evaluates `e` in `TRUE \/ e` after all primed variables are
  assigned. Default TLC short-circuits, as the TLC stage did, and Spock is stricter than
  default TLC on these entries (fork issue #9).
- The lazy function constructor gap (item 4) is an intended difference: Spock builds maps
  eagerly and can fail where TLC passes
  ([conformance note](../../conformance/lazy-function-constructor.md)). The translator refused
  `DOMAIN [x \in S |-> e]` inside a tuple for a while (fork PR 10); spock-04 dropped that
  refusal. Of the 3 spock-03 entries it covered, `51d6cb83` is a lazy constructor,
  `810f0c40` is apalache-printer-009, and Spock now agrees with TLC on `5d02721c`. `a939ad02` was later traced to a lazy constructor.
- Every one of the 44 entries is now a case in
  [`script/spock/regressions`](../../script/spock/regressions/README.md), replayed in CI
  against TLC and Spock at `SPOCK_REV`. Its `cases.tsv`, not this list, is the current count.
- A 1,000,000-entry run became [spock-04](spock-04-pbt.md). The 43 disagreements of its
  first 945,277 entries are cases too.
