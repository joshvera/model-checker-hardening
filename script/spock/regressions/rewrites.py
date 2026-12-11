"""Two rewrites the replay uses to check a cause, not just name it.

misparse(ir): the IR as SANY reads apalache-printer-009's output. A CASE that ends a non-last
arm of an enclosing CASE, with no parentheses around it, takes the enclosing CASE's later arms
and its OTHER. If Spock, checking the rewritten IR, gives TLC's verdict, then the printer is
what made TLC check a different module.

force(tla): the printed module with every function constructor [x \\in S |-> e] that is not
applied on the spot wrapped in Force(...), which applies it at every point of its domain. TLC
keeps such constructors lazy and never evaluates e; Spock builds maps whole. If TLC, checking
the forced module, gives Spock's verdict, laziness is the difference.
"""
import re

CASES = ("CASE", "CASE_OTHER")
# Operators whose printed form ends with their last argument, with no closing delimiter.
TAIL_LAST = ("IF_THEN_ELSE",)


def _arms(c):
    a = c["args"]
    if c["oper"] == "CASE_OTHER":
        return a[0], [(a[i], a[i + 1]) for i in range(1, len(a), 2)]
    return None, [(a[i], a[i + 1]) for i in range(0, len(a), 2)]


def _build(c, other, pairs):
    c["oper"] = "CASE_OTHER" if other is not None else "CASE"
    c["args"] = ([other] if other is not None else []) + [x for p in pairs for x in p]


def _tail_case(e):
    """The CASE that the printed text of e ends with, if any."""
    while isinstance(e, dict):
        if e.get("oper") in CASES:
            other, pairs = _arms(e)
            return _tail_case(other if other is not None else pairs[-1][1]) or e
        if e.get("kind") == "LetInEx":
            e = e["body"]
        elif e.get("oper") in TAIL_LAST:
            e = e["args"][-1]
        else:
            return None
    return None


def misparse(ir):
    """Rewrites `ir` in place; returns the number of CASEs that took arms."""
    count = 0

    def walk(e):
        nonlocal count
        if isinstance(e, list):
            for v in e:
                walk(v)
            return
        if not isinstance(e, dict):
            return
        for v in list(e.values()):
            walk(v)
        if e.get("oper") not in CASES:
            return
        other, pairs = _arms(e)
        for i, (_, v) in enumerate(pairs):
            rest = pairs[i + 1:]
            if not rest and other is None:
                return
            inner = _tail_case(v)
            if inner is None or _arms(inner)[0] is not None:
                continue
            _build(inner, other, _arms(inner)[1] + rest)
            _build(e, None, pairs[: i + 1])
            count += 1
            return

    walk(ir)
    return count


_CTOR = re.compile(r"\s*[A-Za-z_][A-Za-z0-9_]*\s+\\in\s")
_CLOSING = {"[": "]", "(": ")", "{": "}"}
FORCE = "\nForce(f) == IF \\A forceKey \\in DOMAIN f : f[forceKey] = f[forceKey] THEN f ELSE f\n"


def _match(s, i):
    stack, j = [], i
    while j < len(s):
        c = s[j]
        if c == '"':
            j = s.index('"', j + 1)
        elif c in _CLOSING:
            stack.append(_CLOSING[c])
        elif c in ")]}":
            stack.pop()
            if not stack:
                return j
        j += 1
    raise ValueError("unbalanced brackets")


def _maps_at_top(body):
    depth = 0
    for k, c in enumerate(body):
        if c in "([{":
            depth += 1
        elif c in ")]}":
            depth -= 1
        elif depth == 0 and body.startswith("|->", k):
            return "EXCEPT" not in body[:k]
    return False


def force(tla):
    """The module text with unapplied function constructors forced, and how many there were."""
    count = 0

    def rewrite(s):
        nonlocal count
        out, i = [], 0
        while i < len(s):
            if s[i] != "[":
                out.append(s[i])
                i += 1
                continue
            j = _match(s, i)
            inner = rewrite(s[i + 1:j])
            text = "[" + inner + "]"
            if _CTOR.match(inner) and _maps_at_top(inner) and not s[j + 1:].lstrip().startswith("["):
                text = "Force(" + text + ")"
                count += 1
            out.append(text)
            i = j + 1
        return "".join(out)

    head, sep, body = tla.partition("\nVARIABLE")
    return head + FORCE + rewrite(sep + body), count
