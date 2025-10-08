#!/usr/bin/env python3
"""
Debug FOR loop implementation
"""

import sys
import os
# Add the parent directory to the path so we can import from basic_interpreter
sys.path.insert(0, os.path.join(os.path.dirname(__file__), '..', '..'))

from basic_interpreter.core import Lexer, Parser, Interpreter

def debug_for_loop():
    print("=== FOR Loop Debug Test ===")
    
    # Test simple FOR loop
    code = """
FOR i = 1 TO 3
PRINT i
NEXT i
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
        print(f"Tokens: {[str(t) for t in tokens[:15]]}")  # First 15 tokens
        
        parser = Parser(tokens)
        ast = parser.parse()
        print(f"AST: {ast}")
        
        print("Starting interpretation...")
        interpreter.interpret(ast)
        
        print(f"Output buffer: {output_buffer}")
        
    except Exception as e:
        print(f"Error: {e}")
        import traceback
        traceback.print_exc()

if __name__ == "__main__":
    debug_for_loop()
