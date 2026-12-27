# compiler.py
import argparse
import sys

from lexer import tokenize, LexerError
from parser import Parser, ParseError
from codegen import CodeGen, CodegenError
from optimization import cf, alg, dce, peep

AST_PASSES = {"cf": cf, "alg": alg, "dce": dce}
MIPS_PASSES = {"peep": peep}


def parse_flags(opts):
    if not opts or opts == "none":
        return []
    flags = [f.strip() for f in opts.split(",")]
    for f in flags:
        if f not in AST_PASSES and f not in MIPS_PASSES:
            raise ValueError(f"unknown optimization '{f}'")
    return flags


def compile_source(source, opts="none"):
    flags = parse_flags(opts)
    ast = Parser(tokenize(source)).parse_program()

    for name, mod in AST_PASSES.items():
        if name in flags:
            ast = mod.run(ast)

    asm = CodeGen().generate(ast)

    for name, mod in MIPS_PASSES.items():
        if name in flags:
            asm = mod.run(asm)
    return asm


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("input")
    ap.add_argument("-o", "--output", required=True)
    ap.add_argument("--opt", default="none")
    args = ap.parse_args()

    with open(args.input) as f:
        source = f.read()
    try:
        asm = compile_source(source, args.opt)
    except (LexerError, ParseError, CodegenError, ValueError) as e:
        print("Error:", e)
        sys.exit(1)

    with open(args.output, "w") as f:
        f.write(asm)
    print("Wrote", args.output)


if __name__ == "__main__":
    main()
