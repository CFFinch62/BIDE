import os
import sys

sys.path.insert(0, os.path.join(os.path.dirname(__file__), '..'))

from basic_interpreter.core import Lexer, Parser, Interpreter


def test_core_import_and_simple_execution():
    code = 'PRINT 2 + 3\n'
    lexer = Lexer(code)
    tokens = lexer.generate_tokens()
    parser = Parser(tokens)
    ast = parser.parse()

    interpreter = Interpreter()
    output = []
    interpreter.output_func = lambda text: output.append(str(text))
    interpreter.input_func = lambda prompt="": ""

    interpreter.interpret(ast)

    assert ''.join(output) == '5\n'
