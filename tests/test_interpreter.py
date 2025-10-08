#!/usr/bin/env python3
"""
Comprehensive test script for the BASIC Interpreter.
Tests all implemented functionality to identify any issues.
"""

import sys
import io
import os
from contextlib import redirect_stdout, redirect_stderr

# Add the parent directory to the path so we can import from basic_interpreter
sys.path.insert(0, os.path.join(os.path.dirname(__file__), '..'))

from basic_interpreter.core import Lexer, Parser, Interpreter, Variable

class TestResult:
    def __init__(self):
        self.passed = 0
        self.failed = 0
        self.errors = []

    def add_pass(self, test_name):
        self.passed += 1
        print(f"✓ {test_name}")

    def add_fail(self, test_name, error):
        self.failed += 1
        self.errors.append((test_name, error))
        print(f"✗ {test_name}: {error}")

    def summary(self):
        total = self.passed + self.failed
        print(f"\n{'='*50}")
        print(f"Test Results: {self.passed}/{total} passed")
        if self.failed > 0:
            print(f"\nFailed tests:")
            for test_name, error in self.errors:
                print(f"  - {test_name}: {error}")
        print(f"{'='*50}")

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

def test_basic_arithmetic(result):
    """Test basic arithmetic operations"""
    test_cases = [
        ("PRINT 5 + 3", "8\n"),      # Whole numbers display without decimal
        ("PRINT 10 - 4", "6\n"),
        ("PRINT 6 * 7", "42\n"),
        ("PRINT 15 / 3", "5\n"),     # 5.0 displays as 5
        ("PRINT 17 \\ 5", "3\n"),    # Integer division returns integer
        ("PRINT 17 MOD 5", "2\n"),   # MOD returns integer
        ("PRINT 2 ^ 3", "8\n"),     # 8.0 displays as 8
    ]

    for code, expected in test_cases:
        try:
            output, _, error = run_basic_code(code)
            if error:
                result.add_fail(f"Arithmetic: {code}", error)
            elif output == expected:
                result.add_pass(f"Arithmetic: {code}")
            else:
                result.add_fail(f"Arithmetic: {code}", f"Expected '{expected}', got '{output}'")
        except Exception as e:
            result.add_fail(f"Arithmetic: {code}", str(e))

def test_variables(result):
    """Test variable assignment and access"""
    test_cases = [
        ("a = 5\nPRINT a", "5\n"),        # Integer literal displays as integer
        ("name$ = \"Hello\"\nPRINT name$", "Hello\n"),
        ("count% = 42\nPRINT count%", "42\n"),
        ("pi! = 3.14\nPRINT pi!", "3.14\n"),
        ("big# = 123.456789\nPRINT big#", "123.456789\n"),
    ]

    for code, expected in test_cases:
        try:
            output, _, error = run_basic_code(code)
            if error:
                result.add_fail(f"Variables: {code.replace(chr(10), '; ')}", error)
            elif output == expected:
                result.add_pass(f"Variables: {code.replace(chr(10), '; ')}")
            else:
                result.add_fail(f"Variables: {code.replace(chr(10), '; ')}", f"Expected '{expected}', got '{output}'")
        except Exception as e:
            result.add_fail(f"Variables: {code.replace(chr(10), '; ')}", str(e))

def test_comparison_operators(result):
    """Test comparison operators"""
    test_cases = [
        ("PRINT 5 = 5", "-1\n"),  # BASIC uses -1 for True
        ("PRINT 5 = 3", "0\n"),   # BASIC uses 0 for False
        ("PRINT 5 > 3", "-1\n"),
        ("PRINT 3 > 5", "0\n"),
        ("PRINT 5 < 3", "0\n"),
        ("PRINT 3 < 5", "-1\n"),
        ("PRINT 5 >= 5", "-1\n"),
        ("PRINT 5 <= 5", "-1\n"),
        ("PRINT 5 <> 3", "-1\n"),
    ]

    for code, expected in test_cases:
        try:
            output, _, error = run_basic_code(code)
            if error:
                result.add_fail(f"Comparison: {code}", error)
            elif output == expected:
                result.add_pass(f"Comparison: {code}")
            else:
                result.add_fail(f"Comparison: {code}", f"Expected '{expected}', got '{output}'")
        except Exception as e:
            result.add_fail(f"Comparison: {code}", str(e))

