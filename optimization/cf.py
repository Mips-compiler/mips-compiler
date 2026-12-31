# optimization/cf.py  (Constant Folding)
from ast_nodes import *

stats = {"folded": 0}


def wrap32(v):
    v &= 0xFFFFFFFF
    return v - (1 << 32) if v & 0x80000000 else v


def calc(op, a, b):
    if op == "+": return wrap32(a + b)
    if op == "-": return wrap32(a - b)
    if op == "*": return wrap32(a * b)
    if op == "<": return int(a < b)
    if op == ">": return int(a > b)
    if op == "<=": return int(a <= b)
    if op == ">=": return int(a >= b)
    if op == "==": return int(a == b)
    if op == "!=": return int(a != b)
    raise ValueError(op)


def fold(node):
    if isinstance(node, list):
        return [fold(n) for n in node]
    if not isinstance(node, Node):
        return node
    for k, v in list(vars(node).items()):
        setattr(node, k, fold(v))
    if (isinstance(node, BinOp) and isinstance(node.left, Const)
            and isinstance(node.right, Const)):
        stats["folded"] += 1
        return Const(calc(node.op, node.left.value, node.right.value))
    if isinstance(node, Ternary) and isinstance(node.cond, Const):
        stats["folded"] += 1
        return node.then if node.cond.value != 0 else node.other
    return node


def run(ast):
    stats["folded"] = 0
    return fold(ast)