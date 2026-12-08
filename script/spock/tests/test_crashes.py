"""crashes.py: refusals and timeouts are expected Spock crashes; anything else fails the campaign."""
import pathlib
import sys
import tempfile
import unittest

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent.parent))
import crashes  # noqa: E402


class Crashes(unittest.TestCase):
    def run_on(self, diagnostics):
        with tempfile.TemporaryDirectory() as tmp:
            for i, text in enumerate(diagnostics):
                pathlib.Path(tmp, f"{i:064x}.stacktrace").write_text(text)
            return crashes.main(tmp)

    def test_refusal_and_timeout_pass(self):
        self.assertEqual(self.run_on(["Spock exited with status 1\nSpock translation: unsupported: x\n",
                                      "Spock timed out after PT1M\n"]), 0)

    def test_other_crash_fails(self):
        self.assertEqual(self.run_on(["Spock exited with status 1\nTraceback (most recent call last):\n"]), 1)


if __name__ == "__main__":
    unittest.main()
