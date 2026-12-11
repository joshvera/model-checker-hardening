"""shapes.py: a NEW aggregator deviation whose module has a printer defect's shape names it."""
import csv
import pathlib
import sys
import tempfile
import unittest

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent.parent))
import shapes  # noqa: E402

CASE = """printer-nested-case-arm: PrettyWriter lets a CASE nested in a non-last arm absorb ...
  status: open
  reference: ../findings/apalache-printer/apalache-printer-009.md
  matched:
    CASE x = 1 -> (CASE y = 1 -> 2) [] OTHER -> 3
"""
OTHER = """modulo-by-literal-zero: x % 0
  status: open
  reference: ../conformance/modulo.md
  matched:
    x % 0
"""


class Shapes(unittest.TestCase):
    def run_on(self, rows, known):
        with tempfile.TemporaryDirectory() as tmp:
            corpus = pathlib.Path(tmp)
            with (corpus / shapes.TRIAGE).open("w", newline="") as f:
                csv.writer(f).writerows([["entry_hash", "issue"], *rows])
            (corpus / "differ" / shapes.DIRECTORY).mkdir(parents=True)
            for h, text in known.items():
                (corpus / "differ" / shapes.DIRECTORY / f"{h}.known").write_text(text)
            self.assertEqual(shapes.main(tmp), 0)
            with (corpus / "differ" / shapes.TRIAGE).open(newline="") as f:
                triage = dict(list(csv.reader(f))[1:])
            with (corpus / "differ" / shapes.SHAPES).open(newline="") as f:
                found = dict(list(csv.reader(f))[1:])
            return triage, found

    def test_printer_shape_names_the_finding(self):
        triage, found = self.run_on([["a", "NEW"], ["b", "NEW"], ["c", "NEW"]],
                                    {"a": CASE, "b": OTHER, "c": shapes.NO_MATCH + "\n"})
        self.assertEqual(triage, {"a": "apalache-printer-009.md", "b": "NEW", "c": "NEW"})
        self.assertEqual(found, {"a": "printer-nested-case-arm", "b": "modulo-by-literal-zero", "c": ""})

    def test_printer_shape_wins_over_a_diagnostic_class(self):
        triage, _ = self.run_on([["a", "case-without-matching-arm.md"], ["b", "head-of-empty-sequence.md"]],
                                {"a": CASE, "b": OTHER})
        self.assertEqual(triage, {"a": "apalache-printer-009.md", "b": "head-of-empty-sequence.md"})

    def test_ids_name_signatures_of_all_defects(self):
        root = pathlib.Path(__file__).resolve().parents[3]
        text = (root / "signatures" / "all-defects.toml").read_text()
        for i, finding in shapes.PRINTER_FINDINGS.items():
            self.assertIn(f'id = "{i}"', text)
            self.assertTrue((root / "findings" / "apalache-printer" / finding).exists(), finding)


if __name__ == "__main__":
    unittest.main()
