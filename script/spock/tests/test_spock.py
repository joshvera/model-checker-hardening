"""Tests of the TLA+-to-Spock translator and its wrapper.

Each case is a one-variable module (`step = 0`, `UNCHANGED step`) whose invariant is the case's
expression, as FuzzTLA's typed JSON IR. Every case checks whether the translator refuses it;
the others also run `spock_tlc.py` end to end when a spock binary is at hand (SPOCK, or
`spock` beside spock_tlc.py or on PATH) and compare its exit status with the one TLC gave on
the same module (2026.12.06, rev ee917f6). Run with `python3 -m unittest discover script/spock`.
"""
import json
import os
import pathlib
import shutil
import subprocess
import sys
import tempfile
import unittest

HERE = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
import tla2spock  # noqa: E402

CFG = "INIT Init\nNEXT Next\nINVARIANT Inv\n"
PASS, VIOLATION, ERROR, REFUSED = 0, 12, 75, "refused"


def val(t, kind, v=None):
    d = {"kind": kind}
    if v is not None:
        d["value"] = v
    return {"type": t, "kind": "ValEx", "value": d}


def op(t, oper, *args):
    return {"type": t, "kind": "OperEx", "oper": oper, "args": list(args)}


def name(t, n):
    return {"type": t, "kind": "NameEx", "name": n}


def I(n):
    return val("Int", "TlaInt", n)


def B(b):
    return val("Bool", "TlaBool", b)


def ints(*ns):
    return op("Set(Int)", "SET_ENUM", *map(I, ns))


def card(s):
    return op("Int", "FiniteSets!Cardinality", s)


def eq(a, b):
    return op("Bool", "EQ", a, b)


def upto(n):
    return op("Set(Int)", "INT_RANGE", I(1), I(n))


STEP = name("Int", "step")
INT, NAT = val("Set(Int)", "TlaIntSet"), val("Set(Int)", "TlaNatSet")
SS = "Set(Set(Int))"
FORALL_INT = op("Bool", "FORALL3", name("Int", "q"), INT, B(True))
EMPTY_B = op("Set(Bool)", "SET_ENUM")
S1 = op("Set(Str)", "SET_ENUM", val("Str", "TlaStr", "1"))


def lazy_pair(i):
    """<<[p \\in {1} |-> 7], [q \\in {1} |-> Head(Tail(<<>>))]>>[i][1]"""
    seq = "Seq(Int)"
    bad = op("Int", "Sequences!Head", op(seq, "Sequences!Tail", op(seq, "TUPLE")))
    funs = op("Seq((Int -> Int))", "TUPLE",
              op("(Int -> Int)", "FUN_CTOR", I(7), name("Int", "p"), ints(1)),
              op("(Int -> Int)", "FUN_CTOR", bad, name("Int", "q"), ints(1)))
    return eq(op("Int", "FUN_APP", op("(Int -> Int)", "FUN_APP", funs, I(i)), I(1)), I(7))


def domain_of(body):
    """DOMAIN [x \\in {"1"} |-> body] = {"1"}"""
    return eq(op("Set(Str)", "DOMAIN", op("(Str -> Int)", "FUN_CTOR", body, name("Str", "x"), S1)), S1)


HEAD_FAILS = eq(op("Int", "Sequences!Head", op("Seq(Int)", "Sequences!Tail", op("Seq(Int)", "TUPLE", I(1)))), I(1))
ASSIGN_STEP = eq(op("Int", "PRIME", STEP), op("Int", "PLUS", STEP, I(1)))


def step_next(*conjuncts):
    """Next == step < 3 /\\ conjuncts..., with Inv == TRUE."""
    return {"inv": B(True), "next": op("Bool", "AND", op("Bool", "LT", STEP, I(3)), *conjuncts)}


