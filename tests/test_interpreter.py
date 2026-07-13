#!/usr/bin/env python3
"""
Comprehensive pytest suite for the BASIC Interpreter.
"""

import io
import os
import sys

import pytest

# Add the parent directory to the path so we can import from basic_interpreter
sys.path.insert(0, os.path.join(os.path.dirname(__file__), '..'))

from basic_interpreter.core import Lexer, Parser, Interpreter, Variable


def run_basic_code(code, input_values=None):
    """Helper function to run BASIC code and capture output"""
    interpreter = Interpreter()
    output_buffer = io.StringIO()
    input_iter = iter(input_values or [])

    def mock_input(prompt=""):
        try:
            return next(input_iter)
        except StopIteration:
            return ""

    def mock_output(text):
        output_buffer.write(str(text))

    interpreter.input_func = mock_input
    interpreter.output_func = mock_output

    try:
        lexer = Lexer(code)
        tokens = lexer.generate_tokens()
        parser = Parser(tokens)
        ast = parser.parse()
        interpreter.interpret(ast)
        return output_buffer.getvalue(), interpreter, None
    except Exception as e:
        return output_buffer.getvalue(), interpreter, str(e)


@pytest.mark.parametrize("code,expected", [
    ("PRINT 5 + 3", "8\n"),      # Whole numbers display without decimal
    ("PRINT 10 - 4", "6\n"),
    ("PRINT 6 * 7", "42\n"),
    ("PRINT 15 / 3", "5\n"),     # 5.0 displays as 5
    ("PRINT 17 \\ 5", "3\n"),    # Integer division returns integer
    ("PRINT 17 MOD 5", "2\n"),   # MOD returns integer
    ("PRINT 2 ^ 3", "8\n"),      # 8.0 displays as 8
])
def test_basic_arithmetic(code, expected):
    output, _, error = run_basic_code(code)
    assert error is None, f"{code}: {error}"
    assert output == expected


@pytest.mark.parametrize("code,expected", [
    ("a = 5\nPRINT a", "5\n"),        # Integer literal displays as integer
    ("name$ = \"Hello\"\nPRINT name$", "Hello\n"),
    ("count% = 42\nPRINT count%", "42\n"),
    ("pi! = 3.14\nPRINT pi!", "3.14\n"),
    ("big# = 123.456789\nPRINT big#", "123.456789\n"),
])
def test_variables(code, expected):
    output, _, error = run_basic_code(code)
    assert error is None, f"{code}: {error}"
    assert output == expected


@pytest.mark.parametrize("code,expected", [
    # Variable/array/label/parameter names are case-folded (like keywords),
    # so `x` and `X` are the same variable rather than two distinct ones.
    ("x = 5\nX = 10\nPRINT x; X", "10 10\n"),
    ("DIM arr(3)\nARR(1) = 99\nPRINT arr(1)", "99\n"),
    ("FOR i = 1 TO 2\nPRINT I\nNEXT I", "1\n2\n"),
    ("FUNCTION square(n)\nsquare = N * N\nEND FUNCTION\nPRINT SQUARE(5)", "25\n"),
    ("GOSUB mylabel\nPRINT \"Main\"\nEND\nMyLabel:\nPRINT \"Sub\"\nRETURN", "Sub\nMain\n"),
    ("DIM count AS INTEGER\nCOUNT = 7\nPRINT count", "7\n"),
])
def test_case_insensitive_names(code, expected):
    output, _, error = run_basic_code(code)
    assert error is None, f"{code}: {error}"
    assert output == expected


@pytest.mark.parametrize("code,expected", [
    ("PRINT 5 = 5", "-1\n"),  # BASIC uses -1 for True
    ("PRINT 5 = 3", "0\n"),   # BASIC uses 0 for False
    ("PRINT 5 > 3", "-1\n"),
    ("PRINT 3 > 5", "0\n"),
    ("PRINT 5 < 3", "0\n"),
    ("PRINT 3 < 5", "-1\n"),
    ("PRINT 5 >= 5", "-1\n"),
    ("PRINT 5 <= 5", "-1\n"),
    ("PRINT 5 <> 3", "-1\n"),
])
def test_comparison_operators(code, expected):
    output, _, error = run_basic_code(code)
    assert error is None, f"{code}: {error}"
    assert output == expected


@pytest.mark.parametrize("code,expected", [
    ("PRINT 1 AND 1", "-1\n"),  # BASIC uses -1 for True
    ("PRINT 1 AND 0", "0\n"),   # BASIC uses 0 for False
    ("PRINT 1 OR 0", "-1\n"),
    ("PRINT 0 OR 0", "0\n"),
    ("PRINT NOT 0", "-1\n"),
    ("PRINT NOT 1", "0\n"),
])
def test_logical_operators(code, expected):
    output, _, error = run_basic_code(code)
    assert error is None, f"{code}: {error}"
    assert output == expected


@pytest.mark.parametrize("code,expected", [
    ("PRINT \"Hello World\"", "Hello World\n"),
    ("PRINT", "\n"),
    ("PRINT 1; 2; 3", "1 2 3\n"),
    ("PRINT \"A\"; \"B\"", "A B\n"),
])
def test_print_statements(code, expected):
    output, _, error = run_basic_code(code)
    assert error is None, f"{code}: {error}"
    assert output == expected


