# Pseudocode to BASIC Translation Guide

## Overview
This guide helps students translate algorithms from Cambridge 9618 pseudocode (learned in PsIDE) to BASIC programming syntax (used in BIDE). Understanding this translation process is crucial for applying algorithmic thinking to concrete programming.

## Basic Translation Patterns

### Program Structure

**Pseudocode:**
```
PROGRAM ProgramName
    // Variable declarations
    // Main algorithm
END PROGRAM
```

**BASIC:**
```basic
REM ProgramName
REM Description of what the program does

' Variable declarations
' Main algorithm

END
```

### Comments

**Pseudocode:**
```
// Single line comment
/* Multi-line comment */
```

**BASIC:**
```basic
REM Single line comment
' Also a single line comment
```

## Variable Declarations

### Simple Variables

**Pseudocode:**
```
DECLARE number : INTEGER
DECLARE name : STRING
DECLARE price : REAL
```

**BASIC:**
```basic
DIM number AS INTEGER
DIM name AS STRING
DIM price AS SINGLE

' Or implicit declaration:
number = 0
name = ""
price = 0.0
```

### Arrays

**Pseudocode:**
```
DECLARE numbers : ARRAY[1:10] OF INTEGER
```

**BASIC:**
```basic
DIM numbers(10) AS INTEGER
```

## Assignment Statements

**Pseudocode:**
```
number ← 42
name ← "John"
result ← value1 + value2
```

**BASIC:**
```basic
number = 42
name = "John"
result = value1 + value2
```

## Input and Output

### Input

**Pseudocode:**
```
INPUT number
INPUT "Enter name: ", name
```

**BASIC:**
```basic
INPUT number
INPUT "Enter name: ", name
```

### Output

**Pseudocode:**
```
OUTPUT "Hello, World!"
OUTPUT number
OUTPUT "Result: " + result
```

**BASIC:**
```basic
PRINT "Hello, World!"
PRINT number
PRINT "Result: "; result
```

## Control Structures

### If Statements

**Pseudocode:**
```
IF condition THEN
    // statements
END IF
```

**BASIC:**
```basic
IF condition THEN
    ' statements
END IF
```

### If-Else Statements

**Pseudocode:**
```
IF condition THEN
    // statements
ELSE
    // statements
END IF
```

**BASIC:**
```basic
IF condition THEN
    ' statements
ELSE
    ' statements
END IF
```

### If-Else If-Else

**Pseudocode:**
```
IF condition1 THEN
    // statements
ELSE IF condition2 THEN
    // statements
ELSE
    // statements
END IF
```

**BASIC:**
```basic
IF condition1 THEN
    ' statements
ELSEIF condition2 THEN
    ' statements
ELSE
    ' statements
END IF
```

### Case Statements

**Pseudocode:**
```
CASE OF variable
    value1 : // statements
    value2 : // statements
    OTHERWISE : // statements
END CASE
```

**BASIC:**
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

**Pseudocode:**
```
FOR counter ← start TO end STEP increment
    // statements
NEXT counter
```

**BASIC:**
```basic
FOR counter = start TO end STEP increment
    ' statements
NEXT counter
```

### While Loops

**Pseudocode:**
```
WHILE condition
    // statements
END WHILE
```

**BASIC:**
```basic
WHILE condition
    ' statements
WEND
```

### Repeat-Until Loops

**Pseudocode:**
```
REPEAT
    // statements
UNTIL condition
```

**BASIC:**
```basic
DO
    ' statements
LOOP UNTIL condition
```

## Array Operations

### Array Access

**Pseudocode:**
```
numbers[index] ← value
result ← numbers[index]
```

**BASIC:**
```basic
numbers(index) = value
result = numbers(index)
```

### Array Traversal

**Pseudocode:**
```
FOR index ← 1 TO LENGTH(arrayName)
    // Process arrayName[index]
NEXT index
```

**BASIC:**
```basic
FOR index = 1 TO UBOUND(arrayName)
    ' Process arrayName(index)
NEXT index
```

## Functions and Procedures

### Function Definition

**Pseudocode:**
```
FUNCTION functionName(parameter1, parameter2) RETURNS dataType
    // statements
    RETURN value
END FUNCTION
```

**BASIC:**
```basic
FUNCTION functionName(parameter1, parameter2) AS dataType
    ' statements
    functionName = value
END FUNCTION
```

