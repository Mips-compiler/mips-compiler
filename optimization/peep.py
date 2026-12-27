# optimization/peep.py  (Peephole Optimization)
stats = {"self_move": 0, "noop_arith": 0, "jump_to_next": 0,
         "redundant_load": 0, "store_load_to_move": 0}


def is_label(s):
    return s.endswith(":") and not s.startswith(".")


def split(s):
    op, _, rest = s.partition(" ")
    args = [a.strip() for a in rest.split(",")] if rest.strip() else []
    return op, args


def jumps_to_next(lines, i, target):
    k = i + 1
    while k < len(lines) and is_label(lines[k].strip()):
        if lines[k].strip() == target + ":":
            return True
        k += 1
    return False


def one_pass(lines):
    out, changed, in_text, i = [], False, False, 0
    while i < len(lines):
        line = lines[i]
        s = line.strip()
        if s == ".text":
            in_text = True
        if (not in_text or not s or s.startswith(".")
                or s.startswith("#") or is_label(s)):
            out.append(line)
            i += 1
            continue

        op, args = split(s)

        # 1) move $r, $r
        if op == "move" and len(args) == 2 and args[0] == args[1]:
            stats["self_move"] += 1
            changed = True
            i += 1
            continue

         # 2) no-op arithmetic: addi $r,$r,0 / add $r,$r,$zero
        if (op in ("addi", "ori", "sll", "srl") and len(args) == 3
                and args[0] == args[1] and args[2] == "0") or \
           (op in ("add", "sub", "or") and len(args) == 3
                and args[0] == args[1] and args[2] == "$zero"):
            stats["noop_arith"] += 1
            changed = True
            i += 1
            continue

        # 3) jump to the very next line
        if op == "j" and args and jumps_to_next(lines, i, args[0]):
            stats["jump_to_next"] += 1
            changed = True
            i += 1
            continue

         # 4) sw followed by lw from the same address
        if op == "sw" and len(args) == 2 and i + 1 < len(lines):
            op2, args2 = split(lines[i + 1].strip())
            if op2 == "lw" and len(args2) == 2 and args2[1] == args[1]:
                out.append(line)
                if args2[0] == args[0]:
                    stats["redundant_load"] += 1
                else:
                    out.append(f"    move {args2[0]}, {args[0]}")
                    stats["store_load_to_move"] += 1
                changed = True
                i += 2
                continue

        out.append(line)
        i += 1
    return out, changed


def run(asm):
    for k in stats:
        stats[k] = 0
    lines = asm.split("\n")
    while True:
        lines, changed = one_pass(lines)
        if not changed:
            break
    return "\n".join(lines)
