# spock-01: the first pbt campaigns of TLC against Spock

This report records the first campaigns of TLC against [Spock](https://github.com/joshvera/spock)
as the generic checker ([ADR 0033](../decisions/0033-generic-checker.md)), on joshvera's fork.
Spock reads no TLA<sup>+</sup>: `spock_tlc.py` and `tla2spock.py` (joshvera/spock
`redteam/fuzztla/`) translate each module's typed JSON IR (`{ir}`) into a Spock spec, run
`spock check`, and answer with TLC's exit statuses and statistics line. A disagreement is
therefore a defect of Spock, of the translator, or a semantic difference; this report separates
them. Spock campaigns are numbered `spock-NN` so they never collide with upstream's `corpusNN`.

## Summary

- **No disagreement was attributed to Spock.** Five campaigns of 200 and 1,000 entries. Every disagreement was
  the translator missing a TLC rule; each was fixed in the translator and rechecked against the
  verdicts TLC recorded for those entries.
- **The last campaign agreed on every entry.** Campaign 5, with the translator at Spock
  `c20738c`: 995 of 995 checked entries agree on the verdict, and every search both tools
  completed reached the same number of distinct states. Spock crashed on none; TLC crashed on 4.
- **Spock is cheap here.** Its worker time was 14 to 18% of TLC's (2 min 23 s against
  14 min 49 s in campaign 5), translation included.
- **Scale.** These are smoke-sized campaigns on GitHub-hosted runners (4 vCPUs). Long campaigns
  run on a larger machine with a persistent corpus (`redteam/fuzztla/run-local.sh`).

## Setup

| Item | Value |
|---|---|
| Technique, kind | `pbt`, `module`; `ignore = ["unbound", "exotic"]` (the defaults) |
| Generic checker | `generic/spock.toml`: `properties = false`, `apalache = false`, `fairness = false`, so the corpus is state invariants only, without `Apalache`/`Variants` operators |
| Checkers | `tlc` and `generic`; `[workflow.generic] max_heap_mb = 0` (no systemd user manager on the runners); the wrapper limits spock's address space to 4,096 MB; `timeout_sec = 60` |
| TLC | the `tla2tools` 1.8.0-SNAPSHOT that FuzzTLA's build resolved on 2026-12-06 |
| FuzzTLA | tlaplus/model-checker-hardening `fba7108` (`fba710857834a9edade03bfcbb5a37ab117d78fe`) |
| Spock | joshvera/spock branch `claude/project-thread-0ba8kt`, commits below; `spock check --json --workers 1` |
| Apalache | not run |
| Run | 2026-12-06, GitHub Actions `ubuntu-latest`, workflow `.github/workflows/fuzztla.yml` |

## Campaigns

| # | Spock (translator) | Seed | Entries | Agree | Differ | Spock crash | Spock / TLC worker time |
|---|---|---|---:|---:|---:|---:|---|
| 1 | `5ec571a` | 7293864867581868511 | 200 | 183 | 16 | 0 | 45 s / 4 min 16 s |
| 2 | `e0cd25c` | 4716135441297554326 | 1,000 | 972 | 23 | 4 | 2 min 49 s / 19 min 44 s |
| 3 | `f54af1b` | 7138566931750901031 | 1,000 | 964 | 29 | 3 | 2 min 42 s / 19 min 7 s |
| 4 | `eccc678` | 8238627017718251196 | 1,000 | 912 | 87 | 0 | 2 min 41 s / 18 min 54 s |
| 5 | `c20738c` | 4137873923710153921 | 1,000 | 995 | 0 | 0 | 2 min 23 s / 14 min 49 s |

Each campaign is a fresh corpus; the remaining entries of each row are TLC crashes, which the
aggregator does not compare.

## What the disagreements were

All in the translator, in the order the campaigns found them:

1. **Constant-level invariants** (campaigns 1, 2, 4: 15, 20 and 87 entries). TLC evaluates an
   invariant whose level is constant once, before any state. FALSE fails the check ("The
   invariant of Inv is equal to FALSE", `spec_eval`) even when no initial state exists; an
   evaluation error there is ignored, and the invariant is then checked on states as usual.
   The level is SANY's, which is syntactic: a variable named only in a LET definition or in
   an operator argument that is never used still makes the invariant state-level. Matches
   [constant-false-invariant](../../conformance/constant-false-invariant.md), whose
   command-line wording (error 2230, exit 151) differs from the worker's.
2. **Integer literals outside 32 bits** (campaign 1: 1 entry). TLC refuses the module wherever
   the literal stands, including an unused operator argument, and FuzzTLA prints −2³¹ as
   `-2147483648`, whose literal is too big
   ([integer-outside-tlc-range](../../conformance/integer-outside-tlc-range.md)).
3. **`x^1` recursed into `0^0`** (campaign 2), a translator bug.
4. **`[x \in Int |-> e][a]`** (campaign 3): the lazy application tested `a \in Int` by
   enumerating `Int`.
5. **`DOMAIN` of a record or tuple** (campaign 3) skipped evaluating its operand, which can fail
   ([lazy-function-constructor](../../conformance/lazy-function-constructor.md) is the
   general pattern).
6. **`UNCHANGED e` of an expression** (campaign 2/3 crashes), which the translator did not
   support; it is `e' = e`.

The translator keeps TLC's semantics where Spock's differ: 32-bit integers with TLC's errors,
floor `\div`, call-by-name operators, lazy function application, first-true-guard `CASE`, and
TLC's string order for `CHOOSE` over strings and model values. `redteam/fuzztla/README.md`
lists the rules.

## Next

- Long campaigns with a persistent corpus on a larger machine, starting at Spock `7db83ce` (test-generation after PR 54).
- Widen the fragment once the invariant-only corpus stays clean: temporal properties and
  fairness map to Spock's `properties` and `fairness`.
- Spock-specific defects go to `findings/spock/`; intended Spock-vs-TLC differences to
  `conformance/` with a signature in `signatures/`.
