"""gate.py: a NEW disagreement, or a campaign that compared too little, fails the campaign."""
import csv
import pathlib
import sys
import tempfile
import unittest

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent.parent))
import gate  # noqa: E402

SUMMARY = """Entries (max_entries): 200/200

GENERIC
  Queued: 0
  Pass {gp}
  Cex {gc}
  Fail 146
  Crash 5
  Summed worker time: 31s

AGGREGATOR
  Queued: 0
  Agree {agree}
  Differ {differ}
  Summed worker time: 2s
"""


class Gate(unittest.TestCase):
    def run_on(self, agree=195, differ=0, gp=18, gc=31, rows=None, **floors):
        with tempfile.TemporaryDirectory() as tmp:
            corpus = pathlib.Path(tmp)
            (corpus / "summary.txt").write_text(SUMMARY.format(agree=agree, differ=differ, gp=gp, gc=gc))
            if rows is not None:
                (corpus / "differ").mkdir()
                with (corpus / "differ" / gate.TRIAGE).open("w", newline="") as f:
                    csv.writer(f).writerows([["entry_hash", "issue"], *rows])
            return gate.problems(corpus, **floors)

    def test_clean_smoke_passes(self):
        self.assertEqual(self.run_on(min_agree=150, min_verdicts=30), [])

    def test_new_disagreement_fails(self):
        out = self.run_on(differ=3, rows=[["aaaa", "NEW"], ["bbbb", "apalache-printer-009.md"]])
        self.assertEqual(out, ["NEW disagreement with TLC: aaaa"])

    def test_explained_disagreement_passes(self):
        self.assertEqual(self.run_on(differ=1, rows=[["bbbb", "apalache-printer-009.md"]]), [])

    def test_untriaged_disagreement_fails(self):
        self.assertEqual(len(self.run_on(differ=2)), 1)

    def test_everything_refused_fails(self):
        # The attack of the theater review: 3 of 200 compared, 197 refused.
        out = self.run_on(agree=3, gp=0, gc=0, min_agree=150, min_verdicts=30)
        self.assertEqual(len(out), 2)

    def test_missing_summary_fails(self):
        with tempfile.TemporaryDirectory() as tmp:
            self.assertEqual(len(gate.problems(tmp)), 1)


if __name__ == "__main__":
    unittest.main()