CASES = {
    # 32-bit integers and ^ in closed form
    "pow_minus_one": (eq(op("Int", "POW", I(-1), I(1692523605)), I(-1)), PASS),
    "pow_one": (eq(op("Int", "POW", I(1), I(5043575)), I(1)), PASS),
    "pow_overflow": (op("Bool", "GT", op("Int", "POW", I(2), I(40)), I(0)), ERROR),
    # laziness: a function in a tuple is evaluated only where applied; DOMAIN builds it
    "tuple_lazy": (lazy_pair(1), PASS),
    "tuple_picks_bad": (lazy_pair(2), ERROR),
    "domain_builds": (domain_of(op("Int", "CHOOSE3", name("Int", "b"), ints(1), B(False))), ERROR),
    "domain_ok": (domain_of(I(5)), PASS),
    # TLC may never force a constructor's body; Spock builds maps eagerly (see DIFFERENCES)
    "domain_in_tuple": (eq(op("Set(Str)", "FUN_APP",
                              op("Seq(Set(Str))", "TUPLE",
                                 domain_of(op("Int", "Sequences!Head", op("Seq(Int)", "TUPLE")))["args"][0]),
                              I(1)), S1), PASS),
    # Int, Nat and STRING where TLC tests membership without enumerating
    # (a constant-level invariant that is FALSE is an error in TLC, so these mention step)
    "finite_nat": (op("Bool", "OR", op("Bool", "FiniteSets!IsFiniteSet", NAT), op("Bool", "GT", STEP, I(0))),
                   VIOLATION),
    "cap_int_left": (eq(card(op("Set(Int)", "SET_INTERSECT", INT, ints(1, 2, 3))), I(3)), PASS),
    "minus_nat": (eq(card(op("Set(Int)", "SET_MINUS", ints(-1, 1), NAT)), I(1)), PASS),
    "subseteq_int_empty": (op("Bool", "SET_SUBSET_EQ", op("Set(Int)", "SET_ENUM"), INT), PASS),
    "subseteq_nat_neg": (op("Bool", "SET_SUBSET_EQ", op("Set(Int)", "SET_ENUM", op("Int", "MINUS", STEP, I(1))), NAT),
                         VIOLATION),
    "subseteq_nat": (op("Bool", "SET_SUBSET_EQ", op("Set(Int)", "SET_ENUM", I(1), STEP), NAT), PASS),
    # an empty left side does not hide an error on the right
    "cap_empty_evaluates_right": (eq(op("Set(Bool)", "SET_INTERSECT", EMPTY_B,
                                         op("Set(Bool)", "SET_ENUM", FORALL_INT)), EMPTY_B), ERROR),
    "minus_empty_evaluates_right": (eq(op("Set(Bool)", "SET_MINUS", EMPTY_B,
                                           op("Set(Bool)", "SET_ENUM", FORALL_INT)), EMPTY_B), ERROR),
    "map_domains_first": (eq(card(op("Set(Int)", "SET_MAP", I(1), name("Int", "x"), op("Set(Int)", "SET_ENUM"),
                                     name("Int", "y"), op("Set(Int)", "SET_ENUM",
                                                          op("Int", "CHOOSE3", name("Int", "z"),
                                                             op("Set(Int)", "SET_ENUM"), B(True))))), I(0)), ERROR),
    # TLC's 1,000,000-element limit
    "subset_19": (eq(card(op(SS, "SET_POWERSET", upto(3))), I(8)), PASS),
    "subset_20": (eq(card(op(SS, "SET_POWERSET", upto(20))), I(0)), ERROR),
    "subset_member": (op("Bool", "SET_IN", ints(1), op(SS, "SET_POWERSET", upto(25))), PASS),
    "union_subset_16": (eq(op("Set(Int)", "SET_UNARY_UNION", op(SS, "SET_POWERSET", upto(16))), upto(16)), PASS),
    "union_subset_17": (eq(op("Set(Int)", "SET_UNARY_UNION", op(SS, "SET_POWERSET", upto(17))), upto(17)), ERROR),
    "union": (eq(op("Set(Int)", "SET_UNARY_UNION", op(SS, "SET_ENUM", ints(1), upto(3), ints())), upto(3)), PASS),
    # Int as a value TLC holds: refused
    # comparing a value with Int is an error in TLC ("Attempted to compare overridden value Int")
    "member_of_enum_with_int": (op("Bool", "SET_IN", ints(1, 2, 3), op(SS, "SET_ENUM", INT, ints(1, 2, 3))), ERROR),
    "not_member_of_enum_with_int": (op("Bool", "SET_NOT_IN", op("Set(Int)", "SET_ENUM"), op(SS, "SET_ENUM", INT, ints(1))),
                                    ERROR),
    "cap_enum_with_int": (eq(op(SS, "SET_INTERSECT", op(SS, "SET_ENUM", ints(1)), op(SS, "SET_ENUM", INT, ints(1))),
                             op(SS, "SET_ENUM", ints(1))), ERROR),
    "cap_empty_enum_with_int": (eq(op(SS, "SET_INTERSECT", op(SS, "SET_ENUM"), op(SS, "SET_ENUM", INT, ints(1))),
                                   op(SS, "SET_ENUM")), PASS),
    "cap_int_alone_empty": (eq(op(SS, "SET_INTERSECT", op(SS, "SET_ENUM"), op(SS, "SET_ENUM", INT)),
                               op(SS, "SET_ENUM")), PASS),
    "int_element": (eq(card(op("Set(Int)", "SET_MAP", I(1), name("Set(Int)", "m"), op(SS, "SET_ENUM", INT))), I(1)),
                    REFUSED),
    "int_in": (op("Bool", "NOT", op("Bool", "SET_IN", INT, op(SS, "SET_ENUM"))), REFUSED),
    "int_subseteq": (op("Bool", "SET_SUBSET_EQ", INT, INT), REFUSED),
    "int_union": (op("Bool", "SET_IN", I(1), op("Set(Int)", "SET_UNION2", INT, ints(1))), REFUSED),
    "int_in_tuple": (op("Bool", "SET_IN", I(1), op("Set(Int)", "FUN_APP", op("Seq(Set(Int))", "TUPLE", INT, ints(1)), I(2))),
                     REFUSED),
    "partial_fun_in_record": (eq(op("Str", "FUN_APP",
                                    op("{ f0: Str, f1: (Int -> Int) }", "RECORD",
                                       val("Str", "TlaStr", "f0"), val("Str", "TlaStr", "v"),
                                       val("Str", "TlaStr", "f1"),
                                       op("(Int -> Int)", "FUN_CTOR",
                                          op("Int", "Sequences!Head", op("Seq(Int)", "TUPLE")),
                                          name("Int", "q"), ints(1))),
                                    val("Str", "TlaStr", "f0")), val("Str", "TlaStr", "v")), PASS),
    "total_fun_in_record": (eq(op("Str", "FUN_APP",
                                  op("{ f0: Str, f1: (Int -> Int) }", "RECORD",
                                     val("Str", "TlaStr", "f0"), val("Str", "TlaStr", "v"),
                                     val("Str", "TlaStr", "f1"),
                                     op("(Int -> Int)", "FUN_CTOR", name("Int", "q"), name("Int", "q"), ints(1))),
                                  val("Str", "TlaStr", "f0")), val("Str", "TlaStr", "v")), PASS),
    "fun_over_int": (op("Bool", "SET_IN", op("(Int -> Int)", "FUN_CTOR", I(1), name("Int", "a"), INT),
                        op("Set((Int -> Int))", "SET_ENUM")), REFUSED),
    # TLC enumerates an action's disjuncts until every variable is assigned (TLC exits 255,
    # FuzzTLA's spec_eval since ADR 0035), then evaluates the rest as Booleans
    "or_before_prime": (step_next(op("Bool", "OR", B(True), HEAD_FAILS), ASSIGN_STEP), ERROR),
    "or_after_prime": (step_next(ASSIGN_STEP, op("Bool", "OR", B(True), HEAD_FAILS)), PASS),
    "or_after_prime_primed": (step_next(ASSIGN_STEP, op("Bool", "OR", B(True), eq(op("Int", "PRIME",
                                                                                     op("Int", "PLUS", STEP, HEAD_FAILS["args"][0])), I(1)))), PASS),
    "or_of_assignments": (step_next(op("Bool", "OR", ASSIGN_STEP, eq(op("Int", "PRIME", STEP), I(7)))), PASS),
}


