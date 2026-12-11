# Spock-vs-TLC campaign disagreements, replayed

Every entry on which Spock and TLC disagreed in the fork's campaigns, kept so that CI can check
each one again. `raw/` holds the entries as the campaigns left them (see
[`raw/README.md`](raw/README.md)); `cases.tsv` gives each one a cause; `replay.py` runs TLC and
Spock on each and fails when a case no longer holds. The rules per cause are in `replay.py`'s
docstring and pinned by `../tests/test_regressions.py`.

```
make package spock-build
python3 script/spock/regressions/replay.py --tlc target/tla2tools.jar \
  --spock-tlc target/checkers/spock-<rev>/spock_tlc.py
```

The replay prints one line per case and the number that hold. `.github/workflows/spock.yml`
runs it on every change to `script/spock`, `SPOCK_REV` or `pom.xml` (which pins TLC), and weekly.

## Campaigns

- `spock-100k`: [spock-02](../../../docs/reports/spock-02-pbt.md).
- `spock-500k`: [spock-03](../../../docs/reports/spock-03-pbt.md).
- `spock-1m`: 1,000,000 entries at `SPOCK_REV` 07d728b, translator at 5642879. The run
  stopped early and was never triaged; its cases were classified when they were committed
  (2026-12-11).

## Causes

Where it can, a cause is something the replay checks, not a judgement typed in: `fixed`
asserts agreement; `printer-009` the module shape and TLC's CASE error; `tlc-nowarning` that
TLC with `-nowarning` gives Spock's verdict; `init-order`
([conformance note](../../../conformance/initial-state-order-error-or-violation.md)) that
TLC with `-continue` fails where Spock does; `tlc-next-disjunct` the `TRUE \/ e` disjunct
TLC splits into its own action. `lazy-fun-ctor` and `infinite-value` are translator gaps
found by reading the modules, and `unexplained` is a disagreement nobody has traced (a
translator gap, an intended difference, or a Spock defect); these only pin Spock's verdict, so
a change in it shows.

When a change to the translator or Spock moves a case, the replay fails. Record the new
outcome in `cases.tsv` (`--observe OUT.tsv` writes what was seen) together with the change.