def test_logical_operators(result):
    """Test logical operators"""
    test_cases = [
        ("PRINT 1 AND 1", "-1\n"),  # BASIC uses -1 for True
        ("PRINT 1 AND 0", "0\n"),   # BASIC uses 0 for False
        ("PRINT 1 OR 0", "-1\n"),
        ("PRINT 0 OR 0", "0\n"),
        ("PRINT NOT 0", "-1\n"),
        ("PRINT NOT 1", "0\n"),
    ]

    for code, expected in test_cases:
        try:
            output, _, error = run_basic_code(code)
            if error:
                result.add_fail(f"Logical: {code}", error)
            elif output == expected:
                result.add_pass(f"Logical: {code}")
            else:
                result.add_fail(f"Logical: {code}", f"Expected '{expected}', got '{output}'")
        except Exception as e:
            result.add_fail(f"Logical: {code}", str(e))

def test_print_statements(result):
    """Test PRINT statement variations"""
    test_cases = [
        ("PRINT \"Hello World\"", "Hello World\n"),
        ("PRINT", "\n"),
        ("PRINT 1; 2; 3", "1 2 3\n"),
        ("PRINT \"A\"; \"B\"", "A B\n"),
    ]

    for code, expected in test_cases:
        try:
            output, _, error = run_basic_code(code)
            if error:
                result.add_fail(f"Print: {code}", error)
            elif output == expected:
                result.add_pass(f"Print: {code}")
            else:
                result.add_fail(f"Print: {code}", f"Expected '{expected}', got '{output}'")
        except Exception as e:
            result.add_fail(f"Print: {code}", str(e))

def test_input_statements(result):
    """Test INPUT statements"""
    test_cases = [
        ("INPUT x\nPRINT x", ["42"], "42\n"),    # Integer input displays as integer
        ("INPUT name$\nPRINT name$", ["John"], "John\n"),
        ("INPUT \"Enter number: \"; x\nPRINT x", ["123"], "123\n"),  # Integer input displays as integer
    ]

    for code, inputs, expected in test_cases:
        try:
            output, _, error = run_basic_code(code, inputs)
            if error:
                result.add_fail(f"Input: {code.replace(chr(10), '; ')}", error)
            elif output == expected:
                result.add_pass(f"Input: {code.replace(chr(10), '; ')}")
            else:
                result.add_fail(f"Input: {code.replace(chr(10), '; ')}", f"Expected '{expected}', got '{output}'")
        except Exception as e:
            result.add_fail(f"Input: {code.replace(chr(10), '; ')}", str(e))

def test_arrays(result):
    """Test array operations"""
    test_cases = [
        ("DIM arr(5)\narr(1) = 10\nPRINT arr(1)", "10\n"),      # Integer displays as integer
        ("DIM names$(3)\nnames$(1) = \"Alice\"\nPRINT names$(1)", "Alice\n"),
        ("DIM matrix(2, 2)\nmatrix(1, 1) = 5\nPRINT matrix(1, 1)", "5\n"),  # Integer displays as integer
        ("DIM test(3)\ntest(2) = 42\ntest(3) = test(2)\nPRINT test(3)", "42\n"),  # Array to array assignment
    ]

    for code, expected in test_cases:
        try:
            output, _, error = run_basic_code(code)
            if error:
                result.add_fail(f"Arrays: {code.replace(chr(10), '; ')}", error)
            elif output == expected:
                result.add_pass(f"Arrays: {code.replace(chr(10), '; ')}")
            else:
                result.add_fail(f"Arrays: {code.replace(chr(10), '; ')}", f"Expected '{expected}', got '{output}'")
        except Exception as e:
            result.add_fail(f"Arrays: {code.replace(chr(10), '; ')}", str(e))

def test_comments(result):
    """Test REM statements"""
    test_cases = [
        ("REM This is a comment\nPRINT \"Hello\"", "Hello\n"),
        ("PRINT \"Before\"\nREM Comment here\nPRINT \"After\"", "Before\nAfter\n"),
    ]

    for code, expected in test_cases:
        try:
            output, _, error = run_basic_code(code)
            if error:
                result.add_fail(f"Comments: {code.replace(chr(10), '; ')}", error)
            elif output == expected:
                result.add_pass(f"Comments: {code.replace(chr(10), '; ')}")
            else:
                result.add_fail(f"Comments: {code.replace(chr(10), '; ')}", f"Expected '{expected}', got '{output}'")
        except Exception as e:
            result.add_fail(f"Comments: {code.replace(chr(10), '; ')}", str(e))

