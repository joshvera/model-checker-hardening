"""shapes.py CORPUS: attribute aggregator deviations to printer defects by the module's shape.

script/triager.py classifies an aggregator deviation only by the failing checker's diagnostic.
A printer defect has none: Apalache prints source that TLC reads as a different module, so TLC
completes with its own verdict, and the entry stays NEW. campaign.sh writes, for each entry of
03aggregator-fail, the known-defect signatures of signatures/all-defects.toml that its module
matches (`fuzztla print --known-defects`, CORPUS/differ/03aggregator-fail/<hash>.known).

This script rewrites the triager's rows whose module matches a printer signature in
PRINTER_FINDINGS to that finding, whatever the triager's diagnostic class (in spock-04, 17
printer-009 entries matched case-without-matching-arm first), writing CORPUS/differ/03aggregator-fail-triage.csv, and lists
every entry's matches in CORPUS/differ/03aggregator-fail-shapes.csv. A signature is a shape, not
a proof: the deviation together with the shape attributes the entry, as the 17 printer-009
entries of spock-03 were attributed by hand."""
import csv
import pathlib
import sys

# Printer signatures of all-defects.toml, by id, and the finding each one stands for.
PRINTER_FINDINGS = {"printer-nested-case-arm": "apalache-printer-009.md"}
NEW = "NEW"
TRIAGE = "03aggregator-fail-triage.csv"
SHAPES = "03aggregator-fail-shapes.csv"
DIRECTORY = "03aggregator-fail"
NO_MATCH = "no known defects"


def signature_ids(report):
    """The ids of a `print --known-defects` report: each match opens with `id: description`."""
    return [line.split(":", 1)[0] for line in report.splitlines()
            if line and not line[0].isspace() and line != NO_MATCH and ":" in line]


def attribute(issue, ids):
    """A printer shape wins over a diagnostic class: TLC checked a different module, so its
    diagnostic (often "CASE with no conditions true") is a symptom of the printer defect."""
    return next((PRINTER_FINDINGS[i] for i in ids if i in PRINTER_FINDINGS), issue)


def main(corpus):
    corpus = pathlib.Path(corpus)
    differ = corpus / "differ"
    triage = corpus / TRIAGE
    if not triage.exists():
        return 0
    with triage.open(newline="") as f:
        rows = list(csv.reader(f))
    header, body = rows[0], rows[1:]
    shapes = {}
    for row in body:
        known = differ / DIRECTORY / f"{row[0]}.known"
        shapes[row[0]] = signature_ids(known.read_text()) if known.exists() else []
    differ.mkdir(exist_ok=True)
    with (differ / TRIAGE).open("w", newline="") as f:
        out = csv.writer(f)
        out.writerow(header)
        out.writerows([h, attribute(issue, shapes[h])] for h, issue in body)
    with (differ / SHAPES).open("w", newline="") as f:
        out = csv.writer(f)
        out.writerow(["entry_hash", "signatures"])
        out.writerows([h, " ".join(ids)] for h, ids in shapes.items())
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1]))
