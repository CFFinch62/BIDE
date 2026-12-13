' ============================================================================
' DATA PROCESSING
' ============================================================================
' This program demonstrates WHILE loops and data validation
' Shows: WHILE loops, data validation, statistical calculations
' ============================================================================

CLS
PRINT "=== Data Processing ==="
PRINT "Enter numbers (enter -999 to finish):"
PRINT ""

' Declare variables
DIM numbers(1 TO 100) AS SINGLE
DIM count AS INTEGER
DIM input AS SINGLE
DIM sum AS SINGLE
DIM average AS SINGLE
DIM min AS SINGLE
DIM max AS SINGLE
DIM i AS INTEGER
DIM validInput AS INTEGER

count = 0
sum = 0

' Collect data
DO WHILE count < 100
    PRINT "Enter number"; count + 1; ": ";
    INPUT input
    
    IF input = -999 THEN
        EXIT DO
    END IF
    
    ' Validate input (basic validation)
    validInput = 1
    IF input < -1000 OR input > 1000 THEN
        PRINT "Number out of range (-1000 to 1000). Skipping..."
        validInput = 0
    END IF
    
    IF validInput = 1 THEN
        count = count + 1
        numbers(count) = input
        sum = sum + input
    END IF
LOOP

' Process and display results
IF count > 0 THEN
    average = sum / count
    min = numbers(1)
    max = numbers(1)
    
    ' Find min and max
    FOR i = 2 TO count
        IF numbers(i) < min THEN
            min = numbers(i)
        END IF
        IF numbers(i) > max THEN
            max = numbers(i)
        END IF
    NEXT i
    
    ' Display statistics
    PRINT ""
    PRINT "=== Data Analysis ==="
    PRINT "Total numbers entered:"; count
    PRINT "Sum:"; sum
    PRINT "Average:"; INT(average * 100 + .5) / 100
    PRINT "Minimum:"; min
    PRINT "Maximum:"; max
    PRINT "Range:"; max - min
    
    ' Display all numbers
    PRINT ""
    PRINT "All numbers entered:"
    FOR i = 1 TO count
        PRINT numbers(i); " ";
        IF i MOD 10 = 0 THEN
            PRINT  ' New line every 10 numbers
        END IF
    NEXT i
    PRINT ""
    
    ' Count positive, negative, and zero
    DIM positive AS INTEGER
    DIM negative AS INTEGER
    DIM zero AS INTEGER
    
    positive = 0
    negative = 0
    zero = 0
    
    FOR i = 1 TO count
        IF numbers(i) > 0 THEN
            positive = positive + 1
        ELSEIF numbers(i) < 0 THEN
            negative = negative + 1
        ELSE
            zero = zero + 1
        END IF
    NEXT i
    
    PRINT ""
    PRINT "Number breakdown:"
    PRINT "Positive numbers:"; positive
    PRINT "Negative numbers:"; negative
    PRINT "Zero values:"; zero
    
    ' Calculate standard deviation
    DIM variance AS SINGLE
    DIM stdDev AS SINGLE
    
    variance = 0
    FOR i = 1 TO count
        variance = variance + (numbers(i) - average) ^ 2
    NEXT i
    variance = variance / count
    stdDev = SQR(variance)
    
    PRINT "Standard deviation:"; INT(stdDev * 100 + .5) / 100
    
ELSE
    PRINT "No valid numbers entered."
END IF

PRINT ""
PRINT "Data processing complete!"
END

' ============================================================================
' EXPECTED OUTPUT:
' === Data Processing ===
' Enter numbers (enter -999 to finish):
'
' Enter number 1: 10
' Enter number 2: 25
' Enter number 3: -5
' Enter number 4: 0
' Enter number 5: 42
' Enter number 6: -999
'
' === Data Analysis ===
' Total numbers entered: 5
' Sum: 72
' Average: 14.4
' Minimum: -5
' Maximum: 42
' Range: 47
'
' All numbers entered:
' 10 25 -5 0 42
'
' Number breakdown:
' Positive numbers: 3
' Negative numbers: 1
' Zero values: 1
' Standard deviation: 18.5
'
' Data processing complete!
' ============================================================================ 