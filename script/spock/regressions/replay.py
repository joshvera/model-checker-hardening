#!/usr/bin/env python3
r"""Replays every Spock-vs-TLC campaign disagreement against TLC and Spock, and checks each
against the outcome recorded for it in cases.tsv.

    replay.py --tlc tla2tools.jar --spock-tlc BUNDLE/spock_tlc.py [--jobs N] [--only HASH,...]
    replay.py ... --observe OUT.tsv     # write what was observed, for a new cases.tsv row

Each case is one entry of a campaign's `03aggregator-fail` (raw/<campaign>/03aggregator-fail/
<hash>.{tla,json[.gz],envelope}). TLC runs alone on the printed module, as FuzzTLA's TLC stage
does (`-workers 1 -deadlock`, SPECIFICATION Spec, INVARIANT Inv, Apalache.tla and Variants.tla
beside it, warnings on). Spock runs through spock_tlc.py on the typed IR, as the generic
checker does. Both answers are verdicts in FuzzTLA's terms: pass, counterexample, fail (an
evaluation error), crash; a Spock crash whose output says `Spock translation: unsupported` is
`refused`.

Each case names its cause (cases.tsv); the cause says what must hold:

| cause | must hold |
|---|---|
| `fixed` | Spock's verdict is TLC's; when both pass, the distinct-state counts are equal |
| `refused` | the translator refuses the entry (exit 1, `Spock translation: unsupported`) |
| `printer-009` | Spock's verdict is the pinned one and differs from TLC's; Spock on the IR as SANY misreads the printed module (`rewrites.misparse`) gives TLC's verdict, or, where that rewrite does not apply, the IR has the shape of apalache-printer-009 (a CASE nested in a non-last arm) and TLC reports a CASE with no true guard |
| `tlc-nowarning` | Spock's verdict is the pinned one and differs from TLC's; TLC with `-nowarning` gives Spock's verdict (fork issue #9) |
| `init-order` | Spock's verdict is the pinned one and differs from TLC's; where Spock fails, TLC with `-continue` (which goes on past a violation) fails too (conformance/initial-state-order-error-or-violation.md) |
| `tlc-next-disjunct` | Spock's verdict is the pinned one and differs from TLC's; `Next` has a disjunct `TRUE \/ e` before any primed variable is set, which TLC splits into two actions and so evaluates `e`, where Spock short-circuits |
| `lazy-fun-ctor` | Spock's verdict is the pinned one and differs from TLC's; TLC on the module with every unapplied function constructor forced (`rewrites.force`) gives Spock's verdict |
| `infinite-value`, `unexplained` | Spock's verdict is the pinned one and differs from TLC's |

`infinite-value` (`Int`, `Nat` or `STRING` held as a value, in a tuple or a CASE arm, which the
translator turns into an error where TLC holds it) is a translator gap found by reading the
modules; nothing checks it beyond the pin.

For every cause, TLC's verdict must be the one the campaign recorded for the entry (the
envelope's `tlc` stage): otherwise TLC changed, or the replay does not run TLC as the campaign
did. A known difference that goes away fails too: it is a change to record in cases.tsv.

The script exits 1 if any case fails, and prints one line per case.
"""
import argparse
import concurrent.futures as cf
import csv
import gzip
import json
import os
import pathlib
import re
import shutil
import subprocess
import sys
import tempfile

import rewrites  # noqa: E402

HERE = pathlib.Path(__file__).resolve().parent
RAW = HERE / "raw"
CASES = HERE / "cases.tsv"
MODULES = HERE.parents[2] / "src/main/resources/tla2sany/StandardModules"
CFG = "SPECIFICATION Spec\nINVARIANT Inv\n"
TIMEOUT = 300
CAUSES = ("fixed", "refused", "printer-009", "tlc-nowarning", "init-order", "tlc-next-disjunct",
          "lazy-fun-ctor", "infinite-value", "unexplained")
NEXT_DISJUNCT = re.compile(r"^Next ==\n  \(\(step < 5\n {8}/\\ \(TRUE\n {10}\\/ ", re.M)
CASE_ERROR = "Attempted to evaluate a CASE with no conditions true"
VERDICTS = ("pass", "counterexample", "fail", "crash", "refused")
DISTINCT = re.compile(r"(\d+) distinct states? found")


def verdict(status):
    """FuzzTLA's reading of a TLC exit status (ADR 0035: 255 is a module error, a failure)."""
    if status == 0:
        return "pass"
    if status in (10, 11, 12, 13):
        return "counterexample"
    if status in (75, 255):
        return "fail"
    return "crash"


def distinct(out):
    found = DISTINCT.findall(out)
    return int(found[-1]) if found else None


def recorded_tlc(envelope):
    """The verdict the campaign's TLC stage recorded, from the decoded envelope."""
    m = re.search(r"^  tlc:\n    verdict: (\w+)", envelope.read_text(), re.M)
    if not m:
        raise ValueError(f"{envelope}: no tlc stage")
    return m.group(1)