def test_variable_class(result):
    """Test Variable class functionality"""
    try:
        # Test basic creation
        v1 = Variable(42)
        if v1.var_type == 'INTEGER' and v1.value == 42:
            result.add_pass("Variable: Integer creation")
        else:
            result.add_fail("Variable: Integer creation", f"Expected INTEGER/42, got {v1.var_type}/{v1.value}")

        # Test string creation
        v2 = Variable("Hello", 'STRING')
        if v2.var_type == 'STRING' and v2.value == "Hello":
            result.add_pass("Variable: String creation")
        else:
            result.add_fail("Variable: String creation", f"Expected STRING/Hello, got {v2.var_type}/{v2.value}")

        # Test type conversions
        v3 = Variable(3.14)
        if v3.to_integer() == 3:
            result.add_pass("Variable: to_integer conversion")
        else:
            result.add_fail("Variable: to_integer conversion", f"Expected 3, got {v3.to_integer()}")

        v4 = Variable("123")
        if v4.to_single() == 123.0:
            result.add_pass("Variable: String to float conversion")
        else:
            result.add_fail("Variable: String to float conversion", f"Expected 123.0, got {v4.to_single()}")

    except Exception as e:
        result.add_fail("Variable class tests", str(e))

def test_control_structures(result):
    """Test IF-THEN-ELSE statements"""
    test_cases = [
        ("IF 5 > 3 THEN PRINT \"True\"", "True\n"),  # Single-line IF
        ("IF 3 > 5 THEN PRINT \"True\" ELSE PRINT \"False\"", "False\n"),  # Single-line IF-ELSE
        ("x = 10\nIF x = 10 THEN PRINT \"Equal\"", "Equal\n"),  # Simple IF with variable
    ]

    for code, expected in test_cases:
        try:
            output, _, error = run_basic_code(code)
            if error:
                result.add_fail(f"Control: {code.replace(chr(10), '; ')}", error)
            elif output == expected:
                result.add_pass(f"Control: {code.replace(chr(10), '; ')}")
            else:
                result.add_fail(f"Control: {code.replace(chr(10), '; ')}", f"Expected '{expected}', got '{output}'")
        except Exception as e:
            result.add_fail(f"Control: {code.replace(chr(10), '; ')}", str(e))

def test_loops(result):
    """Test loop structures"""
    test_cases = [
        ("FOR i = 1 TO 3\nPRINT i\nNEXT i", "1\n2\n3\n"),
        ("FOR i = 5 TO 1 STEP -1\nPRINT i\nNEXT i", "5\n4\n3\n2\n1\n"),
        # WHILE loop
        ("i = 1\nWHILE i <= 3\nPRINT i\ni = i + 1\nWEND", "1\n2\n3\n"),
        # DO loops
        ("i = 1\nDO WHILE i <= 3\nPRINT i\ni = i + 1\nLOOP", "1\n2\n3\n"),
        ("i = 1\nDO\nPRINT i\ni = i + 1\nLOOP WHILE i <= 3", "1\n2\n3\n"),
    ]

    for code, expected in test_cases:
        try:
            output, _, error = run_basic_code(code)
            if error:
                result.add_fail(f"Loops: {code.replace(chr(10), '; ')}", error)
            elif output == expected:
                result.add_pass(f"Loops: {code.replace(chr(10), '; ')}")
            else:
                result.add_fail(f"Loops: {code.replace(chr(10), '; ')}", f"Expected '{expected}', got '{output}'")
        except Exception as e:
            result.add_fail(f"Loops: {code.replace(chr(10), '; ')}", str(e))

