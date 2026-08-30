
#!/usr/bin/env python3
"""
Main entry point for the BASIC Interpreter IDE.
"""

import sys
from PyQt6.QtWidgets import QApplication
from basic_interpreter.gui import BasicIDE

def _run_worker_script():
    """Frozen-app worker mode: execute a generated helper script in-process.

    When packaged with PyInstaller, basic_interpreter exists only inside this
    executable, so the external python3 the IDE used to spawn could not
    import it. The IDE now re-launches this binary with --exec-script
    instead, and the script runs here where the import resolves.

    Returns True if this process was a worker invocation and is done.
    """
    if len(sys.argv) >= 3 and sys.argv[1] == "--exec-script":
        import runpy
        script = sys.argv[2]
        sys.argv = [script] + sys.argv[3:]
        runpy.run_path(script, run_name="__main__")
        return True
    return False


def main():
    """Main function to start the application."""
    if _run_worker_script():
        return

    app = QApplication(sys.argv)
    window = BasicIDE()
    window.show()
    sys.exit(app.exec())

if __name__ == "__main__":
    main()
