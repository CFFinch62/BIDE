"""
BASIC Interpreter - A Python-based interpreter for QBasic/QB64 compatible BASIC.

This package provides functionality for parsing and executing BASIC code,
as well as a graphical IDE for writing and running BASIC programs.
"""

__version__ = "1.0.0"
__author__ = "Chuck Finch - Fragillidae Software"

from .core import *

try:
    from .gui import *
except Exception as exc:  # pragma: no cover - depends on optional GUI dependencies
    GUI_IMPORT_ERROR = exc
else:
    GUI_IMPORT_ERROR = None

__all__ = [name for name in globals() if not name.startswith('_')]
