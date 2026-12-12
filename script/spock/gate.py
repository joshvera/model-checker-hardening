"""gate.py CORPUS [--min-agree N] [--min-verdicts N]: fail a Spock campaign that found an
unexplained disagreement with TLC, or that compared too little to mean anything.

campaign.sh runs it after triager.py and shapes.py. It reads:

- CORPUS/differ/03aggregator-fail-triage.csv (shapes.py's copy of the triager's table): every
  row still `NEW` is a Spock-vs-TLC disagreement no finding or conformance note explains. A
  disagreement with an explanation (a known finding, a printer shape) passes. With
  disagreements in the summary but no triage table, every disagreement counts as NEW.
- CORPUS/summary.txt (the `fuzztla run` summary): AGGREGATOR `Agree`, and GENERIC `Pass` plus
  `Cex`, the entries where Spock gave a verdict rather than an evaluation error or a refusal.
  --min-agree and --min-verdicts set floors on those, so a campaign in which Spock refused or
  failed every module does not pass as "no disagreement"."""
import argparse
import csv
import pathlib
import re
import sys

NEW = "NEW"
TRIAGE = "03aggregator-fail-triage.csv"


def section_counts(summary, section):
    """The `Name N` lines of one block of the summary (`AGGREGATOR`, `GENERIC`, ...)."""
    m = re.search(rf"(?m)^{section}\n((?:  .*\n?)*)", summary)
    if not m:
        return {}
    return {k: int(v) for k, v in re.findall(r"(?m)^  (\w+):? (\d+)$", m.group(1))}


def new_disagreements(corpus, differ_count):
    triage = corpus / "differ" / TRIAGE
    if not triage.exists():
        return [f"<{differ_count} untriaged>"] if differ_count else []
    with triage.open(newline="") as f:
        rows = list(csv.reader(f))[1:]
    return [h for h, issue in rows if issue == NEW]


def problems(corpus, min_agree=0, min_verdicts=0):
    corpus = pathlib.Path(corpus)
    summary_file = corpus / "summary.txt"
    if not summary_file.exists():
        return ["no summary.txt: the campaign did not run"]
    summary = summary_file.read_text()
    agg, gen = section_counts(summary, "AGGREGATOR"), section_counts(summary, "GENERIC")
    if "Agree" not in agg or "Pass" not in gen:
        return ["summary.txt has no AGGREGATOR or GENERIC counts"]
    out = [f"NEW disagreement with TLC: {h}" for h in new_disagreements(corpus, agg.get("Differ", 0))]
    if agg["Agree"] < min_agree:
        out.append(f"{agg['Agree']} entries agree, fewer than --min-agree {min_agree}")
    verdicts = gen["Pass"] + gen.get("Cex", 0)
    if verdicts < min_verdicts:
        out.append(f"Spock gave {verdicts} verdicts (pass or counterexample), fewer than --min-verdicts {min_verdicts}")
    return out


def main(argv=None):
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("corpus")
    ap.add_argument("--min-agree", type=int, default=0)
    ap.add_argument("--min-verdicts", type=int, default=0)
    a = ap.parse_args(argv)
    found = problems(a.corpus, a.min_agree, a.min_verdicts)
    for p in found:
        print(p)
    return 1 if found else 0


if __name__ == "__main__":
    sys.exit(main())
