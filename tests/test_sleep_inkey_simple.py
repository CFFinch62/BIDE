#!/usr/bin/env python3
"""
pytest suite for SLEEP and INKEY$ functions
"""

import io
import os
import sys
import time

# Add the parent directory to the path so we can import from basic_interpreter
sys.path.insert(0, os.path.join(os.path.dirname(__file__), '..'))

from basic_interpreter.core import Lexer, Parser, Interpreter


def run_basic_code(code):
    """Helper function to run BASIC code and capture output"""
    interpreter = Interpreter()
    output_buffer = io.StringIO()

    def mock_input(prompt=""):
        return ""

    def mock_output(text):
        output_buffer.write(str(text))

    interpreter.input_func = mock_input
    interpreter.output_func = mock_output

    lexer = Lexer(code)
    tokens = lexer.generate_tokens()
    parser = Parser(tokens)
    ast = parser.parse()

    start_time = time.time()
    interpreter.interpret(ast)
    end_time = time.time()

    return output_buffer.getvalue(), end_time - start_time


def test_sleep():
    """SLEEP should pause execution for roughly the requested duration"""
    code = '''
PRINT "Before sleep"
SLEEP 1
PRINT "After sleep"
'''
    output, duration = run_basic_code(code)
    assert output == "Before sleep\nAfter sleep\n"
    assert duration >= 0.9  # allow some scheduling tolerance


def test_inkey():
    """INKEY$ should return a (possibly empty) string, never block or error"""
    code = '''
key$ = INKEY$
PRINT "Key: "; key$
PRINT "Length: "; LEN(key$)
'''
    output, _ = run_basic_code(code)
    assert "Key:" in output
    assert "Length:" in output


def test_inkey_without_parentheses():
    """INKEY$ can be used bare (no parens) as a system function"""
    code = '''
PRINT "INKEY result: "; INKEY$
'''
    output, _ = run_basic_code(code)
    assert "INKEY result:" in output


def test_dim_variable():
    """DIM variable AS type followed by assignment should work"""
    code = '''
DIM x AS INTEGER
x = 42
PRINT x
'''
    output, _ = run_basic_code(code)
    assert output == "42\n"