### Procedure Definition

**Pseudocode:**
```
PROCEDURE procedureName(parameter1, parameter2)
    // statements
END PROCEDURE
```

**BASIC:**
```basic
SUB procedureName(parameter1, parameter2)
    ' statements
END SUB
```

### Function/Procedure Call

**Pseudocode:**
```
result ← functionName(arg1, arg2)
CALL procedureName(arg1, arg2)
```

**BASIC:**
```basic
result = functionName(arg1, arg2)
CALL procedureName(arg1, arg2)
```

## String Operations

### String Length

**Pseudocode:**
```
length ← LENGTH(stringVariable)
```

**BASIC:**
```basic
length = LEN(stringVariable)
```

### String Concatenation

**Pseudocode:**
```
fullName ← firstName + " " + lastName
```

**BASIC:**
```basic
fullName = firstName + " " + lastName
```

### String Substring

**Pseudocode:**
```
part ← SUBSTRING(stringVariable, start, length)
```

**BASIC:**
```basic
part = MID$(stringVariable, start, length)
```

## Mathematical Operations

### Basic Operators

**Pseudocode:**
```
result ← value1 + value2
result ← value1 - value2
result ← value1 * value2
result ← value1 / value2
result ← value1 MOD value2
result ← value1 ^ value2
```

**BASIC:**
```basic
result = value1 + value2
result = value1 - value2
result = value1 * value2
result = value1 / value2
result = value1 MOD value2
result = value1 ^ value2
```

### Mathematical Functions

**Pseudocode:**
```
result ← ROUND(number)
result ← FLOOR(number)
result ← RANDOM(min, max)
```

**BASIC:**
```basic
result = ROUND(number, 0)
result = INT(number)
result = RND * (max - min) + min
```

## Logical Operators

### Comparison Operators

**Pseudocode:**
```
IF value1 = value2 THEN
IF value1 ≠ value2 THEN
IF value1 < value2 THEN
IF value1 > value2 THEN
IF value1 ≤ value2 THEN
IF value1 ≥ value2 THEN
```

**BASIC:**
```basic
IF value1 = value2 THEN
IF value1 <> value2 THEN
IF value1 < value2 THEN
IF value1 > value2 THEN
IF value1 <= value2 THEN
IF value1 >= value2 THEN
```

### Logical Operators

**Pseudocode:**
```
IF condition1 AND condition2 THEN
IF condition1 OR condition2 THEN
IF NOT condition THEN
```

**BASIC:**
```basic
IF condition1 AND condition2 THEN
IF condition1 OR condition2 THEN
IF NOT condition THEN
```

## Complete Translation Examples

### Example 1: Simple Calculator

**Pseudocode:**
```
PROGRAM SimpleCalculator
    DECLARE num1, num2 : REAL
    DECLARE operation : CHAR
    DECLARE result : REAL
    
    OUTPUT "Enter first number: "
    INPUT num1
    OUTPUT "Enter operation (+, -, *, /): "
    INPUT operation
    OUTPUT "Enter second number: "
    INPUT num2
    
    CASE OF operation
        '+' : result ← num1 + num2
        '-' : result ← num1 - num2
        '*' : result ← num1 * num2
        '/' : IF num2 ≠ 0 THEN
                  result ← num1 / num2
              ELSE
                  OUTPUT "Error: Division by zero!"
                  result ← 0
              END IF
        OTHERWISE : OUTPUT "Invalid operation!"
                   result ← 0
    END CASE
    
    OUTPUT num1 + " " + operation + " " + num2 + " = " + result
END PROGRAM
```

**BASIC:**
```basic
REM SimpleCalculator
REM Basic arithmetic calculator

DIM num1 AS SINGLE
DIM num2 AS SINGLE
DIM operation AS STRING
DIM result AS SINGLE

PRINT "Enter first number: ";
INPUT num1
PRINT "Enter operation (+, -, *, /): ";
INPUT operation
PRINT "Enter second number: ";
INPUT num2

SELECT CASE operation
    CASE "+"
        result = num1 + num2
    CASE "-"
        result = num1 - num2
    CASE "*"
        result = num1 * num2
    CASE "/"
        IF num2 <> 0 THEN
            result = num1 / num2
        ELSE
            PRINT "Error: Division by zero!"
            result = 0
        END IF
    CASE ELSE
        PRINT "Invalid operation!"
        result = 0
END SELECT

PRINT num1; " "; operation; " "; num2; " = "; result
END
```

