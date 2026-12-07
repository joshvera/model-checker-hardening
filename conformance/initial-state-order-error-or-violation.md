# Initial-state order: error or violation

Observed in [spock-02](../docs/reports/spock-02-pbt.md): 3 of 25 aggregator deviations
between TLC and Spock as the generic checker, on entries `7f095de8`, `b670e514` and
`54565034`. The verdicts went both ways. On two entries TLC found a counterexample while
Spock failed with `spec_eval`; on the third, TLC failed and Spock found the counterexample.

In each of these modules, the invariant is FALSE in one initial state and fails to evaluate
in another (a function applied outside its domain, or a `CASE` with no true arm). TLC checks
initial states one at a time in its own value order and stops at the first state that
violates the invariant or makes it fail. It does not look past an evaluation error for a
violation. The order of the set literal in the source makes no difference. Spock does the
same in its own value order, in which strings are ordered as variant constructors. So the
two checkers stop at different states.

Neither verdict is wrong. The module both violates its invariant and contains an undefined
expression, and each checker reports the first of the two it meets. Spock does not take
TLC's value order or exploration order as a goal (joshvera/spock RFD0001, Non-goals).

## Representative MWE

```tla
---- MODULE InitOrderErrorVsViolation ----
EXTENDS Integers
VARIABLE x
Init == x \in {"1", ""}
Next == UNCHANGED x
Inv == [k \in {"1", "2", "3"} |-> FALSE][x]
====
```

With `INIT Init`, `NEXT Next` and `INVARIANT Inv`, TLC 2026.12.06.053005 (rev `ee917f6`) reports "Invariant Inv is violated by the initial state: x = "1"" (exit 12). It does the same when Init is
written `x \in {"", "1"}`. With the domain changed to `{"", "2", "3"}`, it fails on `x = "1"`
("not in its domain", exit 75), even though `x = ""` violates the invariant. On the campaign
entries, Spock reached the `""` state first. The MWE was run on TLC only, since Spock reads
FuzzTLA's IR, not TLA+ source.
