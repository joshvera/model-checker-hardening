"""crashes.py DIR: fail when a Spock crash in a campaign is neither a refusal nor a timeout.

DIR is a corpus's 02gen-crash directory, which holds each crash's diagnostic (*.stacktrace). A
refusal (`Spock translation: unsupported: ...`, exit 1) marks a module outside the
translated fragment, and a timeout a module too big for the budget; anything else is a
crash of the translator, the wrapper or Spock, which a campaign must not hide."""
import pathlib
import sys

EXPECTED = ("Spock translation: unsupported", "timed out after")


def unexpected(text):
    return not any(marker in text for marker in EXPECTED)


def main(directory):
    bad = sorted(p.stem for p in pathlib.Path(directory).glob("*.stacktrace") if unexpected(p.read_text()))
    for h in bad:
        print(f"unexpected Spock crash: {h}")
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1]))
