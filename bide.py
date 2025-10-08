
#!/usr/bin/env python3
"""
Main entry point for the BASIC Interpreter IDE.
"""

import sys
from PyQt6.QtWidgets import QApplication
from basic_interpreter.gui import BasicIDE

def main():
    """Main function to start the application."""
    app = QApplication(sys.argv)
    window = BasicIDE()
    window.show()
    sys.exit(app.exec())

if __name__ == "__main__":
    main()
