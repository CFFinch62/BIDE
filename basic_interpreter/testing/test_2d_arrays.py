#!/usr/bin/env python3
"""
Test script to check 2D array support in BIDE
"""

import sys
import os

# Add the basic_interpreter directory to the path
sys.path.insert(0, os.path.join(os.path.dirname(__file__), 'basic_interpreter'))

from basic_interpreter.core.lexer import Lexer
from basic_interpreter.core.parser import Parser
from basic_interpreter.core.interpreter import Interpreter

def test_2d_array_declaration():
    """Test 2D array declaration"""
    print("Testing 2D array declaration...")
    
    code = '''
DIM table(2, 2)
PRINT "2D array declared successfully"
'''
    
    try:
        # Tokenize
        lexer = Lexer(code)
        tokens = lexer.generate_tokens()
        print("✓ Tokenization successful")
        
        # Parse
        parser = Parser(tokens)
        ast = parser.parse()
        print("✓ Parsing successful")
        
        # Execute
        interpreter = Interpreter()
        
        # Mock output function
        output_lines = []
        def mock_output(*args, **kwargs):
            line = " ".join(str(arg) for arg in args)
            output_lines.append(line)
            print(line)
        
        interpreter.output_func = mock_output
        interpreter.visit(ast)
        
        print("✓ 2D array declaration works")
        return True
        
    except Exception as e:
        print(f"✗ Error: {e}")
        import traceback
        traceback.print_exc()
        return False

def test_2d_array_assignment():
    """Test 2D array assignment"""
    print("\nTesting 2D array assignment...")
    
    code = '''
DIM table(2, 2)
table(0, 0) = 1
table(0, 1) = 2
table(1, 0) = 3
table(1, 1) = 4
PRINT "2D array assignment successful"
'''
    
    try:
        # Tokenize
        lexer = Lexer(code)
        tokens = lexer.generate_tokens()
        print("✓ Tokenization successful")
        
        # Parse
        parser = Parser(tokens)
        ast = parser.parse()
        print("✓ Parsing successful")
        
        # Execute
        interpreter = Interpreter()
        
        # Mock output function
        output_lines = []
        def mock_output(*args, **kwargs):
            line = " ".join(str(arg) for arg in args)
            output_lines.append(line)
            print(line)
        
        interpreter.output_func = mock_output
        interpreter.visit(ast)
        
        print("✓ 2D array assignment works")
        return True
        
    except Exception as e:
        print(f"✗ Error: {e}")
        import traceback
        traceback.print_exc()
        return False

def test_problematic_section():
    """Test the specific section around line 178"""
    print("\nTesting problematic section around line 178...")
    
    code = '''
REM Sorting arrays (simple bubble sort)
PRINT "Sorting Arrays:"
PRINT "=============="

DIM sortNumbers(4)
sortNumbers(0) = 64
sortNumbers(1) = 34
sortNumbers(2) = 25
sortNumbers(3) = 12
sortNumbers(4) = 90

PRINT "Original numbers:"
FOR i = 0 TO 4
    PRINT sortNumbers(i);
NEXT i
PRINT

REM Bubble sort algorithm
FOR i = 0 TO 3
    FOR j = 0 TO 3 - i
        IF sortNumbers(j) > sortNumbers(j + 1) THEN
            temp = sortNumbers(j)
            sortNumbers(j) = sortNumbers(j + 1)
            sortNumbers(j + 1) = temp
        END IF
    NEXT j
NEXT i

PRINT "Sorted numbers:"
FOR i = 0 TO 4
    PRINT sortNumbers(i);
NEXT i
PRINT
'''
    
    try:
        # Tokenize
        lexer = Lexer(code)
        tokens = lexer.generate_tokens()
        print("✓ Tokenization successful")
        
        # Parse
        parser = Parser(tokens)
        ast = parser.parse()
        print("✓ Parsing successful")
        
        # Execute
        interpreter = Interpreter()
        
        # Mock output function
        output_lines = []
        def mock_output(*args, **kwargs):
            line = " ".join(str(arg) for arg in args)
            output_lines.append(line)
            print(line)
        
        interpreter.output_func = mock_output
        interpreter.visit(ast)
        
        print("✓ Problematic section works")
        return True
        
    except Exception as e:
        print(f"✗ Error: {e}")
        import traceback
        traceback.print_exc()
        return False

if __name__ == "__main__":
    print("BIDE 2D Array and Line 178 Test")
    print("=" * 40)
    
    all_passed = True
    
    all_passed &= test_2d_array_declaration()
    all_passed &= test_2d_array_assignment()
    all_passed &= test_problematic_section()
    
    print("\n" + "=" * 40)
    if all_passed:
        print("✓ All tests passed!")
    else:
        print("✗ Some tests failed.")
