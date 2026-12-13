' ============================================================================
' FIBONACCI SEQUENCE
' ============================================================================
' This program demonstrates mathematical sequences and loops
' Shows: Mathematical sequences, FOR loops, array operations
' ============================================================================

CLS
PRINT "=== Fibonacci Sequence Generator ==="
PRINT "1. Generate sequence to n terms"
PRINT "2. Generate sequence up to limit"
PRINT "3. Find specific Fibonacci number"
PRINT "4. Analyze sequence properties"
PRINT "Enter your choice (1-4): ";
INPUT choice

SELECT CASE choice
    CASE 1
        CALL GenerateToNTerms
    CASE 2
        CALL GenerateToLimit
    CASE 3
        CALL FindSpecificNumber
    CASE 4
        CALL AnalyzeSequence
    CASE ELSE
        PRINT "Invalid choice! Using option 1."
        CALL GenerateToNTerms
END SELECT

PRINT "Fibonacci analysis complete!"
END

' ============================================================================
' SUBROUTINES
' ============================================================================

SUB GenerateToNTerms
    ' Generate Fibonacci sequence to n terms
    DIM n AS INTEGER
    DIM fib(1 TO 50) AS INTEGER
    DIM i AS INTEGER
    
    PRINT ""
    PRINT "Enter number of terms (1-50): ";
    INPUT n
    
    IF n < 1 OR n > 50 THEN
        PRINT "Invalid input! Using 20 terms."
        n = 20
    END IF
    
    ' Generate sequence
    fib(1) = 0
    IF n > 1 THEN
        fib(2) = 1
    END IF
    
    FOR i = 3 TO n
        fib(i) = fib(i - 1) + fib(i - 2)
    NEXT i
    
    ' Display sequence
    PRINT "Fibonacci sequence (first"; n; "terms):"
    FOR i = 1 TO n
        PRINT fib(i); " ";
        IF i MOD 10 = 0 THEN
            PRINT  ' New line every 10 numbers
        END IF
    NEXT i
    PRINT ""
END SUB

SUB GenerateToLimit
    ' Generate Fibonacci sequence up to a limit
    DIM limit AS INTEGER
    DIM fib(1 TO 50) AS INTEGER
    DIM i AS INTEGER
    DIM count AS INTEGER
    
    PRINT ""
    PRINT "Enter upper limit: ";
    INPUT limit
    
    IF limit < 0 THEN
        PRINT "Invalid limit! Using 1000."
        limit = 1000
    END IF
    
    ' Generate sequence up to limit
    fib(1) = 0
    fib(2) = 1
    count = 2
    
    i = 3
    DO WHILE fib(i - 1) + fib(i - 2) <= limit
        fib(i) = fib(i - 1) + fib(i - 2)
        count = count + 1
        i = i + 1
    LOOP
    
    ' Display sequence
    PRINT "Fibonacci sequence up to"; limit; ":"
    FOR i = 1 TO count
        PRINT fib(i); " ";
        IF i MOD 10 = 0 THEN
            PRINT ""
        END IF
    NEXT i
    PRINT ""
    PRINT "Total terms:"; count
END SUB

SUB FindSpecificNumber
    ' Find the nth Fibonacci number
    DIM n AS INTEGER
    DIM result AS INTEGER
    
    PRINT ""
    PRINT "Enter position (1-40): ";
    INPUT n
    
    IF n < 1 OR n > 40 THEN
        PRINT "Invalid position! Using 20."
        n = 20
    END IF
    
    result = FIBONACCI_NUMBER(n)
    PRINT "Fibonacci number at position"; n; "is:"; result
END SUB

