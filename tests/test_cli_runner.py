import os
import sys

sys.path.insert(0, os.path.join(os.path.dirname(__file__), '..'))

from basic_interpreter.cli import main


def test_cli_runs_basic_program(tmp_path, capsys):
    program_path = tmp_path / 'hello.bas'
    program_path.write_text('PRINT "Hello"\n', encoding='utf-8')

    exit_code = main([str(program_path)])
    captured = capsys.readouterr()

    assert exit_code == 0
    assert captured.out == 'Hello\n'
