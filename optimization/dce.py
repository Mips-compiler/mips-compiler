# optimization/dce.py  (Dead Code Elimination - limited)
from ast_nodes import *

stats = {"unused_removed": 0, "overwritten_removed": 0}


def has_call(n):
    if isinstance(n, Call):
        return True
    if isinstance(n, list):
        return any(has_call(x) for x in n)
    if isinstance(n, Node):
        return any(has_call(v) for v in vars(n).values())
    return False


def reads(n, out):
    """???? ????? ????????? ???? ?????? (?? ???? ?????? ??)."""
    if isinstance(n, list):
        for x in n:
            reads(x, out)
    elif isinstance(n, Var):
        out.add(n.name)
    elif isinstance(n, Assign):
        if isinstance(n.target, ArrayAccess):
            reads(n.target.index, out)
        reads(n.value, out)
    elif isinstance(n, Node):
        for v in vars(n).values():
            reads(v, out)


def declared(n, out):
    if isinstance(n, list):
        for x in n:
            declared(x, out)
    elif isinstance(n, VarDecl):
        out.add(n.name)
    elif isinstance(n, Node):
        for v in vars(n).values():
            declared(v, out)


def map_bodies(s, fn):
    if isinstance(s, If):
        s.then_body = fn(s.then_body)
        s.else_body = fn(s.else_body)
    elif isinstance(s, (While, For, FuncDef)):
        s.body = fn(s.body)


# ---------- ?????? 2: ????? ????? ???? ???? ????? ----------
def is_overwritten(name, rest):
    for s2 in rest:
        if not isinstance(s2, (Assign, VarDecl, Print)):
            return False
        if has_call(s2):
            return False
        r = set()
        reads(s2, r)
        if name in r:
            return False
        if (isinstance(s2, Assign) and isinstance(s2.target, Var)
                and s2.target.name == name):
            return True
    return False


def remove_overwritten(stmts):
    for s in stmts:
        map_bodies(s, remove_overwritten)
    result = []
    for i, s in enumerate(stmts):
        if (isinstance(s, Assign) and isinstance(s.target, Var)
                and not has_call(s.value)
                and is_overwritten(s.target.name, stmts[i + 1:])):
            stats["overwritten_removed"] += 1
            continue
        result.append(s)
    return result


# ---------- ?????? 1: ????? ?? ?????? ????? ----------
def remove_unused(stmts, dead):
    result = []
    for s in stmts:
        if (isinstance(s, Assign) and isinstance(s.target, Var)
                and s.target.name in dead and not has_call(s.value)):
            stats["unused_removed"] += 1
            continue
        if (isinstance(s, VarDecl) and s.name in dead
                and s.init is not None and not has_call(s.init)):
            s.init = None
            stats["unused_removed"] += 1
        map_bodies(s, lambda b: remove_unused(b, dead))
        result.append(s)
    return result


def run(ast):
    for k in stats:
        stats[k] = 0
    ast.stmts = remove_overwritten(ast.stmts)
    while True:
        used, names = set(), set()
        reads(ast, used)
        declared(ast, names)
        dead = names - used
        before = stats["unused_removed"]
        ast.stmts = remove_unused(ast.stmts, dead)
        if stats["unused_removed"] == before:
            break
    return ast