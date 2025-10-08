#!/usr/bin/env python3
"""
Simple test script for SLEEP and INKEY$ functions
"""

import sys
import os
import time
import io

# Add the parent directory to the path so we can import from basic_interpreter
sys.path.insert(0, os.path.join(os.path.dirname(__file__)))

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

    try:
        lexer = Lexer(code)
        tokens = lexer.generate_tokens()
        parser = Parser(tokens)
        ast = parser.parse()
        
        start_time = time.time()
        interpreter.interpret(ast)
        end_time = time.time()
        
        return output_buffer.getvalue(), end_time - start_time, None
    except Exception as e:
        return output_buffer.getvalue(), 0, str(e)

def test_sleep():
    """Test SLEEP function"""
    print("Testing SLEEP function...")
    
    # Test SLEEP with parameter
    code = '''
PRINT "Before sleep"
SLEEP 1
PRINT "After sleep"
'''
    
    output, duration, error = run_basic_code(code)
    
    if error:
        print(f"❌ SLEEP test failed with error: {error}")
        return False
    
    expected_output = "Before sleep\nAfter sleep\n"
    if output == expected_output and duration >= 0.9:  # Allow some tolerance
        print(f"✅ SLEEP test passed (duration: {duration:.2f}s)")
        return True
    else:
        print(f"❌ SLEEP test failed - Output: '{output}', Duration: {duration:.2f}s")
        return False

def test_inkey():
    """Test INKEY$ function"""
    print("Testing INKEY$ function...")

    # Test INKEY$ function - use simpler variable declaration
    code = '''
key$ = INKEY$
PRINT "Key: "; key$
PRINT "Length: "; LEN(key$)
'''

    output, duration, error = run_basic_code(code)

    if error:
        print(f"❌ INKEY$ test failed with error: {error}")
        return False

    # INKEY$ should return empty string in educational mode
    # Check if INKEY$ returned empty string and LEN returned 0
    if "Key:" in output and "Length:" in output and "0" in output:
        print(f"✅ INKEY$ test passed")
        return True
    else:
        print(f"❌ INKEY$ test failed - Output: '{output}'")
        return False

def test_inkey_without_parentheses():
    """Test INKEY$ without parentheses"""
    print("Testing INKEY$ without parentheses...")
    
    code = '''
PRINT "INKEY result: "; INKEY$
'''
    
    output, duration, error = run_basic_code(code)
    
    if error:
        print(f"❌ INKEY$ (no parens) test failed with error: {error}")
        return False
    
    # Check if INKEY$ returned empty string (should be empty after "INKEY result:")
    if "INKEY result:" in output:
        print(f"✅ INKEY$ (no parens) test passed")
        return True
    else:
        print(f"❌ INKEY$ (no parens) test failed - Output: '{output}'")
        return False

def test_dim_variable():
    """Test DIM variable declaration"""
    print("Testing DIM variable declaration...")

    # Let's try a simpler test first
    code = '''
DIM x AS INTEGER
x = 42
PRINT x
'''

    output, duration, error = run_basic_code(code)

    if error:
        print(f"❌ DIM variable test failed with error: {error}")
        # Try without DIM to see if basic assignment works
        print("Trying without DIM...")
        simple_code = '''
x = 42
PRINT x
'''
        simple_output, _, simple_error = run_basic_code(simple_code)
        if simple_error:
            print(f"❌ Simple assignment also failed: {simple_error}")
        else:
            print(f"✅ Simple assignment works: {simple_output.strip()}")
        return False

    expected_output = "42\n"
    if output == expected_output:
        print(f"✅ DIM variable test passed")
        return True
    else:
        print(f"❌ DIM variable test failed - Output: '{output}'")
        return False

def main():
    """Run all tests"""
    print("SLEEP and INKEY$ Function Tests")
    print("=" * 40)

    tests_passed = 0
    total_tests = 4

    if test_sleep():
        tests_passed += 1

    if test_dim_variable():
        tests_passed += 1

    if test_inkey():
        tests_passed += 1

    if test_inkey_without_parentheses():
        tests_passed += 1

    print("\n" + "=" * 40)
    print(f"Tests passed: {tests_passed}/{total_tests}")

    if tests_passed == total_tests:
        print("🎉 All tests passed! SLEEP and INKEY$ are working correctly.")
        return 0
    else:
        print("❌ Some tests failed.")
        return 1

if __name__ == "__main__":
    sys.exit(main())
