' ============================================================================
' NUMBER PATTERNS
' ============================================================================
' This program demonstrates FOR loops and nested loops
' Shows: FOR-NEXT loops, nested loops, pattern generation
' ============================================================================

CLS
PRINT "=== Number Patterns ==="
PRINT "Enter number of rows (1-10): ";
INPUT rows

IF rows < 1 OR rows > 10 THEN
    PRINT "Invalid input! Using default of 5 rows."
    rows = 5
END IF

' Pattern 1: Right triangle of numbers
PRINT ""
PRINT "Pattern 1: Right Triangle"
FOR i = 1 TO rows
    FOR j = 1 TO i
        PRINT j; " ";
    NEXT j
    PRINT  ' New line
NEXT i

' Pattern 2: Inverted right triangle
PRINT ""
PRINT "Pattern 2: Inverted Right Triangle"
FOR i = rows TO 1 STEP -1
    FOR j = 1 TO i
        PRINT j; " ";
    NEXT j
    PRINT
NEXT i

' Pattern 3: Number pyramid
PRINT ""
PRINT "Pattern 3: Number Pyramid"
FOR i = 1 TO rows
    ' Print spaces for alignment
    FOR j = 1 TO (rows - i)
        PRINT "  ";
    NEXT j
    ' Print numbers
    FOR j = 1 TO i
        PRINT j; " ";
    NEXT j
    ' Print numbers in reverse (excluding the last one)
    FOR j = (i - 1) TO 1 STEP -1
        PRINT j; " ";
    NEXT j
    PRINT
NEXT i

' Pattern 4: Multiplication table
PRINT ""
PRINT "Pattern 4: Multiplication Table"
PRINT "   ";  ' Header spacing
FOR j = 1 TO 10
    PRINT j; "  ";
NEXT j
PRINT

FOR i = 1 TO 10
    PRINT i; "  ";  ' Row header
    FOR j = 1 TO 10
        IF (i * j) < 10 THEN
            PRINT " "; (i * j); " ";
        ELSE
            PRINT (i * j); " ";
        END IF
    NEXT j
    PRINT
NEXT i

' Pattern 5: Fibonacci triangle
PRINT ""
PRINT "Pattern 5: Fibonacci Triangle"
DIM a AS INTEGER
DIM b AS INTEGER
DIM c AS INTEGER

FOR i = 1 TO rows
    a = 0
    b = 1
    FOR j = 1 TO i
        PRINT b; " ";
        c = a + b
        a = b
        b = c
    NEXT j
    PRINT
NEXT i

PRINT ""
PRINT "Pattern demonstration complete!"
END

' ============================================================================
' EXPECTED OUTPUT:
' === Number Patterns ===
' Enter number of rows (1-10): 5
'
' Pattern 1: Right Triangle
' 1
' 1 2
' 1 2 3
' 1 2 3 4
' 1 2 3 4 5
'
' Pattern 2: Inverted Right Triangle
' 1 2 3 4 5
' 1 2 3 4
' 1 2 3
' 1 2
' 1
'
' Pattern 3: Number Pyramid
'     1
'   1 2 1
' 1 2 3 2 1
'
' Pattern 4: Multiplication Table
'    1  2  3  4  5  6  7  8  9 10
' 1  1  2  3  4  5  6  7  8  9 10
' 2  2  4  6  8 10 12 14 16 18 20
' 3  3  6  9 12 15 18 21 24 27 30
' 4  4  8 12 16 20 24 28 32 36 40
' 5  5 10 15 20 25 30 35 40 45 50
'
' Pattern 5: Fibonacci Triangle
' 1
' 1 1
' 1 1 2
' 1 1 2 3
' 1 1 2 3 5
'
' Pattern demonstration complete!
' ============================================================================ 