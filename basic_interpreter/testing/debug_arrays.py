#!/usr/bin/env python3
"""
Debug script for array issues
"""

import sys
import os
# Add the parent directory to the path so we can import from basic_interpreter
sys.path.insert(0, os.path.join(os.path.dirname(__file__), '..', '..'))

from basic_interpreter.core import Lexer, Parser, Interpreter

def debug_array_test():
    print("=== Array Debug Test ===")
    
    # Test simple array declaration and access
    code = """
DIM arr(5)
arr(1) = 10
PRINT arr(1)
"""
    
    print(f"Code:\n{code}")
    
    try:
        interpreter = Interpreter()
        
        # Override output to capture it
        output_buffer = []
        def capture_output(text):
            output_buffer.append(str(text))
            print(f"OUTPUT: {text}", end="")
        
        interpreter.output_func = capture_output
        
        lexer = Lexer(code)
        tokens = lexer.generate_tokens()
        print(f"Tokens: {[str(t) for t in tokens[:10]]}")  # First 10 tokens
        
        parser = Parser(tokens)
        ast = parser.parse()
        print(f"AST: {ast}")
        
        # Check what arrays are created
        print("Before interpretation:")
        print(f"Arrays: {interpreter.arrays}")
        
        interpreter.interpret(ast)
        
        print("After interpretation:")
        print(f"Arrays: {interpreter.arrays}")
        print(f"Output buffer: {output_buffer}")
        
    except Exception as e:
        print(f"Error: {e}")
        import traceback
        traceback.print_exc()

if __name__ == "__main__":
    debug_array_test()
