' ============================================================================
' SIMPLE CALCULATOR
' ============================================================================
' This program demonstrates basic arithmetic operations with input validation
' Shows: INPUT/OUTPUT, IF-THEN-ELSE, SELECT CASE, Error handling
' ============================================================================

CLS
PRINT "=== Simple Calculator ==="
PRINT "This program performs basic arithmetic operations"
PRINT ""

' Declare variables
DIM num1 AS SINGLE
DIM num2 AS SINGLE
DIM operation AS STRING * 1
DIM result AS SINGLE
DIM continue AS INTEGER

continue = 1

DO WHILE continue = 1
    ' Get first number
    INPUT "Enter first number: ", num1
    
    ' Get operation
    PRINT "Enter operation (+, -, *, /, ^): ";
    INPUT operation
    
    ' Get second number
    INPUT "Enter second number: ", num2
    
    ' Perform calculation based on operation
    SELECT CASE operation
        CASE "+"
            result = num1 + num2
            PRINT num1; " + "; num2; " = "; result
            
        CASE "-"
            result = num1 - num2
            PRINT num1; " - "; num2; " = "; result
            
        CASE "*"
            result = num1 * num2
            PRINT num1; " * "; num2; " = "; result
            
        CASE "/"
            IF num2 <> 0 THEN
                result = num1 / num2
                PRINT num1; " / "; num2; " = "; result
            ELSE
                PRINT "Error: Division by zero!"
            END IF
            
        CASE "^"
            result = num1 ^ num2
            PRINT num1; " ^ "; num2; " = "; result
            
        CASE ELSE
            PRINT "Error: Invalid operation!"
    END SELECT
    
    PRINT ""
    INPUT "Continue? (1=Yes, 0=No): ", continue
    PRINT ""
LOOP

PRINT "Thank you for using Simple Calculator!"
END

' ============================================================================
' EXPECTED OUTPUT:
' === Simple Calculator ===
' This program performs basic arithmetic operations
'
' Enter first number: 15
' Enter operation (+, -, *, /, ^): +
' Enter second number: 7
' 15 + 7 = 22
'
' Continue? (1=Yes, 0=No): 0
'
' Thank you for using Simple Calculator!
' ============================================================================ 