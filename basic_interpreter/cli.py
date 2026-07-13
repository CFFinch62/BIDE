#!/usr/bin/env python3
"""Small command-line runner for BASIC programs."""

import argparse
import sys
from pathlib import Path

from .core import Lexer, Parser, Interpreter


def run_program(source: str, *, input_func=None, output_func=None):
    """Parse and execute BASIC source code."""
    lexer = Lexer(source)
    tokens = lexer.generate_tokens()
    parser = Parser(tokens)
    ast = parser.parse()

    interpreter = Interpreter()
    if input_func is not None:
        interpreter.input_func = input_func
    if output_func is not None:
        interpreter.output_func = output_func

    interpreter.interpret(ast)
    return interpreter


def main(argv=None):
    """CLI entry point."""
    parser = argparse.ArgumentParser(description='Run BASIC source files')
    parser.add_argument('program', nargs='?', help='Path to a BASIC source file')
    args = parser.parse_args(argv)

    if args.program:
        source_path = Path(args.program)
        if not source_path.exists():
            print(f'File not found: {args.program}', file=sys.stderr)
            return 1
        source = source_path.read_text(encoding='utf-8')
    else:
        source = sys.stdin.read()

    def output_func(text):
        sys.stdout.write(str(text))

    def input_func(prompt=''):
        if prompt:
            sys.stdout.write(str(prompt))
        return sys.stdin.readline().rstrip('\n')

    run_program(source, output_func=output_func, input_func=input_func)
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