def entry(campaign, h):
    base = RAW / campaign / "03aggregator-fail" / h
    ir = base.with_suffix(".json")
    if not ir.exists():
        ir = base.with_suffix(".json.gz")
    return base.with_suffix(".tla"), ir, base.with_suffix(".envelope")


def run(cmd, cwd, env=None):
    try:
        p = subprocess.run(cmd, cwd=cwd, capture_output=True, text=True, timeout=TIMEOUT, env=env)
        return p.returncode, p.stdout + p.stderr
    except subprocess.TimeoutExpired:
        return None, f"timed out after {TIMEOUT} s"


def tlc(jar, tla, work, *flags):
    d = work / ("tlc" + "".join(flags))
    d.mkdir()
    shutil.copy(tla, d / "FuzzInput.tla")
    for m in ("Apalache.tla", "Variants.tla"):
        shutil.copy(MODULES / m, d / m)
    (d / "FuzzInput.cfg").write_text(CFG)
    status, out = run(["java", "-XX:+UseParallelGC", "-cp", str(jar), "tlc2.TLC", "-workers", "1",
                       "-deadlock", *flags, "-noGenerateSpecTE", "-metadir", str(d / "states"),
                       "-config", "FuzzInput.cfg", "FuzzInput"], d)
    return ("crash" if status is None else verdict(status)), distinct(out), out


def spock(spock_tlc, ir, work):
    d = work / "spock"
    d.mkdir()
    src = d / "FuzzInput.json"
    if ir.suffix == ".gz":
        with gzip.open(ir, "rb") as f:
            src.write_bytes(f.read())
    else:
        shutil.copy(ir, src)
    (d / "FuzzInput.cfg").write_text(CFG)
    status, out = run([sys.executable, str(spock_tlc), str(src), str(d / "FuzzInput.cfg")], d)
    v = "crash" if status is None else verdict(status)
    if v == "crash" and "Spock translation: unsupported" in out:
        v = "refused"
    return v, distinct(out), out


CASE_OPS = ("CASE", "CASE_OTHER")


def has_case(x):
    if isinstance(x, dict):
        return x.get("oper") in CASE_OPS or any(has_case(v) for v in x.values())
    return isinstance(x, list) and any(has_case(v) for v in x)


def nested_case_arm(x):
    """The IR shape of apalache-printer-009 (signatures/all-defects.toml, printer-nested-case-arm):
    a CASE inside an arm that the printer follows with more arms. CASE's arguments are guard and
    value pairs; CASE_OTHER's start with the OTHER value, which is printed last."""
    if isinstance(x, dict):
        a = x.get("args", [])
        arms = {"CASE": range(1, len(a) - 1, 2), "CASE_OTHER": range(2, len(a), 2)}.get(x.get("oper"), ())
        return any(has_case(a[i]) for i in arms) or any(nested_case_arm(v) for v in x.values())
    return isinstance(x, list) and any(nested_case_arm(v) for v in x)


def read_ir(ir):
    with (gzip.open(ir, "rt") if ir.suffix == ".gz" else open(ir)) as f:
        return json.load(f)


def check(case, observed):
    """The reasons `observed` contradicts `case`; empty when it holds."""
    tlc_now, tlc_n, spock_now, spock_n, tlc_then, extra = observed
    why = []
    if tlc_now != tlc_then:
        why.append(f"TLC says {tlc_now}, the campaign recorded {tlc_then}")
    cause = case["cause"]
    if cause == "fixed":
        if spock_now != tlc_now:
            why.append(f"expected agreement, Spock says {spock_now}")
        elif tlc_now == "pass" and tlc_n != spock_n:
            why.append(f"distinct states: TLC {tlc_n}, Spock {spock_n}")
        return why
    if cause == "refused":
        if spock_now != "refused":
            why.append(f"expected the translator to refuse, Spock says {spock_now}")
        return why
    if spock_now != case["spock"]:
        why.append(f"expected Spock to say {case['spock']}, it says {spock_now}")
    if spock_now == tlc_now:
        why.append("the known difference is gone: record it")
    if cause == "printer-009" and extra["misparsed"] != tlc_now:
        if not extra["shape"]:
            why.append("the IR has no CASE nested in a non-last arm")
        if CASE_ERROR not in extra["tlc_out"]:
            why.append(f"Spock on the misparsed IR says {extra['misparsed']}, and TLC reports no CASE "
                       "with no true guard")
    if cause == "lazy-fun-ctor" and extra["forced"] != spock_now:
        why.append(f"TLC with forced function constructors says {extra['forced']}, not Spock's {spock_now}")
    if cause == "tlc-nowarning" and extra["nowarning"] != spock_now:
        why.append(f"TLC -nowarning says {extra['nowarning']}, not Spock's {spock_now}")
    if cause == "init-order" and "continue" in extra and extra["continue"] != "fail":
        why.append(f"TLC -continue says {extra['continue']}: no evaluation error past the violation")
    if cause == "tlc-next-disjunct" and not extra["disjunct"]:
        why.append("Next has no leading TRUE \\/ disjunct")
    return why


