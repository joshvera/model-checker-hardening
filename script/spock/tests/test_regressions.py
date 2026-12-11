"""Tests of regressions/replay.py's verdict rules, without TLC or Spock.

The replay itself runs in .github/workflows/spock.yml against real TLC and Spock; these cases pin
what makes a replayed case fail, so a rule that silently stopped failing would show here."""
import csv
import pathlib
import sys
import unittest

HERE = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "regressions"))
import replay  # noqa: E402
import rewrites  # noqa: E402


def case(cause, spock="-"):
    return {"hash": "0" * 64, "campaign": "spock-500k", "cause": cause, "spock": spock}


def observed(tlc, spock, tlc_then=None, tlc_n=None, spock_n=None, **extra):
    return (tlc, tlc_n, spock, spock_n, tlc_then or tlc, {"tlc_out": "", **extra})


def name(n):
    return {"kind": "NameEx", "name": n}


def oper(o, *args):
    return {"kind": "OperEx", "oper": o, "args": list(args)}


class Check(unittest.TestCase):
    def test_fixed_needs_agreement_and_equal_counts(self):
        self.assertEqual(replay.check(case("fixed"), observed("pass", "pass", tlc_n=3, spock_n=3)), [])
        self.assertTrue(replay.check(case("fixed"), observed("pass", "fail")))
        self.assertTrue(replay.check(case("fixed"), observed("pass", "pass", tlc_n=3, spock_n=4)))

    def test_tlc_must_answer_as_in_the_campaign(self):
        self.assertTrue(replay.check(case("fixed"), observed("pass", "pass", tlc_then="fail")))

    def test_refused(self):
        self.assertEqual(replay.check(case("refused"), observed("pass", "refused")), [])
        self.assertTrue(replay.check(case("refused"), observed("pass", "pass")))

    def test_a_known_difference_is_pinned_and_must_stay_a_difference(self):
        self.assertEqual(replay.check(case("init-order", "fail"), observed("counterexample", "fail")), [])
        self.assertTrue(replay.check(case("init-order", "fail"), observed("counterexample", "pass")))
        self.assertTrue(replay.check(case("unexplained", "fail"), observed("fail", "fail")))

    def test_printer_009_needs_the_misparse_or_the_shape_and_the_case_error(self):
        out = replay.CASE_ERROR + "."
        c = case("printer-009", "counterexample")
        self.assertEqual(replay.check(c, observed("fail", "counterexample", misparsed="fail")), [])
        self.assertEqual(replay.check(c, observed("fail", "counterexample", misparsed=None, shape=True,
                                                  tlc_out=out)), [])
        self.assertTrue(replay.check(c, observed("fail", "counterexample", misparsed=None, shape=False,
                                                 tlc_out=out)))
        self.assertTrue(replay.check(c, observed("fail", "counterexample", misparsed="counterexample",
                                                 shape=True, tlc_out="")))

    def test_lazy_fun_ctor_needs_forced_tlc_to_agree_with_spock(self):
        c = case("lazy-fun-ctor", "fail")
        self.assertEqual(replay.check(c, observed("pass", "fail", forced="fail")), [])
        self.assertTrue(replay.check(c, observed("pass", "fail", forced="pass")))

    def test_tlc_nowarning_must_give_spocks_verdict(self):
        c = case("tlc-nowarning", "fail")
        self.assertEqual(replay.check(c, observed("pass", "fail", nowarning="fail")), [])
        self.assertTrue(replay.check(c, observed("pass", "fail", nowarning="pass")))


    def test_init_order_needs_tlc_to_fail_past_the_violation(self):
        c = case("init-order", "fail")
        self.assertEqual(replay.check(c, observed("counterexample", "fail", **{"continue": "fail"})), [])
        self.assertTrue(replay.check(c, observed("counterexample", "fail", **{"continue": "pass"})))

    def test_next_disjunct_needs_the_shape(self):
        c = case("tlc-next-disjunct", "counterexample")
        self.assertEqual(replay.check(c, observed("fail", "counterexample", disjunct=True)), [])
        self.assertTrue(replay.check(c, observed("fail", "counterexample", disjunct=False)))


class Shape(unittest.TestCase):
    def test_nested_case_in_a_non_last_arm(self):
        inner = oper("CASE", name("g"), name("v"))
        self.assertTrue(replay.nested_case_arm(oper("CASE", name("a"), inner, name("b"), name("c"))))
        self.assertTrue(replay.nested_case_arm(oper("CASE_OTHER", name("o"), name("a"), inner)))
        # The last arm of a CASE without OTHER has nothing after it to absorb.
        self.assertFalse(replay.nested_case_arm(oper("CASE", name("a"), name("b"), name("c"), inner)))
        # A CASE in a guard or the OTHER value is printed where no arm follows it.
        self.assertFalse(replay.nested_case_arm(oper("CASE_OTHER", inner, name("a"), name("b"))))


class Rewrites(unittest.TestCase):
    def test_misparse_moves_the_outer_arms_into_the_tail_case(self):
        inner = oper("CASE", name("h"), name("w"))
        outer = oper("CASE_OTHER", name("o"), name("g"), inner, name("g2"), name("v2"))
        self.assertEqual(rewrites.misparse(outer), 1)
        self.assertEqual(outer, oper("CASE", name("g"), oper("CASE_OTHER", name("o"), name("h"), name("w"),
                                                              name("g2"), name("v2"))))

    def test_misparse_leaves_a_case_that_ends_its_own_text(self):
        # A nested CASE with OTHER closes before the outer arms; nothing moves.
        inner = oper("CASE_OTHER", name("x"), name("h"), name("w"))
        outer = oper("CASE", name("g"), inner, name("g2"), name("v2"))
        self.assertEqual(rewrites.misparse(outer), 0)

    def test_force_wraps_unapplied_constructors_only(self):
        tla = "---- MODULE M ----\nVARIABLE x\nA == [k \\in S |-> e]\nB == [k \\in S |-> e][1]\nC == [f |-> 1]\n"
        forced, n = rewrites.force(tla)
        self.assertEqual(n, 1)
        self.assertIn("A == Force([k \\in S |-> e])", forced)
        self.assertIn("B == [k \\in S |-> e][1]", forced)
        self.assertIn("Force(f) ==", forced)


class Cases(unittest.TestCase):
    def test_every_case_has_its_entry_and_a_known_cause(self):
        cases = replay.load()
        self.assertEqual(len({c["hash"] for c in cases}), len(cases))
        for c in cases:
            tla, ir, envelope = replay.entry(c["campaign"], c["hash"])
            for f in (tla, ir, envelope):
                self.assertTrue(f.exists(), f)

    def test_every_disagreement_of_the_corpora_is_a_case(self):
        listed = {c["hash"] for c in replay.load()}
        found = {p.name.split(".")[0] for p in replay.RAW.glob("spock-*/03aggregator-fail/*.envelope")}
        self.assertEqual(listed, found)


if __name__ == "__main__":
    unittest.main()
