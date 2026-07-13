# BIDE - BASIC Integrated Development Environment

## Overview

BIDE (BASIC Integrated Development Environment) is an educational IDE designed for learning and teaching BASIC programming. It provides a simple, clean interface for writing, running, and debugging BASIC programs, making it ideal for beginners and educational environments.

## Features

### Core IDE Features
- **Syntax Highlighting**: Color-coded syntax for better code readability
- **Code Editor**: Enhanced text editor with line numbers and basic editing features
- **Project Management**: Create, open, and manage BASIC projects
- **File Operations**: New, Open, Save, Save As functionality
- **Execution Control**: Run and Stop code execution
- **Output Console**: Simple black console for program output
- **Layout Options**: Console can be positioned below or to the right of the code editor
- **Settings**: Customizable fonts, colors, and layout preferences

### Execution Modes
- **Normal Mode**: For code that doesn't require user input (runs synchronously)
- **Interactive Mode**: For code with INPUT statements (uses subprocess for proper input handling)
- **Stop Functionality**: Interrupt running programs (works best with interactive mode)

## BASIC Language Support

BIDE implements a comprehensive subset of BASIC suitable for educational purposes.

### Data Types

- **INTEGER**: Whole numbers (suffix: `%`)
- **SINGLE**: Single-precision floating-point numbers (suffix: `!`)
- **DOUBLE**: Double-precision floating-point numbers (suffix: `#`)
- **STRING**: Text strings (suffix: `$`)

### Variables and Constants

```basic
' Variable declarations (optional)
DIM name AS STRING
DIM age AS INTEGER
DIM score AS SINGLE

' Variable assignments
LET name$ = "John"
age% = 25
score! = 95.5

' Constants
CONST PI = 3.14159
```

### Control Structures

#### Conditional Statements
```basic
' Simple IF statement
IF age >= 18 THEN
    PRINT "Adult"
END IF

' IF-ELSE statement
IF score >= 90 THEN
    PRINT "Grade A"
ELSE
    PRINT "Grade B or lower"
END IF

' IF-ELSEIF-ELSE statement
IF score >= 90 THEN
    PRINT "Grade A"
ELSEIF score >= 80 THEN
    PRINT "Grade B"
ELSEIF score >= 70 THEN
    PRINT "Grade C"
ELSE
    PRINT "Grade F"
END IF

' SELECT CASE statement
SELECT CASE grade$
    CASE "A"
        PRINT "Excellent"
    CASE "B"
        PRINT "Good"
    CASE "C"
        PRINT "Average"
    CASE ELSE
        PRINT "Needs improvement"
END SELECT
```

#### Loops
```basic
' FOR loop
FOR i = 1 TO 10
    PRINT i
NEXT i

' FOR loop with STEP
FOR i = 10 TO 1 STEP -1
    PRINT i
NEXT i

' WHILE loop
WHILE x < 100
    x = x + 1
    PRINT x
WEND

' DO-LOOP structures
DO
    INPUT "Enter a number (0 to quit): ", num
LOOP UNTIL num = 0

DO WHILE x > 0
    x = x - 1
    PRINT x
LOOP
```

### Input/Output

```basic
' Output
PRINT "Hello, World!"
PRINT "Name: "; name$
PRINT "Age:", age

' Input
INPUT "Enter your name: ", name$
INPUT "Enter your age: ", age
```

### Arrays

```basic
' Array declaration
DIM numbers(10) AS INTEGER
DIM names(5) AS STRING

' Array usage
numbers(1) = 100
names(1) = "Alice"
PRINT numbers(1)
PRINT names(1)
```

### Subroutines and Functions

```basic
' Subroutine definition
SUB DisplayMessage(msg AS STRING)
    PRINT "Message: "; msg
END SUB

' Function definition
FUNCTION Square(x AS SINGLE) AS SINGLE
    Square = x * x
END FUNCTION

' Calling subroutines and functions
CALL DisplayMessage("Hello")
result = Square(5)
```

## Built-in Functions

### Mathematical Functions
- `ABS(x)` - Absolute value
- `SQR(x)` - Square root
- `SIN(x)`, `COS(x)`, `TAN(x)` - Trigonometric functions
- `ATN(x)` - Arctangent
- `EXP(x)` - Exponential function
- `LOG(x)` - Natural logarithm
- `INT(x)` - Integer part (truncate towards zero)
- `FIX(x)` - Fix (truncate towards zero)
- `SGN(x)` - Sign function (-1, 0, or 1)
- `RND` - Random number between 0 and 1

