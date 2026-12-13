' ============================================================================
' LINEAR SEARCH
' ============================================================================
' This program demonstrates linear search algorithm
' Shows: Array searching, algorithm implementation, user interaction
' ============================================================================

CLS
PRINT "=== Linear Search Algorithm ==="
PRINT ""

' Declare variables
DIM numbers(1 TO 10) AS INTEGER
DIM searchValue AS INTEGER
DIM found AS INTEGER
DIM position AS INTEGER
DIM i AS INTEGER

' Initialize array with random numbers
PRINT "Initializing array with random numbers..."
RANDOMIZE TIMER
FOR i = 1 TO 10
    numbers(i) = INT(RND * 100) + 1
NEXT i

PRINT "Array contents:"
FOR i = 1 TO 10
    PRINT numbers(i); " ";
NEXT i
PRINT ""
PRINT ""

' Get search value from user
PRINT "Enter a number to search for: ";
INPUT searchValue

' Perform linear search
found = 0
position = 0

PRINT ""
PRINT "Searching for"; searchValue; "..."
PRINT ""

FOR i = 1 TO 10
    PRINT "Checking position"; i; ":"; numbers(i);
    IF numbers(i) = searchValue THEN
        found = 1
        position = i
        PRINT " - FOUND!"
        EXIT FOR
    ELSE
        PRINT " - Not found"
    END IF
NEXT i

PRINT ""
IF found = 1 THEN
    PRINT "SUCCESS: Value"; searchValue; "found at position"; position
ELSE
    PRINT "NOT FOUND: Value"; searchValue; "is not in the array"
END IF

' Demonstrate multiple searches
PRINT ""
PRINT "=== Multiple Search Demonstration ==="
DIM searchValues(1 TO 5) AS INTEGER
DIM results(1 TO 5) AS INTEGER

' Get multiple search values
FOR i = 1 TO 5
    PRINT "Enter search value"; i; ": ";
    INPUT searchValues(i)
NEXT i

PRINT ""
PRINT "Search Results:"
PRINT "Value    Position"
PRINT "-----    --------"

FOR i = 1 TO 5
    results(i) = LINEAR_SEARCH(numbers(), 10, searchValues(i))
    IF results(i) > 0 THEN
        PRINT searchValues(i); "       "; results(i)
    ELSE
        PRINT searchValues(i); "       Not found"
    END IF
NEXT i

' Performance analysis
PRINT ""
PRINT "=== Performance Analysis ==="
DIM totalComparisons AS INTEGER
DIM averageComparisons AS SINGLE

totalComparisons = 0
FOR i = 1 TO 5
    totalComparisons = totalComparisons + COUNT_COMPARISONS(numbers(), 10, searchValues(i))
NEXT i

averageComparisons = totalComparisons / 5
PRINT "Total comparisons made:"; totalComparisons
PRINT "Average comparisons per search:"; INT(averageComparisons * 100 + .5) / 100

PRINT ""
PRINT "Linear search demonstration complete!"
END

' ============================================================================
' FUNCTIONS
' ============================================================================

FUNCTION LINEAR_SEARCH(arr() AS INTEGER, size AS INTEGER, target AS INTEGER) AS INTEGER
    ' Perform linear search and return position (1-based) or 0 if not found
    DIM i AS INTEGER
    
    FOR i = 1 TO size
        IF arr(i) = target THEN
            LINEAR_SEARCH = i
            EXIT FUNCTION
        END IF
    NEXT i
    
    LINEAR_SEARCH = 0  ' Not found
END FUNCTION

FUNCTION COUNT_COMPARISONS(arr() AS INTEGER, size AS INTEGER, target AS INTEGER) AS INTEGER
    ' Count number of comparisons needed to find target
    DIM i AS INTEGER
    DIM count AS INTEGER
    
    count = 0
    FOR i = 1 TO size
        count = count + 1
        IF arr(i) = target THEN
            EXIT FOR
        END IF
    NEXT i
    
    COUNT_COMPARISONS = count
END FUNCTION

' ============================================================================
' EXPECTED OUTPUT:
' === Linear Search Algorithm ===
'
' Initializing array with random numbers...
' Array contents:
' 64 34 25 12 22 11 90 87 45 33
'
' Enter a number to search for: 25
'
' Searching for 25...
'
' Checking position 1: 64 - Not found
' Checking position 2: 34 - Not found
' Checking position 3: 25 - FOUND!
'
' SUCCESS: Value 25 found at position 3
'
' === Multiple Search Demonstration ===
' Enter search value 1: 90
' Enter search value 2: 99
' Enter search value 3: 11
' Enter search value 4: 64
' Enter search value 5: 50
'
' Search Results:
' Value    Position
' -----    --------
' 90       7
' 99       Not found
' 11       6
' 64       1
' 50       Not found
'
' === Performance Analysis ===
' Total comparisons made: 25
' Average comparisons per search: 5.0
'
' Linear search demonstration complete!
' ============================================================================ 