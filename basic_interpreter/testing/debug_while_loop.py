#!/usr/bin/env python3
"""
Debug WHILE loop implementation
"""

import sys
import os
# Add the parent directory to the path so we can import from basic_interpreter
sys.path.insert(0, os.path.join(os.path.dirname(__file__), '..', '..'))

from basic_interpreter.core import Lexer, Parser, Interpreter

def debug_while_loop():
    print("=== WHILE Loop Debug Test ===")
    
    # Test simple WHILE loop
    code = "i = 1\nWHILE i <= 3\nPRINT i\ni = i + 1\nWEND"
    
    print(f"Code: {repr(code)}")
    
    try:
        print("Creating lexer...")
        lexer = Lexer(code)
        
        print("Generating tokens...")
        tokens = lexer.generate_tokens()
        print(f"Tokens: {[str(t) for t in tokens[:20]]}")
        
        print("Creating parser...")
        parser = Parser(tokens)
        
        print("Parsing...")
        ast = parser.parse()
        print(f"AST: {ast}")
        
        print("Creating interpreter...")
        interpreter = Interpreter()
        
        # Override output to capture it
        output_buffer = []
        def capture_output(text):
            output_buffer.append(str(text))
            print(f"OUTPUT: {text}", end="")
        
        interpreter.output_func = capture_output
        
        print("Interpreting...")
        interpreter.interpret(ast)
        
        print(f"Output buffer: {output_buffer}")
        
    except Exception as e:
        print(f"Error: {e}")
        import traceback
        traceback.print_exc()

if __name__ == "__main__":
    debug_while_loop()