def test_built_in_functions(result):
    """Test built-in mathematical functions"""
    test_cases = [
        ("PRINT ABS(-5)", "5\n"),      # ABS of integer returns integer, displays as 5
        ("PRINT SQR(16)", "4\n"),      # SQR(16) = 4.0, displays as 4
        ("PRINT INT(3.7)", "3\n"),
        ("PRINT SIN(0)", "0\n"),       # SIN(0) = 0.0, displays as 0
        ("PRINT COS(0)", "1\n"),       # COS(0) = 1.0, displays as 1
    ]

    for code, expected in test_cases:
        try:
            output, _, error = run_basic_code(code)
            if error:
                result.add_fail(f"Built-in: {code}", error)
            elif output == expected:
                result.add_pass(f"Built-in: {code}")
            else:
                result.add_fail(f"Built-in: {code}", f"Expected '{expected}', got '{output}'")
        except Exception as e:
            result.add_fail(f"Built-in: {code}", str(e))

def test_string_functions(result):
    """Test string functions"""
    test_cases = [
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
    ]

    for code, expected in test_cases:
        try:
            output, _, error = run_basic_code(code)
            if error:
                result.add_fail(f"String: {code}", error)
            elif output == expected:
                result.add_pass(f"String: {code}")
            else:
                result.add_fail(f"String: {code}", f"Expected '{expected}', got '{output}'")
        except Exception as e:
            result.add_fail(f"String: {code}", str(e))

def test_advanced_string_functions(result):
    """Test advanced string functions"""
    test_cases = [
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
    ]

    for code, expected in test_cases:
        try:
            output, _, error = run_basic_code(code)
            if error:
                result.add_fail(f"Advanced string: {code}", error)
            elif output == expected:
                result.add_pass(f"Advanced string: {code}")
            else:
                result.add_fail(f"Advanced string: {code}", f"Expected '{expected}', got '{output}'")
        except Exception as e:
            result.add_fail(f"Advanced string: {code}", str(e))

def test_data_statements(result):
    """Test DATA-READ-RESTORE statements"""
    test_cases = [
        ("DATA 10, 20, 30\nREAD x\nPRINT x", "10\n"),
        ("DATA 1, 2, 3\nREAD a, b, c\nPRINT a; b; c", "1 2 3\n"),
        ("DATA 10, 20\nREAD x\nRESTORE\nREAD y\nPRINT x; y", "10 10\n"),
        ("DATA \"Hello\", 42, 3.14\nREAD s$, i%, f\nPRINT s$; i%; f", "Hello 42 3.14\n"),
        ("DATA 1, 2\nDATA 3, 4\nREAD a, b, c, d\nPRINT a; b; c; d", "1 2 3 4\n"),
    ]

    for code, expected in test_cases:
        try:
            output, _, error = run_basic_code(code)
            if error:
                result.add_fail(f"Data: {code.replace(chr(10), '; ')}", error)
            elif output == expected:
                result.add_pass(f"Data: {code.replace(chr(10), '; ')}")
            else:
                result.add_fail(f"Data: {code.replace(chr(10), '; ')}", f"Expected '{expected}', got '{output}'")
        except Exception as e:
            result.add_fail(f"Data: {code.replace(chr(10), '; ')}", str(e))

def test_type_conversion_functions(result):
    """Test type conversion functions"""
    test_cases = [
        ("PRINT CINT(3.7)", "4\n"),
        ("PRINT CINT(-3.7)", "-4\n"),
        ("PRINT CLNG(3.7)", "4\n"),
        ("PRINT CSNG(5)", "5\n"),
        ("PRINT CDBL(5)", "5\n"),
    ]

    for code, expected in test_cases:
        try:
            output, _, error = run_basic_code(code)
            if error:
                result.add_fail(f"Type conversion: {code}", error)
            elif output == expected:
                result.add_pass(f"Type conversion: {code}")
            else:
                result.add_fail(f"Type conversion: {code}", f"Expected '{expected}', got '{output}'")
        except Exception as e:
            result.add_fail(f"Type conversion: {code}", str(e))

def test_screen_control(result):
    """Test screen control functions"""
    test_cases = [
        ("CLS\nPRINT \"Cleared\"", "Cleared\n"),
        ("PRINT \"Before\"\nCLS\nPRINT \"After\"", "Before\nAfter\n"),
    ]

    for code, expected in test_cases:
        try:
            output, _, error = run_basic_code(code)
            if error:
                result.add_fail(f"Screen control: {code.replace(chr(10), '; ')}", error)
            elif output == expected:
                result.add_pass(f"Screen control: {code.replace(chr(10), '; ')}")
            else:
                result.add_fail(f"Screen control: {code.replace(chr(10), '; ')}", f"Expected '{expected}', got '{output}'")
        except Exception as e:
            result.add_fail(f"Screen control: {code.replace(chr(10), '; ')}", str(e))