@pytest.mark.parametrize("code,inputs,expected", [
    # Bare INPUT prints BASIC's standard "? " prompt before reading.
    ("INPUT x\nPRINT x", ["42"], "? 42\n"),
    ("INPUT name$\nPRINT name$", ["John"], "? John\n"),
    # An explicit prompt string is printed as given (no extra "? ").
    ("INPUT \"Enter number: \"; x\nPRINT x", ["123"], "Enter number: 123\n"),
])
def test_input_statements(code, inputs, expected):
    output, _, error = run_basic_code(code, inputs)
    assert error is None, f"{code}: {error}"
    assert output == expected


@pytest.mark.parametrize("code,expected", [
    ("DIM arr(5)\narr(1) = 10\nPRINT arr(1)", "10\n"),      # Integer displays as integer
    ("DIM names$(3)\nnames$(1) = \"Alice\"\nPRINT names$(1)", "Alice\n"),
    ("DIM matrix(2, 2)\nmatrix(1, 1) = 5\nPRINT matrix(1, 1)", "5\n"),  # Integer displays as integer
    ("DIM test(3)\ntest(2) = 42\ntest(3) = test(2)\nPRINT test(3)", "42\n"),  # Array to array assignment
])
def test_arrays(code, expected):
    output, _, error = run_basic_code(code)
    assert error is None, f"{code}: {error}"
    assert output == expected


@pytest.mark.parametrize("code,expected", [
    ("REM This is a comment\nPRINT \"Hello\"", "Hello\n"),
    ("PRINT \"Before\"\nREM Comment here\nPRINT \"After\"", "Before\nAfter\n"),
])
def test_comments(code, expected):
    output, _, error = run_basic_code(code)
    assert error is None, f"{code}: {error}"
    assert output == expected


def test_variable_class():
    """Test Variable class functionality"""
    v1 = Variable(42)
    assert v1.var_type == 'INTEGER' and v1.value == 42

    v2 = Variable("Hello", 'STRING')
    assert v2.var_type == 'STRING' and v2.value == "Hello"

    v3 = Variable(3.14)
    assert v3.to_integer() == 3

    v4 = Variable("123")
    assert v4.to_single() == 123.0


@pytest.mark.parametrize("code,expected", [
    ("IF 5 > 3 THEN PRINT \"True\"", "True\n"),  # Single-line IF
    ("IF 3 > 5 THEN PRINT \"True\" ELSE PRINT \"False\"", "False\n"),  # Single-line IF-ELSE
    ("x = 10\nIF x = 10 THEN PRINT \"Equal\"", "Equal\n"),  # Simple IF with variable
])
def test_control_structures(code, expected):
    output, _, error = run_basic_code(code)
    assert error is None, f"{code}: {error}"
    assert output == expected


@pytest.mark.parametrize("code,expected", [
    ("FOR i = 1 TO 3\nPRINT i\nNEXT i", "1\n2\n3\n"),
    ("FOR i = 5 TO 1 STEP -1\nPRINT i\nNEXT i", "5\n4\n3\n2\n1\n"),
    ("i = 1\nWHILE i <= 3\nPRINT i\ni = i + 1\nWEND", "1\n2\n3\n"),
    ("i = 1\nDO WHILE i <= 3\nPRINT i\ni = i + 1\nLOOP", "1\n2\n3\n"),
    ("i = 1\nDO\nPRINT i\ni = i + 1\nLOOP WHILE i <= 3", "1\n2\n3\n"),
])
def test_loops(code, expected):
    output, _, error = run_basic_code(code)
    assert error is None, f"{code}: {error}"
    assert output == expected


@pytest.mark.parametrize("code,expected", [
    ("PRINT ABS(-5)", "5\n"),      # ABS of integer returns integer, displays as 5
    ("PRINT SQR(16)", "4\n"),      # SQR(16) = 4.0, displays as 4
    ("PRINT INT(3.7)", "3\n"),
    ("PRINT SIN(0)", "0\n"),       # SIN(0) = 0.0, displays as 0
    ("PRINT COS(0)", "1\n"),       # COS(0) = 1.0, displays as 1
])
def test_built_in_functions(code, expected):
    output, _, error = run_basic_code(code)
    assert error is None, f"{code}: {error}"
    assert output == expected


@pytest.mark.parametrize("code,expected", [
    ("PRINT LEN(\"Hello\")", "5\n"),
    ("PRINT LEFT$(\"Hello\", 3)", "Hel\n"),
    ("PRINT RIGHT$(\"Hello\", 3)", "llo\n"),
    ("PRINT MID$(\"Hello\", 2, 3)", "ell\n"),
    ("PRINT CHR$(65)", "A\n"),
    ("PRINT ASC(\"A\")", "65\n"),
    # STR$ function tests
    ("PRINT STR$(42)", " 42\n"),
    ("PRINT STR$(-5)", "-5\n"),
    ("PRINT STR$(3.14)", " 3.14\n"),
    # VAL function tests
    ("PRINT VAL(\"123\")", "123\n"),
    ("PRINT VAL(\"3.14\")", "3.14\n"),
    ("PRINT VAL(\"-42\")", "-42\n"),
    ("PRINT VAL(\"123abc\")", "123\n"),
    ("PRINT VAL(\"abc\")", "0\n"),
])
def test_string_functions(code, expected):
    output, _, error = run_basic_code(code)
    assert error is None, f"{code}: {error}"
    assert output == expected


