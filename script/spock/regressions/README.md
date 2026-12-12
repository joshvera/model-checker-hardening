# Spock-vs-TLC campaign disagreements, replayed

Every entry on which Spock and TLC disagreed in the fork's campaigns, kept so that CI can check
each one again. `raw/` holds the entries as the campaigns left them (see
[`raw/README.md`](raw/README.md)); `cases.tsv` gives each one a cause; `replay.py` runs TLC and
Spock on each and fails when a case no longer holds. The rules per cause are in `replay.py`'s
docstring and pinned by `../tests/test_regressions.py`.

```
make package spock-build
mvn -q dependency:copy-dependencies -DincludeArtifactIds=gson -DoutputDirectory=target/tlc-deps -Dmdep.stripVersion=true
mvn -q dependency:copy -Dartifact=com.sun.mail:mailapi:1.6.2 -DoutputDirectory=target/tlc-deps -Dmdep.stripVersion=true
python3 script/spock/regressions/replay.py \
  --tlc target/tla2tools.jar:target/tlc-deps/gson.jar:target/tlc-deps/mailapi.jar \
  --spock-tlc target/checkers/spock-<rev>/spock_tlc.py
```

`--tlc` is a classpath. The Maven snapshot of `tla2tools.jar` leaves out `javax.mail` and Gson,
which `tlc2.TLC` loads, so it needs both beside it; a release `tla2tools.jar` does not.

The replay prints one line per case and the number that hold. `.github/workflows/spock.yml`
runs it on every change to `script/spock`, `SPOCK_REV` or `pom.xml` (which pins TLC), and weekly.

## Campaigns

- `spock-100k`: [spock-02](../../../docs/reports/spock-02-pbt.md).
- `spock-500k`: [spock-03](../../../docs/reports/spock-03-pbt.md).
- `spock-1m`: the first 945,277 entries of [spock-04](../../../docs/reports/spock-04-pbt.md),
  `SPOCK_REV` 07d728b, translator at 5642879, before the run stopped and was resumed.

## Causes

Where it can, a cause is something the replay checks, not a judgement typed in:

- `fixed`: Spock agrees with TLC.
- `refused`: the translator refuses the module.
- `printer-009`: Spock, on the IR rewritten the way SANY misreads the printed module
  (`rewrites.misparse`), gives TLC's verdict; where the rewrite does not apply, the IR has the
  defect's shape and TLC reports a CASE with no true guard.
- `tlc-nowarning`: TLC with `-nowarning` gives Spock's verdict.
- `init-order` ([conformance note](../../../conformance/initial-state-order-error-or-violation.md)):
  TLC with `-continue` fails where Spock fails.
- `tlc-next-disjunct`: `Next` has the `TRUE \/ e` disjunct TLC splits into its own action.
- `lazy-fun-ctor`: TLC, on the module with every unapplied function constructor forced
  (`rewrites.force`), gives Spock's verdict.
- `infinite-value`: a translator gap found by reading the modules (`Int` or `Nat` held as a
  value); only Spock's verdict is pinned.
- `unexplained`: a disagreement nobody has traced; only Spock's verdict is pinned.

The translator changes in spock-04 (`2d0ba55` refuses `Int` as a value, `ff89c00` evaluates
`TRUE \/ e` like TLC, `b1de116` drops fork PR 10's refusal) turned every `tlc-nowarning`,
`tlc-next-disjunct` and `infinite-value` case into `fixed` or `refused`, and the 3 entries PR 10
refused (810f0c40, 0af9c012, f661a1f2) back into disagreements, which are `printer-009`. The
three causes keep their checks for later campaigns.

When a change to the translator or Spock moves a case, the replay fails. Record the new
outcome in `cases.tsv` (`--observe OUT.tsv` writes what was seen) together with the change.
