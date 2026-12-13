# BASIC Syntax Reference - BIDE Curriculum

## Overview
This cheatsheet provides a quick reference for BASIC syntax used in the BIDE curriculum. This educational BASIC dialect focuses on learning programming fundamentals with clear, readable syntax.

## Basic Structure

### Program Structure
```basic
REM Program Name
REM Description of what the program does

' Variable declarations
' Main program logic

END
```

### Comments
```basic
REM This is a comment
' This is also a comment
```

## Variables and Data Types

### Variable Declaration
```basic
DIM variableName AS dataType
```

### Common Data Types
- `INTEGER` - Whole numbers (-32768 to 32767)
- `LONG` - Large whole numbers
- `SINGLE` - Decimal numbers (single precision)
- `DOUBLE` - Decimal numbers (double precision)
- `STRING` - Text
- `BOOLEAN` - True/False

### Variable Assignment
```basic
variableName = value
```

### Implicit Declaration
```basic
number = 42          ' Integer
price = 19.99        ' Single
name$ = "John"       ' String (note the $ suffix)
flag = TRUE          ' Boolean
```

## Input and Output

### Input
```basic
INPUT "Enter a number: ", number
INPUT number         ' Simple input
```

### Output
```basic
PRINT "Hello, World!"
PRINT "The result is: "; result
PRINT number, name$, price
```

### Formatted Output
```basic
PRINT USING "##.##"; price
PRINT USING "Name: @@@@@"; name$
```

## Control Structures

### If Statements
```basic
IF condition THEN
    ' statements
END IF
```

### If-Else Statements
```basic
IF condition THEN
    ' statements
ELSE
    ' statements
END IF
```

### If-Else If-Else
```basic
IF condition1 THEN
    ' statements
ELSEIF condition2 THEN
    ' statements
ELSE
    ' statements
END IF
```

### Select Case Statements
```basic
SELECT CASE variable
    CASE value1
        ' statements
    CASE value2
        ' statements
    CASE ELSE
        ' statements
END SELECT
```

## Loops

### For Loops
```basic
FOR counter = start TO end STEP increment
    ' statements
NEXT counter
```

### While Loops
```basic
WHILE condition
    ' statements
WEND
```

### Do-While Loops
```basic
DO WHILE condition
    ' statements
LOOP
```

### Do-Until Loops
```basic
DO UNTIL condition
    ' statements
LOOP
```

## Arrays

### Array Declaration
```basic
DIM numbers(10) AS INTEGER
DIM names(5, 10) AS STRING    ' 2D array
```

### Array Access
```basic
numbers(1) = 42
value = numbers(index)
```

### Dynamic Arrays
```basic
DIM dynamicArray() AS INTEGER
REDIM dynamicArray(size)
```

## Functions and Subroutines

### Function Definition
```basic
FUNCTION functionName(parameter1, parameter2) AS dataType
    ' statements
    functionName = returnValue
END FUNCTION
```

### Subroutine Definition
```basic
SUB subroutineName(parameter1, parameter2)
    ' statements
END SUB
```

### Function/Subroutine Call
```basic
result = functionName(arg1, arg2)
CALL subroutineName(arg1, arg2)
```

## String Operations

### String Length
```basic
length = LEN(stringVariable)
```

### String Concatenation
```basic
fullName = firstName + " " + lastName
```

### String Functions
```basic
leftPart = LEFT$(string, length)
rightPart = RIGHT$(string, length)
middlePart = MID$(string, start, length)
upperCase = UCASE$(string)
lowerCase = LCASE$(string)
```

### String Comparison
```basic
IF string1 = string2 THEN
    ' strings are equal
END IF

IF string1 < string2 THEN
    ' string1 comes before string2
END IF
```

## Mathematical Operations

### Basic Operators
- `+` Addition
- `-` Subtraction
- `*` Multiplication
- `/` Division
- `\` Integer division
- `MOD` Modulo (remainder)
- `^` Exponentiation

### Mathematical Functions
```basic
result = ABS(number)          ' Absolute value
result = SQR(number)          ' Square root
result = INT(number)          ' Integer part
result = ROUND(number, places) ' Round to decimal places
result = RND                  ' Random number (0-1)
result = RND * range + min    ' Random number in range
```

### Trigonometric Functions
```basic
result = SIN(angle)           ' Sine
result = COS(angle)           ' Cosine
result = TAN(angle)           ' Tangent
result = ATN(number)          ' Arctangent
```

## Logical Operators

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
- `XOR` Logical XOR

## File Operations

### File Reading
```basic
OPEN "filename.txt" FOR INPUT AS #1
INPUT #1, data
CLOSE #1
```

### File Writing
```basic
OPEN "filename.txt" FOR OUTPUT AS #1
PRINT #1, data
CLOSE #1
```

### File Appending
```basic
OPEN "filename.txt" FOR APPEND AS #1
PRINT #1, data
CLOSE #1
```

## Error Handling

### On Error Statement
```basic
ON ERROR GOTO errorHandler

' Main program code

errorHandler:
    PRINT "An error occurred: "; ERR
    RESUME NEXT
```

## Common Patterns

### Input Validation
```basic
DO
    INPUT "Enter a positive number: ", number
LOOP UNTIL number > 0
```

### Array Traversal
```basic
FOR i = 1 TO UBOUND(array)
    ' Process array(i)
NEXT i
```

### Finding Maximum/Minimum
```basic
maxValue = array(1)
FOR i = 2 TO UBOUND(array)
    IF array(i) > maxValue THEN
        maxValue = array(i)
    END IF
NEXT i
```

### Menu System
```basic
DO
    PRINT "1. Option One"
    PRINT "2. Option Two"
    PRINT "3. Exit"
    INPUT "Enter choice: ", choice
    
    SELECT CASE choice
        CASE 1
            ' Handle option 1
        CASE 2
            ' Handle option 2
        CASE 3
            EXIT DO
        CASE ELSE
            PRINT "Invalid choice"
    END SELECT
LOOP
```

## Best Practices

1. **Use meaningful variable names**
2. **Add comments to explain complex logic**
3. **Validate all user inputs**
4. **Use appropriate data types**
5. **Handle errors gracefully**
6. **Keep functions and subroutines focused**
7. **Use consistent indentation**
8. **Test with different inputs**

## Common Mistakes to Avoid

1. **Forgetting END statements** (IF, FOR, WHILE, etc.)
2. **Array index out of bounds**
3. **Infinite loops**
4. **Not initializing variables**
5. **String vs numeric comparisons**
6. **Missing parentheses in expressions**
7. **Not closing files**

## Conversion from Pseudocode

### Pseudocode to BASIC
```pseudocode
IF number > 0 THEN
    OUTPUT "Positive"
ELSE
    OUTPUT "Negative"
END IF
```

Becomes:
```basic
IF number > 0 THEN
    PRINT "Positive"
ELSE
    PRINT "Negative"
END IF
```

### Assignment Conversion
```pseudocode
result ← value1 + value2
```

Becomes:
```basic
result = value1 + value2
```

### Loop Conversion
```pseudocode
FOR i ← 1 TO 10
    OUTPUT i
NEXT i
```

Becomes:
```basic
FOR i = 1 TO 10
    PRINT i
NEXT i
```

---

© 2025 Chuck Finch - Fragillidae Software 