### Example 2: Linear Search

**Pseudocode:**
```
PROGRAM LinearSearch
    DECLARE numbers : ARRAY[1:10] OF INTEGER
    DECLARE searchValue : INTEGER
    DECLARE position : INTEGER
    DECLARE index : INTEGER
    
    // Initialize array
    numbers[1] ← 23
    numbers[2] ← 45
    numbers[3] ← 12
    numbers[4] ← 67
    numbers[5] ← 89
    numbers[6] ← 34
    numbers[7] ← 56
    numbers[8] ← 78
    numbers[9] ← 90
    numbers[10] ← 11
    
    OUTPUT "Enter a number to search for: "
    INPUT searchValue
    
    position ← LINEAR_SEARCH(numbers, searchValue)
    
    IF position > 0 THEN
        OUTPUT "Value " + searchValue + " found at position " + position
    ELSE
        OUTPUT "Value " + searchValue + " not found in array"
    END IF
END PROGRAM

FUNCTION LINEAR_SEARCH(arr : ARRAY[1:10] OF INTEGER, target : INTEGER) RETURNS INTEGER
    DECLARE i : INTEGER
    
    FOR i ← 1 TO 10
        IF arr[i] = target THEN
            RETURN i
        END IF
    NEXT i
    
    RETURN 0
END FUNCTION
```

**BASIC:**
```basic
REM LinearSearch
REM Search for a value in an array

DIM numbers(10) AS INTEGER
DIM searchValue AS INTEGER
DIM position AS INTEGER
DIM i AS INTEGER

' Initialize array
numbers(1) = 23
numbers(2) = 45
numbers(3) = 12
numbers(4) = 67
numbers(5) = 89
numbers(6) = 34
numbers(7) = 56
numbers(8) = 78
numbers(9) = 90
numbers(10) = 11

PRINT "Enter a number to search for: ";
INPUT searchValue

position = LINEAR_SEARCH(numbers(), searchValue)

IF position > 0 THEN
    PRINT "Value"; searchValue; "found at position"; position
ELSE
    PRINT "Value"; searchValue; "not found in array"
END IF
END

FUNCTION LINEAR_SEARCH(arr() AS INTEGER, target AS INTEGER) AS INTEGER
    DIM i AS INTEGER
    
    FOR i = 1 TO 10
        IF arr(i) = target THEN
            LINEAR_SEARCH = i
            EXIT FUNCTION
        END IF
    NEXT i
    
    LINEAR_SEARCH = 0
END FUNCTION
```

## Common Translation Challenges

### 1. Array Bounds
- **Pseudocode**: Arrays often start at index 1
- **BASIC**: Arrays can start at index 0 or 1 (check your dialect)

### 2. String Operations
- **Pseudocode**: Uses `+` for concatenation
- **BASIC**: Also uses `+` but may have different string functions

### 3. Function Returns
- **Pseudocode**: Uses `RETURN value`
- **BASIC**: Uses `functionName = value`

### 4. Loop Structures
- **Pseudocode**: `FOR counter ← start TO end`
- **BASIC**: `FOR counter = start TO end`

### 5. Boolean Values
- **Pseudocode**: `TRUE` and `FALSE`
- **BASIC**: `TRUE` and `FALSE` (or `-1` and `0` in some dialects)

## Best Practices for Translation

1. **Start with Structure**: Translate program structure first
2. **Handle Variables**: Declare all variables appropriately
3. **Translate Logic**: Convert control structures systematically
4. **Test Incrementally**: Test each section as you translate
5. **Check Syntax**: Verify BASIC syntax for your specific dialect
6. **Add Comments**: Include translation notes for complex sections
7. **Validate Input**: Ensure input validation works in BASIC
8. **Handle Errors**: Add appropriate error handling

## Testing Your Translation

1. **Compare Outputs**: Ensure both versions produce the same results
2. **Test Edge Cases**: Try boundary conditions and invalid inputs
3. **Check Performance**: Verify the BASIC version performs as expected
4. **Debug Differences**: Identify and fix any translation errors
5. **Document Changes**: Note any necessary adaptations for BASIC

---

© 2025 Chuck Finch - Fragillidae Software 