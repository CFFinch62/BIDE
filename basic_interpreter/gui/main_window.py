import os
from PyQt6.QtWidgets import (QMainWindow, QWidget, QVBoxLayout, QHBoxLayout,
                           QTextEdit, QPushButton, QFileDialog, QSplitter,
                           QMenuBar, QMenu, QStatusBar, QDialog, QMessageBox,
                           QInputDialog, QLineEdit, QListWidget, QListWidgetItem,
                           QLabel, QApplication)
from PyQt6.QtCore import Qt, QProcess, QTimer
from PyQt6.QtGui import QFont, QAction, QKeySequence, QIcon

from ..core import Lexer, Parser, Interpreter, Variable
from .highlighter import BasicHighlighter
from .settings_dialog import SettingsManager, SettingsDialog
from .code_editor import EnhancedCodeEditor
from .project_manager import ProjectManager
from .file_browser import FileBrowserWidget


# Import SCAT integration from the BIDE root directory
import sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).parent.parent.parent))
from scat_integration import SCATAnalysisDialog

# Main Application Window
class BasicIDE(QMainWindow):
    def __init__(self):
        super().__init__()

        # Initialize settings manager
        self.settings_manager = SettingsManager()

        # Window properties
        self.setWindowTitle("BIDE - Basic Interpreted Development Environment")
        self.setGeometry(100, 100, 1200, 800)

        # Center the window on screen
        self._center_window()

        # Set window icon
        self.set_application_icon()

        # Current file path and project
        self.current_file = None
        self.current_project = None
        self.cwd = os.getcwd()

        # Create interpreter
        self.interpreter = Interpreter()
        self.interpreter.cwd = self.cwd

        # Interactive execution attributes
        self.process = None
        self.current_output = ""
        self.waiting_for_input = False
        self.last_output_time = 0

        # Execution state tracking
        self.is_running = False
        self.execution_mode = None  # 'normal' or 'interactive'

        # Timer for input detection
        self.input_detection_timer = QTimer()
        self.input_detection_timer.setSingleShot(True)
        self.input_detection_timer.timeout.connect(self.check_for_input_wait)

        # ANSI escape sequence pattern for cleaning output
        import re
        self.ansi_escape_pattern = re.compile(r'\x1B(?:[@-Z\\-_]|\[[0-?]*[ -/]*[@-~])')

        # Initialize project manager
        self.project_manager = ProjectManager()

        # Connect project manager signals
        self.project_manager.project_created.connect(self.on_project_created)
        self.project_manager.project_loaded.connect(self.on_project_loaded)
        self.project_manager.project_deleted.connect(self.on_project_deleted)

        # Initialize UI
        self.init_ui()

        # Load projects and apply initial settings
        self.refresh_projects()
        self.apply_settings()

    def set_application_icon(self):
        """Set the application icon from Bide.png"""
        # Try multiple possible locations for the icon
        possible_paths = [
            # From gui module directory, go up to root
            os.path.join(os.path.dirname(os.path.dirname(os.path.dirname(__file__))), "Bide.png"),
            # From current working directory
            os.path.join(os.getcwd(), "Bide.png"),
            # From the directory where the script is run
            "Bide.png"
        ]

        for icon_path in possible_paths:
            if os.path.exists(icon_path):
                try:
                    icon = QIcon(icon_path)
                    if not icon.isNull():
                        self.setWindowIcon(icon)
                        return icon_path
                except Exception as e:
                    print(f"Error loading icon from {icon_path}: {e}")
                    continue

        print("Warning: Could not find or load Bide.png icon")
        return None

    def get_icon_path(self):
        """Get the path to the Bide.png icon file"""
        possible_paths = [
            # From gui module directory, go up to root
            os.path.join(os.path.dirname(os.path.dirname(os.path.dirname(__file__))), "Bide.png"),
            # From current working directory
            os.path.join(os.getcwd(), "Bide.png"),
            # From the directory where the script is run
            "Bide.png"
        ]

        for icon_path in possible_paths:
            if os.path.exists(icon_path):
                return icon_path

        return None

    def init_ui(self):
        """Initialize the user interface"""
        # Central widget
        central_widget = QWidget()
        self.setCentralWidget(central_widget)

        # Main layout
        main_layout = QHBoxLayout(central_widget)

        # Create main horizontal splitter
        main_splitter = QSplitter(Qt.Orientation.Horizontal)

        # Left panel for project management
        left_panel = QWidget()
        left_panel.setStyleSheet("""
            QWidget {
                background-color: #000000;
                color: #FFFFFF;
            }
        """)
        left_layout = QVBoxLayout(left_panel)
        left_layout.setContentsMargins(5, 5, 5, 5)

        # Project browser section
        project_label = QLabel("Projects")
        project_label.setStyleSheet("""
            font-weight: bold;
            font-size: 12px;
            margin: 5px 0px;
            color: #FFFFFF;
            background-color: #000000;
        """)
        left_layout.addWidget(project_label)

        # Project list widget
        self.project_browser = QListWidget()
        self.project_browser.setMaximumHeight(150)
        self.project_browser.setStyleSheet("""
            QListWidget {
                background-color: #000000;
                color: #FFFFFF;
                border: 1px solid #333333;
                selection-background-color: #444444;
            }
            QListWidget::item {
                padding: 4px;
                border-bottom: 1px solid #222222;
            }
            QListWidget::item:selected {
                background-color: #444444;
                color: #FFFFFF;
            }
            QListWidget::item:hover {
                background-color: #333333;
            }
        """)
        self.project_browser.currentItemChanged.connect(self.on_project_selected)
        left_layout.addWidget(self.project_browser)

        # Project buttons
        project_buttons = QHBoxLayout()
        self.new_project_btn = QPushButton("New")
        self.delete_project_btn = QPushButton("Delete")

        # Style project buttons
        button_style = """
            QPushButton {
                background-color: #333333;
                color: #FFFFFF;
                border: 1px solid #555555;
                padding: 5px 10px;
                border-radius: 3px;
            }
            QPushButton:hover {
                background-color: #444444;
            }
            QPushButton:pressed {
                background-color: #222222;
            }
        """
        self.new_project_btn.setStyleSheet(button_style)
        self.delete_project_btn.setStyleSheet(button_style)

        self.new_project_btn.clicked.connect(self.create_new_project)
        self.delete_project_btn.clicked.connect(self.delete_project)

        project_buttons.addWidget(self.new_project_btn)
        project_buttons.addWidget(self.delete_project_btn)
        left_layout.addLayout(project_buttons)

        # File browser section
        file_label = QLabel("Files")
        file_label.setStyleSheet("""
            font-weight: bold;
            font-size: 12px;
            margin: 5px 0px;
            color: #FFFFFF;
            background-color: #000000;
        """)
        left_layout.addWidget(file_label)

        # File browser widget
        self.file_browser = FileBrowserWidget()
        # Apply black background styling to file browser
        self.file_browser.setStyleSheet("""
            QWidget {
                background-color: #000000;
                color: #FFFFFF;
            }
            QTreeView {
                background-color: #000000;
                color: #FFFFFF;
                border: 1px solid #333333;
                selection-background-color: #444444;
            }
            QTreeView::item {
                padding: 2px;
                border-bottom: 1px solid #111111;
            }
            QTreeView::item:selected {
                background-color: #444444;
                color: #FFFFFF;
            }
            QTreeView::item:hover {
                background-color: #333333;
            }
            QPushButton {
                background-color: #333333;
                color: #FFFFFF;
                border: 1px solid #555555;
                padding: 3px 8px;
                border-radius: 3px;
            }
            QPushButton:hover {
                background-color: #444444;
            }
            QPushButton:pressed {
                background-color: #222222;
            }
        """)
        self.file_browser.file_opened.connect(self.open_file_from_browser)
        self.file_browser.file_selected.connect(self.on_file_selected)
        left_layout.addWidget(self.file_browser)

        left_panel.setMinimumWidth(300)
        left_panel.setMaximumWidth(400)

        # Right panel for code editing
        right_panel = QWidget()
        right_layout = QVBoxLayout(right_panel)

        # Create vertical splitter for code editor and output
        self.splitter = QSplitter(Qt.Orientation.Vertical)

        # Code editor
        self.code_editor = EnhancedCodeEditor()
        self.code_editor.setLineWrapMode(QTextEdit.LineWrapMode.NoWrap)
        self.code_editor.setPlaceholderText("Enter your BASIC code here...")

        # Apply syntax highlighting
        self.highlighter = BasicHighlighter(self.code_editor.document())

        self.splitter.addWidget(self.code_editor)

        # Create output panel container
        output_panel = QWidget()
        output_layout = QVBoxLayout(output_panel)
        output_layout.setContentsMargins(0, 0, 0, 0)

        # Simple text console for output
        self.output_console = QTextEdit()
        self.output_console.setReadOnly(True)
        self.output_console.setFont(QFont("Courier New", 12))
        self.output_console.setStyleSheet("""
            QTextEdit {
                background-color: #000000;
                color: #FFFFFF;
                border: 1px solid #555555;
            }
        """)
        output_layout.addWidget(self.output_console)

        # Input section for interactive programs (hidden by default)
        self.input_widget = QWidget()
        self.input_widget.setStyleSheet("background-color: #2A2A2A; border: 1px solid #555555; padding: 5px;")
        self.input_widget.setVisible(False)  # Hidden by default

        input_layout = QHBoxLayout(self.input_widget)
        input_layout.setContentsMargins(5, 5, 5, 5)

        # Input prompt label
        input_prompt_label = QLabel("Input:")
        input_prompt_label.setStyleSheet("color: #FFFFFF; background-color: #333333; padding: 5px; border: none;")
        input_layout.addWidget(input_prompt_label)

        # Input field
        self.input_field = QLineEdit()
        self.input_field.setStyleSheet("""
            QLineEdit {
                background-color: #2D2D2D;
                color: #FFFFFF;
                border: 1px solid #555555;
                padding: 5px;
                font-family: 'Courier New', monospace;
                font-size: 12px;
            }
        """)
        self.input_field.returnPressed.connect(self.send_input)
        input_layout.addWidget(self.input_field)

        # Send input button
        self.send_input_button = QPushButton("Send")
        self.send_input_button.setStyleSheet("""
            QPushButton {
                background-color: #333333;
                color: #FFFFFF;
                border: 1px solid #555555;
                padding: 5px 10px;
                font-weight: bold;
            }
            QPushButton:hover {
                background-color: #444444;
            }
            QPushButton:pressed {
                background-color: #222222;
            }
        """)
        self.send_input_button.clicked.connect(self.send_input)
        input_layout.addWidget(self.send_input_button)

        output_layout.addWidget(self.input_widget)

        self.splitter.addWidget(output_panel)

        # Set initial sizes for the splitter (50% code editor, 50% output)
        self.splitter.setSizes([500, 500])

        right_layout.addWidget(self.splitter)

        # Button layout
        button_layout = QHBoxLayout()

        # Run button
        self.run_button = QPushButton("Run")
        self.run_button.clicked.connect(self.run_code)
        button_layout.addWidget(self.run_button)

        # Stop button
        self.stop_button = QPushButton("Stop")
        self.stop_button.clicked.connect(self.stop_code)
        self.stop_button.setEnabled(False)  # Disabled by default
        button_layout.addWidget(self.stop_button)

        # Clear output button
        self.clear_button = QPushButton("Clear Output")
        self.clear_button.clicked.connect(self.clear_output)
        button_layout.addWidget(self.clear_button)

        right_layout.addLayout(button_layout)

        # Add panels to main splitter
        main_splitter.addWidget(left_panel)
        main_splitter.addWidget(right_panel)

        # Set initial splitter sizes (25% left panel, 75% right panel)
        main_splitter.setSizes([300, 900])

        # Add main splitter to layout
        main_layout.addWidget(main_splitter)

        # Create menu bar
        self.create_menu_bar()

        # Create status bar
        self.status_bar = QStatusBar()
        self.setStatusBar(self.status_bar)
        self.status_bar.showMessage("Ready")

    def create_menu_bar(self):
        """Create the menu bar with all actions"""
        menu_bar = self.menuBar()

        # File menu
        file_menu = menu_bar.addMenu("&File")

        # New action
        new_action = QAction("&New", self)
        new_action.setShortcut(QKeySequence.StandardKey.New)
        new_action.triggered.connect(self.new_file)
        file_menu.addAction(new_action)

        # Open action
        open_action = QAction("&Open", self)
        open_action.setShortcut(QKeySequence.StandardKey.Open)
        open_action.triggered.connect(self.open_file)
        file_menu.addAction(open_action)

        # Save action
        save_action = QAction("&Save", self)
        save_action.setShortcut(QKeySequence.StandardKey.Save)
        save_action.triggered.connect(self.save_file)
        file_menu.addAction(save_action)

        # Save As action
        save_as_action = QAction("Save &As", self)
        save_as_action.setShortcut(QKeySequence.StandardKey.SaveAs)
        save_as_action.triggered.connect(self.save_file_as)
        file_menu.addAction(save_as_action)

        file_menu.addSeparator()

        # Project submenu
        project_menu = file_menu.addMenu("&Project")

        # New project action
        new_project_action = QAction("&New Project", self)
        new_project_action.setShortcut("Ctrl+Shift+N")
        new_project_action.triggered.connect(self.create_new_project)
        project_menu.addAction(new_project_action)

        project_menu.addSeparator()

        # Delete project action
        delete_project_action = QAction("&Delete Project", self)
        delete_project_action.triggered.connect(self.delete_project)
        project_menu.addAction(delete_project_action)

        file_menu.addSeparator()

        # Exit action
        exit_action = QAction("E&xit", self)
        exit_action.setShortcut(QKeySequence.StandardKey.Quit)
        exit_action.triggered.connect(self.close)
        file_menu.addAction(exit_action)

        # Edit menu
        edit_menu = menu_bar.addMenu("&Edit")

        # Undo action
        undo_action = QAction("&Undo", self)
        undo_action.setShortcut(QKeySequence.StandardKey.Undo)
        undo_action.triggered.connect(self.code_editor.undo)
        edit_menu.addAction(undo_action)

        # Redo action
        redo_action = QAction("&Redo", self)
        redo_action.setShortcut(QKeySequence.StandardKey.Redo)
        redo_action.triggered.connect(self.code_editor.redo)
        edit_menu.addAction(redo_action)

        edit_menu.addSeparator()

        # Cut action
        cut_action = QAction("Cu&t", self)
        cut_action.setShortcut(QKeySequence.StandardKey.Cut)
        cut_action.triggered.connect(self.code_editor.cut)
        edit_menu.addAction(cut_action)

        # Copy action
        copy_action = QAction("&Copy", self)
        copy_action.setShortcut(QKeySequence.StandardKey.Copy)
        copy_action.triggered.connect(self.code_editor.copy)
        edit_menu.addAction(copy_action)

        # Paste action
        paste_action = QAction("&Paste", self)
        paste_action.setShortcut(QKeySequence.StandardKey.Paste)
        paste_action.triggered.connect(self.code_editor.paste)
        edit_menu.addAction(paste_action)

        edit_menu.addSeparator()

        # Indent action
        indent_action = QAction("&Indent", self)
        indent_action.setShortcut("Tab")
        indent_action.triggered.connect(self.code_editor.indent_text)
        edit_menu.addAction(indent_action)

        # Dedent action
        dedent_action = QAction("&Dedent", self)
        dedent_action.setShortcut("Shift+Tab")
        dedent_action.triggered.connect(self.code_editor.dedent_text)
        edit_menu.addAction(dedent_action)

        edit_menu.addSeparator()

        # Find action
        find_action = QAction("&Find", self)
        find_action.setShortcut(QKeySequence.StandardKey.Find)
        find_action.triggered.connect(self.show_find)
        edit_menu.addAction(find_action)

        # Find and Replace action
        find_replace_action = QAction("Find && &Replace", self)
        find_replace_action.setShortcut("Ctrl+H")
        find_replace_action.triggered.connect(self.show_find_replace)
        edit_menu.addAction(find_replace_action)

        # Run menu
        run_menu = menu_bar.addMenu("&Run")

        # Run action
        run_action = QAction("&Run", self)
        run_action.setShortcut("F5")
        run_action.triggered.connect(self.run_code)
        run_menu.addAction(run_action)

        # Stop action
        self.stop_action = QAction("&Stop", self)
        self.stop_action.setShortcut("Ctrl+C")
        self.stop_action.triggered.connect(self.stop_code)
        self.stop_action.setEnabled(False)  # Disabled by default
        run_menu.addAction(self.stop_action)

        run_menu.addSeparator()

        # Clear output action
        clear_action = QAction("&Clear Output", self)
        clear_action.triggered.connect(self.clear_output)
        run_menu.addAction(clear_action)

        # Tools menu
        tools_menu = menu_bar.addMenu("&Tools")

        # SCAT Analysis action
        scat_analysis_action = QAction("Code &Analysis (SCAT)", self)
        scat_analysis_action.setShortcut("Ctrl+Shift+A")
        scat_analysis_action.triggered.connect(self.show_scat_analysis)
        tools_menu.addAction(scat_analysis_action)

        # View menu
        view_menu = menu_bar.addMenu("&View")

        # Output layout submenu
        layout_menu = view_menu.addMenu("Output &Layout")

        # Output below action
        self.output_below_action = QAction("Output &Below", self)
        self.output_below_action.setCheckable(True)
        self.output_below_action.setChecked(True)  # Default
        self.output_below_action.triggered.connect(self.set_output_below)
        layout_menu.addAction(self.output_below_action)

        # Output right action
        self.output_right_action = QAction("Output &Right", self)
        self.output_right_action.setCheckable(True)
        self.output_right_action.triggered.connect(self.set_output_right)
        layout_menu.addAction(self.output_right_action)

        # Settings menu
        settings_menu = menu_bar.addMenu("&Settings")

        # Preferences action
        preferences_action = QAction("&Preferences", self)
        preferences_action.setShortcut("Ctrl+,")
        preferences_action.triggered.connect(self.show_settings)
        settings_menu.addAction(preferences_action)

        # Help menu
        help_menu = menu_bar.addMenu("&Help")

        # About action
        about_action = QAction("&About", self)
        about_action.triggered.connect(self.show_about)
        help_menu.addAction(about_action)

    def new_file(self):
        """Create a new, empty file"""
        # Check if current file has unsaved changes
        if self.code_editor.document().isModified():
            reply = QMessageBox.question(
                self, "Unsaved Changes",
                "Do you want to save changes to the current file?",
                QMessageBox.StandardButton.Save | QMessageBox.StandardButton.Discard | QMessageBox.StandardButton.Cancel
            )

            if reply == QMessageBox.StandardButton.Save:
                self.save_file()
            elif reply == QMessageBox.StandardButton.Cancel:
                return

        # Clear the editor and reset the current file
        self.code_editor.clear()
        self.code_editor.document().setModified(False)
        self.current_file = None
        self.setWindowTitle("BASIC Interpreter")
        self.status_bar.showMessage("New file created")

    def open_file(self):
        """Open a file from disk"""
        # Check if current file has unsaved changes
        if self.code_editor.document().isModified():
            reply = QMessageBox.question(
                self, "Unsaved Changes",
                "Do you want to save changes to the current file?",
                QMessageBox.StandardButton.Save | QMessageBox.StandardButton.Discard | QMessageBox.StandardButton.Cancel
            )

            if reply == QMessageBox.StandardButton.Save:
                self.save_file()
            elif reply == QMessageBox.StandardButton.Cancel:
                return

        # Open file dialog
        file_path, _ = QFileDialog.getOpenFileName(
            self, "Open File", "", "BASIC Files (*.bas);;All Files (*)"
        )

        if file_path:
            try:
                with open(file_path, 'r') as file:
                    content = file.read()

                self.code_editor.setPlainText(content)
                self.current_file = file_path
                self.setWindowTitle(f"BASIC Interpreter - {os.path.basename(file_path)}")
                self.code_editor.document().setModified(False)
                self.status_bar.showMessage(f"Opened {file_path}")

                # Update current working directory
                self.cwd = os.path.dirname(file_path)
                self.interpreter.cwd = self.cwd

            except Exception as e:
                QMessageBox.critical(self, "Error", f"Error opening file: {str(e)}")

    def save_file(self):
        """Save the current file"""
        if self.current_file is None:
            return self.save_file_as()

        try:
            with open(self.current_file, 'w') as file:
                file.write(self.code_editor.toPlainText())

            self.code_editor.document().setModified(False)
            self.status_bar.showMessage(f"Saved {self.current_file}")
            return True

        except Exception as e:
            QMessageBox.critical(self, "Error", f"Error saving file: {str(e)}")
            return False

    def save_file_as(self):
        """Save the current file with a new name"""
        file_path, _ = QFileDialog.getSaveFileName(
            self, "Save File", "", "BASIC Files (*.bas);;All Files (*)"
        )

        if not file_path:
            return False

        self.current_file = file_path
        self.setWindowTitle(f"BASIC Interpreter - {os.path.basename(file_path)}")

        # Update current working directory
        self.cwd = os.path.dirname(file_path)
        self.interpreter.cwd = self.cwd

        return self.save_file()

    def run_code(self):
        """Run the current code in the editor"""
        # Don't allow running if already running
        if self.is_running:
            self.status_bar.showMessage("Code is already running. Use Stop button to interrupt.")
            return

        code = self.code_editor.toPlainText()

        if not code.strip():
            self.status_bar.showMessage("No code to run")
            return

        # Set execution state
        self.set_execution_state(True)

        # Check if code needs user input to determine execution mode
        if self._code_needs_input(code):
            self.execution_mode = 'interactive'
            self.run_interactive_code(code)
        else:
            self.execution_mode = 'normal'
            self.run_normal_code(code)

    def _code_needs_input(self, code_content):
        """Check if the BASIC code contains INPUT statements that would require user interaction."""
        import re

        # Remove comments and strings to avoid false positives
        # Remove REM comments
        code_without_comments = re.sub(r'REM.*$', '', code_content, flags=re.MULTILINE)

        # Remove string literals (both single and double quotes)
        code_without_strings = re.sub(r'["\'].*?["\']', '', code_without_comments, flags=re.DOTALL)

        # Look for INPUT statements
        # This regex looks for INPUT keyword followed by optional prompt and variable
        input_pattern = r'\bINPUT\b'

        # Check for INPUT statements in the cleaned code
        if re.search(input_pattern, code_without_strings, re.IGNORECASE):
            return True

        return False

    def run_normal_code(self, code):
        """Run code that doesn't require user input using the normal interpreter."""
        # Clear the output console
        self.output_console.clear()

        try:
            # Save the original input and output functions
            original_input = self.interpreter.input_func
            original_output = self.interpreter.output_func

            # Replace with our custom functions
            self.interpreter.output_func = self.handle_output
            self.interpreter.input_func = self.handle_input

            # Parse and execute the code
            lexer = Lexer(code)
            tokens = lexer.generate_tokens()

            parser = Parser(tokens)
            ast = parser.parse()

            self.interpreter.interpret(ast)

            self.status_bar.showMessage("Code executed successfully")

        except Exception as e:
            self.output_console.insertPlainText(f"Error: {str(e)}\n")
            self.status_bar.showMessage(f"Error executing code: {str(e)}")

        finally:
            # Restore original input and output functions
            if 'original_input' in locals():
                self.interpreter.input_func = original_input
            if 'original_output' in locals():
                self.interpreter.output_func = original_output

            # Reset execution state
            self.set_execution_state(False)

    def handle_output(self, text):
        """Handle output from the interpreter"""
        # Ensure text is a string
        text_str = str(text)
        # Write to the simple text console
        self.output_console.insertPlainText(text_str)

    def handle_input(self, prompt=""):
        """Handle input requests from the interpreter"""
        # Show the input dialog
        text, ok = QInputDialog.getText(
            self, "Input Required", prompt, QLineEdit.EchoMode.Normal
        )

        if ok:
            return text
        return ""

    def run_interactive_code(self, code):
        """Run code that requires user input using QProcess for interactive execution."""
        import tempfile
        import time

        # Clear the output console
        self.output_console.clear()

        # Initialize process if not already created
        if self.process is None:
            self.process = QProcess()
            self.process.readyReadStandardOutput.connect(self.read_process_output)
            self.process.readyReadStandardError.connect(self.read_process_error)
            self.process.finished.connect(self.on_process_finished)

        # Clear previous output and reset state
        self.current_output = ""
        self.waiting_for_input = False

        # Show input controls immediately for interactive code
        self.show_input_controls()
        self.waiting_for_input = True

        # Start timing for input detection
        self.last_output_time = time.time()

        # Create temporary file for execution
        try:
            with tempfile.NamedTemporaryFile(suffix='.bas', delete=False, mode='w', encoding='utf-8') as temp_file:
                temp_file.write(code)
                temp_file_path = temp_file.name

            # Start the BASIC interpreter process (we'll use Python to simulate BASIC execution)
            # For now, we'll create a Python script that simulates BASIC execution
            python_script = self._create_basic_simulation_script(code, temp_file_path)

            with tempfile.NamedTemporaryFile(suffix='.py', delete=False, mode='w', encoding='utf-8') as py_file:
                py_file.write(python_script)
                py_file_path = py_file.name

            # Start the Python process
            self.process.start("python3", [py_file_path])

            self.status_bar.showMessage("Running interactive code...")

        except Exception as e:
            self.output_console.insertPlainText(f"Error setting up interactive execution: {str(e)}\n")
            self.status_bar.showMessage(f"Error: {str(e)}")
            self.hide_input_controls()

    def _create_basic_simulation_script(self, basic_code, temp_file_path):
        """Create a Python script that simulates BASIC execution with proper input handling."""
        return f'''
import sys
import os
import time

# Add the BIDE path to sys.path so we can import the interpreter
sys.path.append('{os.path.dirname(os.path.dirname(os.path.dirname(__file__)))}')

try:
    from basic_interpreter.core import Lexer, Parser, Interpreter

    # Read the BASIC code
    with open('{temp_file_path}', 'r') as f:
        code = f.read()

    # Create interpreter with custom input/output functions
    interpreter = Interpreter()

    # Simulate console state for LOCATE and other commands
    class ConsoleSimulator:
        def __init__(self):
            self.cursor_row = 1
            self.cursor_col = 1
            self.fg_color = 7
            self.bg_color = 0

        def locate_cursor(self, row, col):
            self.cursor_row = row
            self.cursor_col = col
            # Use ANSI escape codes for positioning
            print(f"\\033[{{row}};{{col}}H", end="", flush=True)

        def clear_screen(self):
            # Use ANSI escape codes for clearing screen
            print("\\033[2J\\033[H", end="", flush=True)
            self.cursor_row = 1
            self.cursor_col = 1

        def set_colors(self, fg_color, bg_color):
            self.fg_color = fg_color
            self.bg_color = bg_color
            # Use ANSI escape codes for colors
            ansi_fg = 30 + (fg_color % 8)
            ansi_bg = 40 + (bg_color % 8)
            print(f"\\033[{{ansi_fg}};{{ansi_bg}}m", end="", flush=True)

        def get_cursor_position(self):
            return self.cursor_row, self.cursor_col

        def get_current_colors(self):
            return self.fg_color, self.bg_color

    # Create console simulator and attach to interpreter
    console_sim = ConsoleSimulator()
    interpreter.console_widget = console_sim

    def custom_output(text):
        print(str(text), end="", flush=True)

    def custom_input(prompt=""):
        if prompt:
            print(prompt, end="", flush=True)
        return input()

    interpreter.output_func = custom_output
    interpreter.input_func = custom_input

    # Parse and execute the code
    lexer = Lexer(code)
    tokens = lexer.generate_tokens()

    parser = Parser(tokens)
    ast = parser.parse()

    interpreter.interpret(ast)

except Exception as e:
    print(f"Error: {{str(e)}}", flush=True)
    sys.exit(1)
finally:
    # Clean up temp file
    try:
        os.unlink('{temp_file_path}')
    except:
        pass
'''

    def read_process_output(self):
        """Read and process standard output from the running process."""
        import time

        data = self.process.readAllStandardOutput()
        text = bytes(data).decode('utf-8', errors='replace')

        # Don't clean ANSI escape sequences yet - we need to process them
        raw_text = text

        # Add to current output
        self.current_output += text

        # Update last output time
        self.last_output_time = time.time()

        # Process the output with ANSI escape sequence handling
        self.process_console_output(raw_text)

        # Check if this looks like an input prompt (use cleaned text for this)
        clean_text = self.ansi_escape_pattern.sub('', text)
        if self.is_input_prompt(clean_text):
            self.show_input_controls()
            self.waiting_for_input = True
        else:
            # Start timer to check for input wait after 1 second of no output
            self.input_detection_timer.start(1000)

    def process_console_output(self, text):
        """Process console output - simplified for basic text console."""
        # Remove ANSI escape sequences and just display the text
        import re
        clean_text = re.sub(r'\033\[[0-9;]*[mHJ]', '', text)
        self.output_console.insertPlainText(clean_text)



    def read_process_error(self):
        """Read and process standard error from the running process."""
        data = self.process.readAllStandardError()
        text = bytes(data).decode('utf-8', errors='replace')

        # Clean ANSI escape sequences
        clean_text = self.ansi_escape_pattern.sub('', text)

        # Add to current output
        self.current_output += clean_text

        # Display error output
        for line in clean_text.splitlines():
            if line.strip():
                self.output_console.insertPlainText(f"Error: {line}\n")

    def on_process_finished(self, exit_code, exit_status):
        """Handle process completion."""
        self.hide_input_controls()
        self.waiting_for_input = False

        if exit_code == 0:
            self.status_bar.showMessage("Code executed successfully")
        else:
            self.status_bar.showMessage(f"Process finished with exit code: {exit_code}")

        # Reset execution state
        self.set_execution_state(False)

    def is_input_prompt(self, text):
        """Check if the text looks like an input prompt."""
        # Look for common input prompt patterns
        prompt_patterns = [
            r'\?\s*$',  # Question mark at end
            r':\s*$',   # Colon at end
            r'>\s*$',   # Greater than at end
        ]

        import re
        for pattern in prompt_patterns:
            if re.search(pattern, text.strip()):
                return True
        return False

    def check_for_input_wait(self):
        """Check if the process might be waiting for input based on timing."""
        import time

        # Only check if process is still running and we're not already waiting for input
        if (self.process and
            self.process.state() == QProcess.ProcessState.Running and
            not self.waiting_for_input):

            # If it's been more than 1 second since last output, assume waiting for input
            current_time = time.time()
            if current_time - self.last_output_time >= 1.0:
                self.show_input_controls()
                self.waiting_for_input = True

    def show_input_controls(self):
        """Show the input controls for user interaction."""
        self.input_widget.setVisible(True)
        self.input_field.setFocus()

    def hide_input_controls(self):
        """Hide the input controls."""
        self.input_widget.setVisible(False)
        self.waiting_for_input = False

    def send_input(self):
        """Send user input to the running process."""
        if self.process and self.process.state() == QProcess.ProcessState.Running:
            user_input = self.input_field.text()

            # Display the input in the output console
            self.output_console.insertPlainText(f"> {user_input}\n")

            # Send to process
            self.process.write((user_input + "\n").encode('utf-8'))

            # Clear input field
            self.input_field.clear()

            # Hide input controls temporarily
            self.waiting_for_input = False

    def stop_code(self):
        """Stop the currently running code"""
        if not self.is_running:
            return

        if self.execution_mode == 'interactive' and self.process:
            # Terminate the interactive process
            self.process.kill()
            self.process.waitForFinished(3000)  # Wait up to 3 seconds
            self.hide_input_controls()
            self.status_bar.showMessage("Code execution stopped")
        elif self.execution_mode == 'normal':
            # Normal execution runs synchronously and can't be stopped easily
            # But we can reset the interpreter state
            self.interpreter = Interpreter()
            self.interpreter.cwd = self.cwd
            self.status_bar.showMessage("Code execution stopped (interpreter reset)")

        # Reset execution state
        self.set_execution_state(False)

    def clear_output(self):
        """Clear the output console"""
        self.output_console.clear()
        self.status_bar.showMessage("Output cleared")

    def set_execution_state(self, running):
        """Set the execution state and update UI accordingly"""
        self.is_running = running

        # Update button states
        self.run_button.setEnabled(not running)
        self.stop_button.setEnabled(running)
        self.stop_action.setEnabled(running)

        # Update status
        if running:
            self.status_bar.showMessage("Running...")
        else:
            self.execution_mode = None



    def set_output_below(self):
        """Set output console below the code editor"""
        if not self.output_below_action.isChecked():
            return

        # Uncheck the other option
        self.output_right_action.setChecked(False)

        # Change splitter orientation to vertical (output below)
        self.splitter.setOrientation(Qt.Orientation.Vertical)

        # Adjust sizes for vertical layout (50% code, 50% output)
        self.splitter.setSizes([500, 500])

        # Save preference
        self.settings_manager.set_layout_preference("below")

        self.status_bar.showMessage("Output moved below code editor")

    def set_output_right(self):
        """Set output console to the right of the code editor"""
        if not self.output_right_action.isChecked():
            return

        # Uncheck the other option
        self.output_below_action.setChecked(False)

        # Change splitter orientation to horizontal (output right)
        self.splitter.setOrientation(Qt.Orientation.Horizontal)

        # Adjust sizes for horizontal layout (50% code, 50% output)
        self.splitter.setSizes([500, 500])

        # Save preference
        self.settings_manager.set_layout_preference("right")

        self.status_bar.showMessage("Output moved to right of code editor")

    def show_about(self):
        """Show the about dialog"""
        about_dialog = QMessageBox(self)
        about_dialog.setWindowTitle("About BIDE")
        about_dialog.setText(
            "BIDE - Basic Interpreted Development Environment\n\n"
            "A comprehensive IDE for writing and executing QBasic/QB64 compatible code.\n\n"
            "Features:\n"
            "• Syntax highlighting\n"
            "• Real-time code execution\n"
            "• Customizable layout and appearance\n"
            "• Full BASIC language support\n\n"
            "(c) 2025 Chuck Finch - Fragillidae Software"
        )

        # Set the icon for the about dialog
        icon_path = self.get_icon_path()
        if icon_path:
            about_dialog.setIconPixmap(QIcon(icon_path).pixmap(64, 64))

        about_dialog.exec()

    def show_settings(self):
        """Show the settings dialog"""
        dialog = SettingsDialog(self.settings_manager, self)
        if dialog.exec() == QDialog.DialogCode.Accepted:
            self.apply_settings()
            self.status_bar.showMessage("Settings updated")

    def show_find(self):
        """Show the find functionality"""
        self.code_editor.show_search()
        self.status_bar.showMessage("Find mode activated")

    def show_find_replace(self):
        """Show the find and replace functionality"""
        self.code_editor.show_search()
        self.status_bar.showMessage("Find and replace mode activated")

    def apply_settings(self):
        """Apply current settings to the UI components"""
        # Get settings
        editor_settings = self.settings_manager.get_editor_settings()
        output_settings = self.settings_manager.get_output_settings()
        layout_preference = self.settings_manager.get_layout_preference()

        # Apply editor settings
        editor_font = QFont(editor_settings["font_family"], editor_settings["font_size"])
        self.code_editor.setFont(editor_font)
        editor_style = f"""
            background-color: {editor_settings["background_color"]};
            color: {editor_settings["text_color"]};
        """
        self.code_editor.setStyleSheet(editor_style)

        # Apply output console settings
        output_font = QFont(output_settings["font_family"], output_settings["font_size"])
        self.output_console.setFont(output_font)

        # Apply background color to the console
        output_style = f"""
            QTextEdit {{
                background-color: {output_settings["background_color"]};
                color: #FFFFFF;
                border: 1px solid #555555;
            }}
        """
        self.output_console.setStyleSheet(output_style)

        # Apply layout preference
        if layout_preference == "right":
            self.output_right_action.setChecked(True)
            self.output_below_action.setChecked(False)
            self.splitter.setOrientation(Qt.Orientation.Horizontal)
            self.splitter.setSizes([500, 500])
        else:  # "below" is default
            self.output_below_action.setChecked(True)
            self.output_right_action.setChecked(False)
            self.splitter.setOrientation(Qt.Orientation.Vertical)
            self.splitter.setSizes([500, 500])

    # Project Management Methods
    def refresh_projects(self):
        """Refresh the project list"""
        self.project_browser.clear()
        projects = self.project_manager.get_projects()

        for project in projects:
            item = QListWidgetItem(project)
            self.project_browser.addItem(item)

        # Restore current project selection if possible
        if self.current_project:
            for i in range(self.project_browser.count()):
                if self.project_browser.item(i).text() == self.current_project:
                    self.project_browser.setCurrentRow(i)
                    break
        elif projects:
            # If no current project is set but projects exist, select the first one
            self.project_browser.setCurrentRow(0)

    def on_project_selected(self, current, previous):
        """Handle project selection in the project browser"""
        if current is None:
            return

        # Get the selected project name
        project_name = current.text()
        self.current_project = project_name

        # Update status bar
        self.status_bar.showMessage(f"Project: {project_name}")

        # Set the root path for the file browser to the selected project directory
        # Get the absolute project path from the project manager
        project_path = str(self.project_manager.projects_dir / project_name)
        self.file_browser.set_root_path(project_path)

        # Update interpreter working directory
        self.cwd = project_path
        self.interpreter.cwd = self.cwd

    def create_new_project(self):
        """Create a new project folder"""
        # Get project name from user
        name, ok = QInputDialog.getText(
            self,
            "New Project",
            "Enter project name:",
            QLineEdit.EchoMode.Normal
        )

        if not ok or not name:
            return

        try:
            # Create project using project manager
            project_path = self.project_manager.create_project(name)

            # Refresh project list
            self.refresh_projects()

            # Select the new project
            for i in range(self.project_browser.count()):
                if self.project_browser.item(i).text() == name:
                    self.project_browser.setCurrentRow(i)
                    break

            self.status_bar.showMessage(f"Created project: {name}")

        except Exception as e:
            QMessageBox.critical(self, "Error", f"Failed to create project: {str(e)}")

    def delete_project(self):
        """Delete the selected project"""
        current_item = self.project_browser.currentItem()
        if not current_item:
            QMessageBox.warning(self, "Warning", "Please select a project to delete")
            return

        project_name = current_item.text()

        # Validate project name
        if not project_name or not project_name.strip():
            QMessageBox.warning(self, "Warning", "Invalid project name")
            return

        project_name = project_name.strip()

        # Confirm deletion
        reply = QMessageBox.question(
            self, "Confirm Deletion",
            f"Are you sure you want to delete the project '{project_name}'?\n"
            "This action cannot be undone.",
            QMessageBox.StandardButton.Yes | QMessageBox.StandardButton.No
        )

        if reply != QMessageBox.StandardButton.Yes:
            return

        try:
            # Delete project using project manager
            self.project_manager.delete_project(project_name)

            # Clear current project if it was deleted
            if self.current_project == project_name:
                self.current_project = None
                self.file_browser.set_root_path("")

            # Refresh project list
            self.refresh_projects()

            self.status_bar.showMessage(f"Deleted project: {project_name}")

        except Exception as e:
            QMessageBox.critical(self, "Error", f"Failed to delete project: {str(e)}")

    def on_project_created(self, project_name):
        """Handle project created signal"""
        self.status_bar.showMessage(f"Project '{project_name}' created successfully")

    def on_project_loaded(self, project_name):
        """Handle project loaded signal"""
        self.status_bar.showMessage(f"Project '{project_name}' loaded")

    def on_project_deleted(self, project_name):
        """Handle project deleted signal"""
        self.status_bar.showMessage(f"Project '{project_name}' deleted")

    def open_file_from_browser(self, file_path):
        """Open a file selected from the file browser"""
        try:
            with open(file_path, 'r') as file:
                content = file.read()

            self.code_editor.setPlainText(content)
            self.current_file = file_path
            self.setWindowTitle(f"BIDE - {os.path.basename(file_path)}")
            self.code_editor.document().setModified(False)
            self.status_bar.showMessage(f"Opened {file_path}")

            # Update current working directory
            self.cwd = os.path.dirname(file_path)
            self.interpreter.cwd = self.cwd

        except Exception as e:
            QMessageBox.critical(self, "Error", f"Error opening file: {str(e)}")

    def on_file_selected(self, file_path):
        """Handle file selection in the file browser"""
        self.status_bar.showMessage(f"Selected: {os.path.basename(file_path)}")

    def show_scat_analysis(self):
        """Show the SCAT analysis dialog."""
        # Get current code from the editor
        code = self.code_editor.toPlainText().strip()

        if not code:
            QMessageBox.information(self, "No Code", "Please enter some code to analyze")
            return

        # Create and show the SCAT analysis dialog
        dialog = SCATAnalysisDialog(self, code, "basic")
        dialog.show()  # Use show() instead of exec() for non-modal dialog

    def _center_window(self):
        """Center the window on the screen"""
        # Get the screen geometry
        screen = QApplication.primaryScreen().geometry()

        # Get the window geometry
        window_geometry = self.frameGeometry()

        # Calculate center point
        center_point = screen.center()

        # Move window to center
        window_geometry.moveCenter(center_point)
        self.move(window_geometry.topLeft())
