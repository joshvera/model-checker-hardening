# Raw Spock-vs-TLC campaign disagreements

Copied read-only from the FuzzTLA corpora on Josh's Mac (`~/fuzztla-corpora/`), for turning
into committed regression tests. Home paths in text files (logs, summaries, `config.toml`, stacktraces) were rewritten to `~`.

## Campaign corpora

| dir | entries | aggregator Differ | Spock crashes (02gen-crash) | notes |
| --- | --- | --- | --- | --- |
| `spock-100k/` | 100,000 | 25 | 2 | complete; this is the campaign's own `differ/` export |
| `spock-500k/` | 500,000 | 44 | 777 | complete (resumed once, see `spock-500k-resume.sh`); no `differ/` export existed, so `03aggregator-fail` was exported here with `bin/fuzztla print` from the fork at 5642879 (JDK 25) |
| `spock-1m/` | incomplete | 43 by directory listing | 3,677 | the last `run --continue` died at TLC worker startup, so `summary.txt` holds only that error; 724 entries were still in `03aggregator-pass` |

Per disagreement in `<corpus>/03aggregator-fail/` (and `spock-100k/02gen-crash/`), by entry hash `H`:

- `H.tla`: the printed TLA+ module (same as `print --spec`, the module given to the parser and TLC)
- `H.json` or `H.json.gz`: the typed Apalache JSON IR the translator reads (`print --apalache-ir`); files over 1 MB are gzipped
- `H.envelope`: the decoded envelope with every stage's verdict (tlc, generic = Spock, aggregator) and the input as TLA+

No `.cfg` is printed: the module defines `Init`, `Next`, `Spec`, `Prop` and FuzzTLA writes the
TLC config at check time. The rechecks below carry the `FuzzInput.cfg` they used.

The corpus entries (`.cbor`) and the Spock crash entries are not committed (they stay in the Mac
corpora). `<corpus>/02gen-crash.tsv` lists every Spock crash: entry hash, Spock's status line and
its first diagnostic line from the `.stacktrace`. `config.toml`, `summary*.txt`, `campaign.log` and `*.run*.log` are the
corpus's own.

## Rechecks and stage-TLC

`spock-100k-recheck*`, `spock-500k-recheck*` and `spock-500k-stage-tlc` hold only small text
outputs (under 200 KB): `results*.tsv`, per-entry `status*`, `out*.txt`, `tlc-*.out`,
`FuzzInput.cfg`, `envelope.txt`, `print.err`. One file was over the limit and skipped:
`spock-500k-recheck3/ed2bc670fad2b239acaaaab0df5e35089b8451734c189e5b9a45df35792706c0/envelope.txt` (263 KB).

## Checks

- `fuzztla print` left the corpora unmodified (no file newer than the start of the export).
- `spock-500k/03aggregator-fail/183bbdf9….tla` is byte-identical to the `FuzzInput.tla` that
  `spock-500k-recheck3` used, and fresh prints of four spock-100k entries match the campaign's own
  `differ/` `.tla` and `.json`, so the printer at 5642879 renders these entries as the campaign did.
- Every `.envelope` starts with `kind:`, and all 114 `.json`/`.json.gz` files parse.
- `spock-500k` and `spock-1m` have no triage CSVs: `campaign.sh` never reached its triage step for them.