### String Functions
- `LEN(s$)` - Length of string
- `LEFT$(s$, n)` - Left n characters
- `RIGHT$(s$, n)` - Right n characters
- `MID$(s$, start [, length])` - Middle substring
- `CHR$(n)` - Character from ASCII code
- `ASC(s$)` - ASCII code of first character
- `STR$(n)` - Convert number to string
- `VAL(s$)` - Convert string to number
- `SPACE$(n)` - String of n spaces
- `STRING$(n, c)` - String of n copies of character c
- `LTRIM$(s$)` - Remove leading spaces
- `RTRIM$(s$)` - Remove trailing spaces
- `UCASE$(s$)` - Convert to uppercase
- `LCASE$(s$)` - Convert to lowercase
- `INSTR([start,] s1$, s2$)` - Find substring position

### Type Conversion Functions
- `CINT(x)` - Convert to integer (rounded)
- `CLNG(x)` - Convert to long integer
- `CSNG(x)` - Convert to single precision
- `CDBL(x)` - Convert to double precision

### System Functions
- `DATE$` - Current date (MM-DD-YYYY format)
- `TIME$` - Current time (HH:MM:SS format)
- `TIMER` - Seconds since midnight

## Operators

### Arithmetic Operators
- `+` Addition
- `-` Subtraction
- `*` Multiplication
- `/` Division
- `\` Integer division
- `^` Exponentiation
- `MOD` Modulus

### Comparison Operators
- `=` Equal to
- `<>` Not equal to
- `<` Less than
- `>` Greater than
- `<=` Less than or equal to
- `>=` Greater than or equal to

### Logical Operators
- `AND` Logical AND
- `OR` Logical OR
- `NOT` Logical NOT
- `XOR` Exclusive OR
- `EQV` Equivalence
- `IMP` Implication

## Keywords

### Program Structure
`SUB`, `FUNCTION`, `END`, `EXIT`, `RETURN`, `CALL`

### Variable Declaration
`DIM`, `LET`, `CONST`, `SHARED`, `STATIC`

### Data Types
`INTEGER`, `LONG`, `SINGLE`, `DOUBLE`, `STRING`, `AS`

### Control Flow
`IF`, `THEN`, `ELSE`, `ELSEIF`, `SELECT`, `CASE`, `FOR`, `TO`, `STEP`, `NEXT`, `WHILE`, `WEND`, `DO`, `LOOP`, `UNTIL`, `GOSUB`

### Input/Output
`PRINT`, `INPUT`, `DATA`, `READ`, `RESTORE`

### System Commands
`RANDOMIZE`, `SLEEP`, `SYSTEM`, `SHELL`

### Comments
`REM` - Remark (comment)

## Getting Started

### Installation
1. Clone or download the BIDE project
2. Create and activate a virtual environment:
   ```bash
   python3 -m venv .venv
   source .venv/bin/activate  # on Windows: .venv\Scripts\activate
   ```
3. Install dependencies:
   ```bash
   pip install -r requirements.txt        # PyQt6, needed to run the GUI
   pip install -r requirements-dev.txt    # pytest, only needed to run tests
   ```
4. Run `python bide.py` from the BIDE directory

The interpreter core (`basic_interpreter.core`, `basic_interpreter.cli`) has
no third-party dependencies - only the GUI needs PyQt6.

### Your First Program
1. Start BIDE
2. Type the following code:
```basic
PRINT "Hello, World!"
INPUT "What's your name? ", name$
PRINT "Hello, "; name$; "!"
```
3. Click "Run" or press F5
4. Enter your name when prompted

### Project Management
- **New Project**: File → New Project
- **Open Project**: File → Open Project
- **Save**: Ctrl+S or File → Save
- **Run Code**: F5 or Run → Run
- **Stop Execution**: Ctrl+C or Run → Stop

## Educational Use

BIDE is designed specifically for educational environments:

- **Beginner-Friendly**: Simple interface without overwhelming features
- **Clear Error Messages**: Helpful error reporting with line numbers
- **Interactive Input**: Proper handling of INPUT statements
- **Syntax Highlighting**: Visual feedback for code structure
- **Project Organization**: Helps students organize their work

## Example Programs

See the `BeginnerTurorial/` directory for sample BASIC programs demonstrating various language features and programming concepts.

## Limitations

### File I/O Limitations

**IMPORTANT**: BIDE does not support file I/O operations. 

#### Current File Operations:
BIDE only supports file operations through the IDE interface:
- **Opening source files**: File → Open (`.bas` files)
- **Saving source files**: File → Save / Save As
- **Project file management**: Through the project browser

#### Workarounds for Educational Use:
For teaching file concepts, consider:
1. **Use DATA statements** for simulating file data:
```basic
DATA "John", 25, "Engineer"
DATA "Mary", 30, "Teacher"
READ name$, age, job$
```

2. **Use arrays** to simulate file records:
```basic
DIM names$(10), ages(10)
names$(1) = "John": ages(1) = 25
names$(2) = "Mary": ages(2) = 30
```

3. **Focus on algorithms** rather than file I/O mechanics

### Other Limitations

- **Graphics commands** (LINE, CIRCLE, PSET, etc.) are not supported
- **Text positioning commands** (CLS, LOCATE, COLOR) are not supported
- **Advanced debugging features** (breakpoints, step-through) are not available
- **Complex data structures** beyond basic arrays are not supported
- **Networking operations** are not supported
- **System-level operations** are limited

## Keyboard Shortcuts

- **F5** - Run program
- **Ctrl+C** - Stop execution
- **Ctrl+N** - New file
- **Ctrl+O** - Open file
- **Ctrl+S** - Save file
- **Ctrl+Shift+S** - Save As
- **Ctrl+Q** - Quit application

## Error Handling

BIDE provides clear error messages with line numbers to help students debug their code:

- **Syntax Errors**: Detected during parsing with specific line information
- **Runtime Errors**: Caught during execution with descriptive messages
- **Type Errors**: Automatic type conversion where possible, errors for incompatible operations

## Tips for Educators

1. **Start Simple**: Begin with PRINT statements and basic arithmetic
2. **Use Comments**: Encourage students to use REM statements for documentation
3. **Interactive Programs**: Use INPUT statements to make programs engaging
4. **Structured Programming**: Teach SUB and FUNCTION usage for code organization
5. **Error Analysis**: Use error messages as teaching opportunities

## Common Programming Patterns

### Input Validation
```basic
DO
    INPUT "Enter a positive number: ", num
    IF num > 0 THEN EXIT DO
    PRINT "Please enter a positive number!"