@pytest.mark.parametrize("code,expected", [
    ("PRINT \"A\" + SPACE$(3) + \"B\"", "A   B\n"),
    ("PRINT STRING$(5, \"*\")", "*****\n"),
    ("PRINT STRING$(4, 65)", "AAAA\n"),  # ASCII 65 = 'A'
    ("PRINT LTRIM$(\"  hello\")", "hello\n"),
    ("PRINT RTRIM$(\"hello  \")", "hello\n"),
    ("PRINT UCASE$(\"hello\")", "HELLO\n"),
    ("PRINT LCASE$(\"HELLO\")", "hello\n"),
    ("PRINT INSTR(\"hello\", \"ll\")", "3\n"),
    ("PRINT INSTR(\"hello\", \"x\")", "0\n"),  # Not found
    ("PRINT INSTR(2, \"hello\", \"l\")", "3\n"),  # Start from position 2
])
def test_advanced_string_functions(code, expected):
    output, _, error = run_basic_code(code)
    assert error is None, f"{code}: {error}"
    assert output == expected


@pytest.mark.parametrize("code,expected", [
    ("DATA 10, 20, 30\nREAD x\nPRINT x", "10\n"),
    ("DATA 1, 2, 3\nREAD a, b, c\nPRINT a; b; c", "1 2 3\n"),
    ("DATA 10, 20\nREAD x\nRESTORE\nREAD y\nPRINT x; y", "10 10\n"),
    ("DATA \"Hello\", 42, 3.14\nREAD s$, i%, f\nPRINT s$; i%; f", "Hello 42 3.14\n"),
    ("DATA 1, 2\nDATA 3, 4\nREAD a, b, c, d\nPRINT a; b; c; d", "1 2 3 4\n"),
])
def test_data_statements(code, expected):
    output, _, error = run_basic_code(code)
    assert error is None, f"{code}: {error}"
    assert output == expected


@pytest.mark.parametrize("code,expected", [
    ("PRINT CINT(3.7)", "4\n"),
    ("PRINT CINT(-3.7)", "-4\n"),
    ("PRINT CLNG(3.7)", "4\n"),
    ("PRINT CSNG(5)", "5\n"),
    ("PRINT CDBL(5)", "5\n"),
])
def test_type_conversion_functions(code, expected):
    output, _, error = run_basic_code(code)
    assert error is None, f"{code}: {error}"
    assert output == expected


@pytest.mark.parametrize("code,expected", [
    ("CLS\nPRINT \"Cleared\"", "Cleared\n"),
    ("PRINT \"Before\"\nCLS\nPRINT \"After\"", "Before\nAfter\n"),
])
def test_screen_control(code, expected):
    output, _, error = run_basic_code(code)
    assert error is None, f"{code}: {error}"
    assert output == expected


@pytest.mark.parametrize("code,expected", [
    ("PRINT LEN(DATE$)", "10\n"),  # MM-DD-YYYY format
    ("PRINT LEN(TIME$)", "8\n"),   # HH:MM:SS format
    ("x=TIMER\nPRINT \"OK\"", "OK\n"),  # TIMER assignment
    ("PRINT TIMER > 0", "-1\n"),  # TIMER should be positive
])
def test_system_functions(code, expected):
    output, _, error = run_basic_code(code)
    assert error is None, f"{code}: {error}"
    assert output == expected


@pytest.mark.parametrize("code,expected", [
    ("SUB Test\nPRINT \"In sub\"\nEND SUB\nTest", "In sub\n"),
    ("FUNCTION Add(a, b)\nAdd = a + b\nEND FUNCTION\nPRINT Add(3, 4)", "7\n"),
    ("GOSUB 100\nPRINT \"Main\"\nEND\n100:\nPRINT \"Sub\"\nRETURN", "Sub\nMain\n"),
])
def test_subroutines(code, expected):
    output, _, error = run_basic_code(code)
    assert error is None, f"{code}: {error}"
    assert output == expected


@pytest.mark.parametrize("code,expected_error", [
    # Undeclared name used with call syntax and never DIM'd or defined as
    # a SUB/FUNCTION: correctly reported as a missing array, since that's
    # the only remaining interpretation once function/sub resolution has
    # failed to find a match.
    ("PRINT undeclared_array(1)", "Array undeclared_array not defined"),
    ("DIM arr(5)\nPRINT arr(10)", "Array index out of bounds"),
    ("PRINT 1 / 0", "division by zero"),
])
def test_error_handling(code, expected_error):
    output, _, error = run_basic_code(code)
    assert error is not None, f"{code}: expected an error but got none"
    assert expected_error.lower() in error.lower(), f"{code}: wrong error: {error}"
