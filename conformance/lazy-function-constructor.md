# TLC and everystate defer different subexpressions

Observed in corpus96-everystate, TLC against everystate, in both directions. Among the 1,996
aggregator deviations, 2 entries where TLC passed and everystate failed reduce to the shapes
below; 9 more of that direction were not reduced. The 37 entries where TLC reported an
undefined expression, other than `0^0` or a comparison with an infinite set, and everystate
passed are the opposite direction; they were not reduced one by one.

Both checkers evaluate lazily: an undefined subexpression is not an error unless the checker
evaluates it. They defer different subexpressions, so an undefined value that one checker
never evaluates stops the other one:
- **TLC** keeps a function constructor `[x \in S |-> e]` unevaluated while it is an element
  of a tuple and only its domain is needed. It evaluates `e` when the constructor is the
  direct operand of `DOMAIN`, of an operator such as `VariantTag`, or of a `LET` definition.
- **everystate** evaluates `e` as soon as the constructor becomes an element of a tuple, but
  skips it when `DOMAIN` is applied to the constructor itself. Its `Variant` is built in and
  defers the value under `VariantTag` and `VariantGetOrElse`.

FuzzTLA's `Variants` module defines `Variant(tag, v)` as `[t \in {tag} |-> v]`, so every
generated variant is such a constructor in TLC. Neither tool is wrong: an undefined value has
no specified result, and each tool's output is the outcome of its evaluation order.

Observed with everystate `v0.4.6` (mattzcarey/everystate
`d29a5f40b0c0f05a664d0fda877342ef8fb05564`) and unchanged at `d3cbb45b5521`, against TLC
`faafd17` (tlaplus/tlaplus `faafd1753ce53f89ea378419a697cfd2c905f3b7`). Apalache (`0.63.0`,
`67b8ec69`) did not run. FuzzTLA `26cae06e`.

## Representative MWE

```tla
---- MODULE LazyConstructor ----
EXTENDS Integers, Sequences, Variants
VARIABLE f
Init == f = [i \in {"1"} |-> FALSE]
Next == UNCHANGED f
Inv == DOMAIN (<<[i \in {1} |-> f["ZH"]]>>[1]) = {1}
====
```

With `INIT Init`, `NEXT Next` and `INVARIANT Inv`, TLC exits 0, and everystate exits 76 with
`Attempted to apply function: ("1" :> FALSE) to argument "ZH", which is not in the domain of
the function.`

### Variants

Each row is the body of `Inv ==` in the module above. "Error" is the function-application
error.

| `Inv` | TLC | everystate |
| --- | --- | --- |
| `DOMAIN (<<[i \in {1} \|-> f["ZH"]]>>[1]) = {1}` | no error | error |
| `VariantTag(<<Variant("T", f["ZH"]), "">>[1]) = "T"` | no error | error |
| `DOMAIN [i \in {1} \|-> f["ZH"]] = {1}` | error | no error |
| `LET g == [i \in {1} \|-> f["ZH"]] IN DOMAIN g = {1}` | error | no error |
| `VariantTag(Variant("T", f["ZH"])) = "T"` | error | no error |
| `[i \in {1} \|-> f["ZH"]] # <<>>` | error | error |

Under `ENABLED`, the same difference meets an unbound primed variable. In entry `ceb98dae`,
TLC passes and everystate reports `the identifier var0 is either undefined`; it reduces to
`Inv == ENABLED (DOMAIN ((<<[i \in {1} |-> x]>>[1])') = {1})` with `Next == x' = x`, on which
TLC exits 0 and everystate 76.

## WarpSpec

WarpSpec evaluates such a constructor's body where TLC does not, and fails where TLC passes;
this is the WarpSpec defect [`warpspec-003`](../findings/warpspec/warpspec-003.md).

## Spock

Spock, the generic checker of joshvera's fork, builds maps eagerly by design (joshvera/spock
RFD0004, "No lazy values"). `script/spock` translates `[x \in S |-> e]` as a map built from
every `x`, so Spock evaluates `e` wherever the constructor occurs. Where TLC never forces the
function, an undefined `e` stops Spock and not TLC. The difference only runs that way: Spock
fails with `spec_eval` where TLC passes or finds a counterexample.

The translator matches TLC in two places: a constructor applied at once, and one picked out
of a tuple by `<<...>>[i]` (only the picked element is evaluated). It does not refuse other
shapes. A refusal of every constructor with a partial body inside a tuple or record cost 13%
of a 5,000-entry sample of agreeing entries, and it still missed bodies supplied as operator
arguments.

Observed in [spock-04](../docs/reports/spock-04-pbt.md) on `09d36bbf`, `60f8e7f3`, `8aa3c546`
and `9582c67a`, and in spock-03 on `51d6cb83`. Spock
`07d728b` (joshvera/spock `07d728b24dd824eed546970dc6912a8641f03ce9`), TLC 2026.12.06.053005
(rev `ee917f6`), FuzzTLA fork `5642879`.

```tla
---- MODULE LazyRecordField ----
EXTENDS Integers, Sequences
VARIABLE x
Init == x = "d"
Next == x' = [f0 |-> "v", f1 |-> [t \in {1} |-> Head(Tail(<<1>>))]]["f0"]
Inv == TRUE
====
```

TLC exits 0, and Spock exits 75 with "head of an empty sequence". Writing `.f0` for `["f0"]`
makes TLC fail as well.