FUNCTION FIBONACCI_NUMBER(pos AS INTEGER) AS INTEGER
    ' Calculate Fibonacci number at given position
    DIM a AS INTEGER
    DIM b AS INTEGER
    DIM c AS INTEGER
    DIM i AS INTEGER
    
    IF pos = 1 THEN
        FIBONACCI_NUMBER = 0
    ELSEIF pos = 2 THEN
        FIBONACCI_NUMBER = 1
    ELSE
        a = 0
        b = 1
        FOR i = 3 TO pos
            c = a + b
            a = b
            b = c
        NEXT i
        FIBONACCI_NUMBER = b
    END IF
END FUNCTION

SUB AnalyzeSequence
    ' Analyze properties of Fibonacci sequence
    DIM fib(1 TO 30) AS INTEGER
    DIM i AS INTEGER
    DIM evenCount AS INTEGER
    DIM oddCount AS INTEGER
    DIM sum AS INTEGER
    
    ' Generate first 30 Fibonacci numbers
    fib(1) = 0
    fib(2) = 1
    
    FOR i = 3 TO 30
        fib(i) = fib(i - 1) + fib(i - 2)
    NEXT i
    
    ' Analyze properties
    evenCount = 0
    oddCount = 0
    sum = 0
    
    FOR i = 1 TO 30
        sum = sum + fib(i)
        IF fib(i) MOD 2 = 0 THEN
            evenCount = evenCount + 1
        ELSE
            oddCount = oddCount + 1
        END IF
    NEXT i
    
    ' Display analysis
    PRINT ""
    PRINT "=== Fibonacci Sequence Analysis (first 30 terms) ==="
    PRINT "Sequence:"
    FOR i = 1 TO 30
        PRINT fib(i); " ";
        IF i MOD 10 = 0 THEN
            PRINT ""
        END IF
    NEXT i
    PRINT ""
    PRINT "Analysis:"
    PRINT "Total terms: 30"
    PRINT "Sum of all terms:"; sum
    PRINT "Even numbers:"; evenCount
    PRINT "Odd numbers:"; oddCount
    PRINT "Average:"; INT((sum / 30) * 100 + .5) / 100
    
    ' Find largest and smallest
    DIM min AS INTEGER
    DIM max AS INTEGER
    
    min = fib(1)
    max = fib(1)
    
    FOR i = 2 TO 30
        IF fib(i) < min THEN
            min = fib(i)
        END IF
        IF fib(i) > max THEN
            max = fib(i)
        END IF
    NEXT i
    
    PRINT "Smallest:"; min
    PRINT "Largest:"; max
    PRINT "Range:"; max - min
    
    ' Check for perfect squares
    DIM perfectSquares AS INTEGER
    perfectSquares = 0
    PRINT "Perfect squares in sequence: ";
    FOR i = 1 TO 30
        IF IS_PERFECT_SQUARE(fib(i)) THEN
            PRINT fib(i); " ";
            perfectSquares = perfectSquares + 1
        END IF
    NEXT i
    IF perfectSquares = 0 THEN
        PRINT "None found"
    END IF
    PRINT ""
END SUB

FUNCTION IS_PERFECT_SQUARE(num AS INTEGER) AS INTEGER
    ' Check if a number is a perfect square
    DIM root AS INTEGER
    
    IF num < 0 THEN
        IS_PERFECT_SQUARE = 0
        EXIT FUNCTION
    END IF
    
    root = 0
    DO WHILE root * root <= num
        IF root * root = num THEN
            IS_PERFECT_SQUARE = 1
            EXIT FUNCTION
        END IF
        root = root + 1
    LOOP
    
    IS_PERFECT_SQUARE = 0
END FUNCTION

' ============================================================================
' EXPECTED OUTPUT:
' === Fibonacci Sequence Generator ===
' 1. Generate sequence to n terms
' 2. Generate sequence up to limit
' 3. Find specific Fibonacci number
' 4. Analyze sequence properties
' Enter your choice (1-4): 1
'
' Enter number of terms (1-50): 15
' Fibonacci sequence (first 15 terms):
' 0 1 1 2 3 5 8 13 21 34
' 55 89 144 233 377
'
' Fibonacci analysis complete!
' ============================================================================ 