def replay(case, jar, spock_tlc):
    tla, ir, envelope = entry(case["campaign"], case["hash"])
    with tempfile.TemporaryDirectory(prefix="spock-replay-") as t:
        work = pathlib.Path(t)
        tlc_now, tlc_n, tlc_out = tlc(jar, tla, work)
        spock_now, spock_n, spock_out = spock(spock_tlc, ir, work)
        extra = {"tlc_out": tlc_out}
        if case["cause"] == "tlc-nowarning":
            extra["nowarning"] = tlc(jar, tla, work, "-nowarning")[0]
        if case["cause"] == "printer-009":
            tree = read_ir(ir)
            extra["shape"] = nested_case_arm(tree)
            extra["misparsed"] = None
            if rewrites.misparse(tree):
                d = work / "misparsed"
                d.mkdir()
                (d / "FuzzInput.json").write_text(json.dumps(tree))
                extra["misparsed"] = spock(spock_tlc, d / "FuzzInput.json", d)[0]
        if case["cause"] == "lazy-fun-ctor":
            d = work / "forced"
            d.mkdir()
            forced, _ = rewrites.force(tla.read_text())
            (d / "FuzzInput.tla").write_text(forced)
            extra["forced"] = tlc(jar, d / "FuzzInput.tla", d)[0]
        if case["cause"] == "init-order" and case["spock"] == "fail":
            extra["continue"] = tlc(jar, tla, work, "-continue")[0]
        if case["cause"] == "tlc-next-disjunct":
            extra["disjunct"] = bool(NEXT_DISJUNCT.search(tla.read_text()))
    observed = (tlc_now, tlc_n, spock_now, spock_n, recorded_tlc(envelope), extra)
    detail = {"tlc": tlc_out[-600:], "spock": spock_out[-600:]}
    return case, observed, detail


def load():
    with open(CASES, newline="") as f:
        cases = list(csv.DictReader((l for l in f if not l.startswith("#")), delimiter="\t"))
    for c in cases:
        if c["cause"] not in CAUSES:
            raise ValueError(f"{c['hash']}: cause {c['cause']!r} is not one of {CAUSES}")
        if c["cause"] not in ("fixed", "refused") and c["spock"] not in VERDICTS:
            raise ValueError(f"{c['hash']}: a differ case pins Spock's verdict, got {c['spock']!r}")
    return cases


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--tlc", required=True,
                    help="TLC classpath: tla2tools.jar, plus mailapi.jar when the JAR is the Maven "
                         "snapshot, which leaves out the javax.mail classes tlc2.TLC.main loads")
    ap.add_argument("--spock-tlc", required=True, help="spock_tlc.py of a spock-build bundle")
    ap.add_argument("--jobs", type=int, default=os.cpu_count())
    ap.add_argument("--only", default="", help="comma-separated hash prefixes")
    ap.add_argument("--observe", help="write the observed verdicts to this TSV")
    a = ap.parse_args()
    a.tlc = os.pathsep.join(str(pathlib.Path(p).resolve()) for p in a.tlc.split(os.pathsep))
    a.spock_tlc = str(pathlib.Path(a.spock_tlc).resolve())
    cases = load()
    if a.only:
        keep = tuple(a.only.split(","))
        cases = [c for c in cases if c["hash"].startswith(keep)]
    version = subprocess.run(["java", "-cp", a.tlc, "tlc2.TLC", "-h"], capture_output=True, text=True)
    print(next((l.strip() for l in version.stdout.splitlines() if "Version" in l), "TLC version unknown"))
    failed = 0
    rows = []
    with cf.ThreadPoolExecutor(a.jobs) as ex:
        for case, observed, detail in ex.map(lambda c: replay(c, a.tlc, a.spock_tlc), cases):
            why = check(case, observed)
            tlc_now, tlc_n, spock_now, spock_n = observed[:4]
            mark = "FAIL" if why else "ok"
            print(f"{mark:4} {case['campaign']:10} {case['hash'][:8]} {case['cause']:13} "
                  f"tlc={tlc_now}({tlc_n}) spock={spock_now}({spock_n})"
                  + ("".join(f"\n       {w}" for w in why)))
            if why:
                failed += 1
                for k, v in detail.items():
                    print(f"       {k}: " + v.strip().replace("\n", "\n         "))
            rows.append([case["hash"], case["campaign"], tlc_now, tlc_n, spock_now, spock_n])
    if a.observe:
        with open(a.observe, "w", newline="") as f:
            w = csv.writer(f, delimiter="\t")
            w.writerow(["hash", "campaign", "tlc", "tlc_distinct", "spock", "spock_distinct"])
            w.writerows(rows)
    print(f"{len(cases) - failed} of {len(cases)} cases hold")
    sys.exit(1 if failed else 0)


if __name__ == "__main__":
    main()