def test_system_functions(result):
    """Test system functions"""
    test_cases = [
        ("PRINT LEN(DATE$)", "10\n"),  # MM-DD-YYYY format
        ("PRINT LEN(TIME$)", "8\n"),   # HH:MM:SS format
        ("x=TIMER\nPRINT \"OK\"", "OK\n"),  # TIMER assignment
        ("PRINT TIMER > 0", "-1\n"),  # TIMER should be positive
    ]

    for code, expected in test_cases:
        try:
            output, _, error = run_basic_code(code)
            if error:
                result.add_fail(f"System: {code.replace(chr(10), '; ')}", error)
            elif output == expected:
                result.add_pass(f"System: {code.replace(chr(10), '; ')}")
            else:
                result.add_fail(f"System: {code.replace(chr(10), '; ')}", f"Expected '{expected}', got '{output}'")
        except Exception as e:
            result.add_fail(f"System: {code.replace(chr(10), '; ')}", str(e))

def test_subroutines(result):
    """Test subroutine functionality"""
    test_cases = [
        ("SUB Test\nPRINT \"In sub\"\nEND SUB\nTest", "In sub\n"),
        ("FUNCTION Add(a, b)\nAdd = a + b\nEND FUNCTION\nPRINT Add(3, 4)", "7\n"),
        ("GOSUB 100\nPRINT \"Main\"\nEND\n100:\nPRINT \"Sub\"\nRETURN", "Sub\nMain\n"),
    ]

    for code, expected in test_cases:
        try:
            output, _, error = run_basic_code(code)
            if error:
                result.add_fail(f"Subroutine: {code.replace(chr(10), '; ')}", error)
            elif output == expected:
                result.add_pass(f"Subroutine: {code.replace(chr(10), '; ')}")
            else:
                result.add_fail(f"Subroutine: {code.replace(chr(10), '; ')}", f"Expected '{expected}', got '{output}'")
        except Exception as e:
            result.add_fail(f"Subroutine: {code.replace(chr(10), '; ')}", str(e))

def test_error_handling(result):
    """Test error conditions"""
    error_cases = [
        ("PRINT undeclared_array(1)", "Unknown function"),  # Arrays accessed as functions give this error
        ("DIM arr(5)\nPRINT arr(10)", "Array index out of bounds"),
        ("PRINT 1 / 0", "division by zero"),
    ]

    for code, expected_error in error_cases:
        try:
            output, _, error = run_basic_code(code)
            if error and expected_error.lower() in error.lower():
                result.add_pass(f"Error handling: {code.replace(chr(10), '; ')}")
            elif error:
                result.add_fail(f"Error handling: {code.replace(chr(10), '; ')}", f"Wrong error: {error}")
            else:
                result.add_fail(f"Error handling: {code.replace(chr(10), '; ')}", "Expected error but got none")
        except Exception as e:
            result.add_fail(f"Error handling: {code.replace(chr(10), '; ')}", str(e))

def main():
    """Run all tests"""
    print("BASIC Interpreter Comprehensive Test Suite")
    print("=" * 50)

    result = TestResult()

    # Run all test categories
    print("\n--- Basic Functionality Tests ---")
    test_basic_arithmetic(result)
    test_variables(result)
    test_comparison_operators(result)
    test_logical_operators(result)
    test_print_statements(result)
    test_input_statements(result)
    test_arrays(result)
    test_comments(result)
    test_variable_class(result)

    print("\n--- Advanced Functionality Tests ---")
    test_control_structures(result)
    test_loops(result)
    test_built_in_functions(result)
    test_string_functions(result)
    test_advanced_string_functions(result)
    test_data_statements(result)
    test_type_conversion_functions(result)
    test_screen_control(result)
    test_system_functions(result)
    test_subroutines(result)
    test_error_handling(result)

    # Print summary
    result.summary()

    # Return exit code based on results
    return 0 if result.failed == 0 else 1

if __name__ == "__main__":
    sys.exit(main())