LOOP
```

### Menu System
```basic
DO
    PRINT "1. Add numbers"
    PRINT "2. Multiply numbers"
    PRINT "3. Exit"
    INPUT "Choose option: ", choice

    SELECT CASE choice
        CASE 1
            GOSUB AddNumbers
        CASE 2
            GOSUB MultiplyNumbers
        CASE 3
            PRINT "Goodbye!"
            EXIT DO
        CASE ELSE
            PRINT "Invalid choice!"
    END SELECT
LOOP
```

### Array Processing
```basic
DIM scores(10) AS INTEGER
DIM total AS INTEGER

' Input scores
FOR i = 1 TO 10
    INPUT "Enter score " + STR$(i) + ": ", scores(i)
    total = total + scores(i)
NEXT i

' Calculate average
average = total / 10
PRINT "Average score: "; average
```

## Troubleshooting

### Common Issues

1. **"Variable not defined" error**: Make sure to declare variables with DIM or assign them before use
2. **"Type mismatch" error**: Check that string and numeric operations are compatible
3. **"Array subscript out of range"**: Verify array indices are within declared bounds
4. **Input freezing**: Use the Stop button if a program gets stuck waiting for input
5. **Unknown keyword errors**: If you see errors about unknown keywords, you may be trying to use commands from other BASIC dialects that aren't supported in BIDE's educational subset.

### Performance Tips

- Use appropriate data types (INTEGER for whole numbers, SINGLE for decimals)
- Avoid deeply nested loops when possible
- Use meaningful variable names for better code readability

## Version History

- **v1.0**: Initial release with core BASIC functionality
- **v1.1**: Added project management and improved error handling
- **v1.2**: Enhanced syntax highlighting and code editor features
- **v1.3**: Simplified console interface and improved input handling

## Contributing

BIDE is designed as an educational tool. Contributions that enhance its educational value are welcome:

- Bug fixes and stability improvements
- Additional example programs
- Documentation improvements
- Educational resource development

## License

BIDE is released under an educational license for use in academic and learning environments.

## Support

For educational support and questions about using BIDE in the classroom, please refer to the documentation or contact the development team.

---

*BIDE - Making BASIC programming accessible for education*
