from PyQt6.QtGui import QSyntaxHighlighter, QTextCharFormat, QFont, QColor
from PyQt6.QtCore import QRegularExpression

# Syntax Highlighter for the BASIC code editor
class BasicHighlighter(QSyntaxHighlighter):
    def __init__(self, parent=None):
        super().__init__(parent)
        
        self.highlighting_rules = []
        
        # Define formats for different syntax elements
        keyword_format = QTextCharFormat()
        keyword_format.setForeground(QColor("#569CD6"))  # Blue for keywords
        keyword_format.setFontWeight(QFont.Weight.Bold)
        
        function_format = QTextCharFormat()
        function_format.setForeground(QColor("#C586C0"))  # Purple for built-in functions
        
        builtin_format = QTextCharFormat()
        builtin_format.setForeground(QColor("#4EC9B0"))  # Teal for built-in procedures
        
        type_format = QTextCharFormat()
        type_format.setForeground(QColor("#4EC9B0"))  # Teal for types
        
        operator_format = QTextCharFormat()
        operator_format.setForeground(QColor("#D4D4D4"))  # Light gray for operators
        
        number_format = QTextCharFormat()
        number_format.setForeground(QColor("#B5CEA8"))  # Green for numbers
        
        string_format = QTextCharFormat()
        string_format.setForeground(QColor("#CE9178"))  # Orange for strings
        
        comment_format = QTextCharFormat()
        comment_format.setForeground(QColor("#6A9955"))  # Dark green for comments
        
        label_format = QTextCharFormat()
        label_format.setForeground(QColor("#DCDCAA"))  # Yellow for labels
        
        # Basic language keywords (Educational BASIC subset)
        # Graphics keywords removed: LINE, CIRCLE, PSET, DRAW, PAINT, VIEW, WINDOW
        # File I/O keywords removed: OPEN, CLOSE, GET, PUT
        keywords = [
            'AND', 'AS', 'BEEP', 'CALL', 'CASE', 'CHDIR', 'CONST',
            'DATA', 'DECLARE', 'DEF', 'DEFINT', 'DEFLNG', 'DEFSNG', 'DEFDBL', 'DEFSTR',
            'DIM', 'DO', 'ELSE', 'ELSEIF', 'END', 'EXIT', 'FOR', 'FUNCTION', 'GOTO',
            'GOSUB', 'IF', 'INPUT', 'KILL', 'LET', 'LOOP', 'LPRINT',
            'MKDIR', 'MOD', 'NAME', 'NEXT', 'NOT', 'ON', 'OPTION', 'OR',
            'PLAY', 'PRINT', 'RANDOMIZE', 'READ', 'REM', 'RESTORE',
            'RESUME', 'RETURN', 'RMDIR', 'SELECT', 'SHARED', 'SHELL', 'SLEEP',
            'SOUND', 'STATIC', 'STEP', 'STOP', 'SUB', 'SWAP', 'SYSTEM', 'THEN', 'TO',
            'TYPE', 'UNTIL', 'USING', 'WEND', 'WHILE', 'WIDTH', 'WRITE',
            'XOR'
        ]
        
        # Add keyword rules
        for word in keywords:
            pattern = f'\\b{word}\\b'
            regex = QRegularExpression(pattern)
            regex.setPatternOptions(QRegularExpression.PatternOption.CaseInsensitiveOption)
            self.highlighting_rules.append((regex, keyword_format))
            
        # Built-in functions
        functions = [
            'ABS', 'ASC', 'ATN', 'CDBL', 'CHR\\$', 'CINT', 'CLNG', 'COS', 'CSNG',
            'CSRLIN', 'CVD', 'CVI', 'CVL', 'CVS', 'DATE\\$', 'ENVIRON\\$', 'EOF',
            'EXP', 'FILEATTR', 'FIX', 'FREEFILE', 'HEX\\$', 'INKEY\\$', 'INP', 'INPUT\\$',
            'INSTR', 'INT', 'LEFT\\$', 'LEN', 'LOC', 'LOF', 'LOG', 'LPOS', 'LTRIM\\$',
            'MID\\$', 'MKD\\$', 'MKI\\$', 'MKL\\$', 'MKS\\$', 'OCT\\$', 'POS', 'RIGHT\\$',
            'RND', 'RTRIM\\$', 'SGN', 'SIN', 'SPACE\\$', 'SPC', 'SQR', 'STR\\$',
            'STRING\\$', 'TAB', 'TAN', 'TIME\\$', 'TIMER', 'UCASE\\$', 'VAL', 'VARPTR'
        ]
        
        # Add function rules
        for func in functions:
            pattern = f'\\b{func}\\b'
            regex = QRegularExpression(pattern)
            regex.setPatternOptions(QRegularExpression.PatternOption.CaseInsensitiveOption)
            self.highlighting_rules.append((regex, function_format))
            
        # Data types
        types = ['INTEGER', 'LONG', 'SINGLE', 'DOUBLE', 'STRING']
        for typ in types:
            pattern = f'\\b{typ}\\b'
            regex = QRegularExpression(pattern)
            regex.setPatternOptions(QRegularExpression.PatternOption.CaseInsensitiveOption)
            self.highlighting_rules.append((regex, type_format))
        
        # Number rule - matches integers and floating point numbers
        self.highlighting_rules.append((QRegularExpression(r'\b[0-9]+(\.[0-9]+)?\b'), number_format))
        
        # String rule - match double-quoted strings
        self.highlighting_rules.append((QRegularExpression(r'"[^"\\]*(\\.[^"\\]*)*"'), string_format))
        
        # Single-quoted strings (QB64 extension)
        self.highlighting_rules.append((QRegularExpression(r"'[^'\n]*'"), string_format))
        
        # Comment rule - REM or single quote at start of line
        rem_regex = QRegularExpression(r'^\s*REM\s.*$')
        rem_regex.setPatternOptions(QRegularExpression.PatternOption.CaseInsensitiveOption)
        self.highlighting_rules.append((rem_regex, comment_format))
        self.highlighting_rules.append((QRegularExpression(r"^\s*'.*$"), comment_format))
        
        # Operator rules
        operators = [
            '\\+', '-', '\\*', '/', '\\\\', '\\^', '=', '<>', '<', '>', '<=', '>='
        ]
        for op in operators:
            self.highlighting_rules.append((QRegularExpression(op), operator_format))
            
        # Line number/label format - numbers at the start of a line
        self.highlighting_rules.append((QRegularExpression(r'^\s*\d+\s'), label_format))
        
        # Label format - identifiers followed by a colon
        self.highlighting_rules.append((QRegularExpression(r'\b[A-Za-z][A-Za-z0-9_]*:'), label_format))
        
    def highlightBlock(self, text):
        """Apply syntax highlighting to the given block of text"""
        for pattern, format in self.highlighting_rules:
            expression = pattern
            match = expression.match(text)
            while match.hasMatch():
                start = match.capturedStart()
                length = match.capturedLength()
                self.setFormat(start, length, format)
                match = expression.match(text, start + length)