# Cases where Spock differs from TLC by design, with Spock's exit status: TLC never forces a
# function constructor's body there (conformance/lazy-function-constructor.md).
DIFFERENCES = {"domain_in_tuple": ERROR, "partial_fun_in_record": ERROR}


def module(inv):
    """The module of a case: `inv` is the invariant, or {"inv": ..., "next": ...}."""
    nxt = op("Bool", "UNCHANGED", STEP)
    if isinstance(inv, dict) and "next" in inv:
        inv, nxt = inv["inv"], inv["next"]
    decl = lambda n, body: {"type": "(() => Bool)", "kind": "TlaOperDecl", "name": n,
                            "formalParams": [], "isRecursive": False, "body": body}
    return {"name": "ApalacheIR", "version": "1.0", "modules": [{
        "kind": "TlaModule", "name": "FuzzInput", "declarations": [
            {"type": "Int", "kind": "TlaVarDecl", "name": "step"},
            decl("Init", eq(STEP, I(0))),
            decl("Next", nxt),
            decl("Inv", inv),
        ]}]}


def spock_binary():
    for candidate in (os.environ.get("SPOCK"), str(HERE.parent / "spock"), shutil.which("spock")):
        if candidate and os.access(candidate, os.X_OK):
            return candidate
    return None


class Translation(unittest.TestCase):
    def test_refusals(self):
        for case, (inv, expected) in CASES.items():
            with self.subTest(case):
                try:
                    tla2spock.translate(module(inv), CFG)
                    refused = False
                except tla2spock.Unsupported:
                    refused = True
                self.assertEqual(refused, expected == REFUSED)


@unittest.skipUnless(spock_binary(), "no spock binary")
class EndToEnd(unittest.TestCase):
    def test_exit_status_is_tlcs(self):
        env = dict(os.environ, SPOCK=spock_binary())
        with tempfile.TemporaryDirectory() as tmp:
            cfg = pathlib.Path(tmp, "FuzzInput.cfg")
            cfg.write_text(CFG)
            for case, (inv, expected) in CASES.items():
                with self.subTest(case):
                    ir = pathlib.Path(tmp, f"{case}.json")
                    ir.write_text(json.dumps(module(inv)))
                    run = subprocess.run([sys.executable, str(HERE.parent / "spock_tlc.py"), str(ir), str(cfg)],
                                         env=env, capture_output=True, text=True, timeout=120)
                    want = 1 if expected == REFUSED else DIFFERENCES.get(case, expected)
                    self.assertEqual(run.returncode, want, run.stdout + run.stderr)


if __name__ == "__main__":
    unittest.main()
