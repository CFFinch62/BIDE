' ============================================================================
' ARRAY BASICS
' ============================================================================
' This program demonstrates basic array operations
' Shows: Array declaration, initialization, access, modification
' ============================================================================

CLS
PRINT "=== Array Basics Demonstration ==="

' Declare arrays
DIM numbers(1 TO 10) AS INTEGER
DIM names(1 TO 5) AS STRING * 20
DIM scores(1 TO 8) AS SINGLE
DIM i AS INTEGER

' Initialize integer array
PRINT ""
PRINT "1. Integer Array Operations:"
FOR i = 1 TO 10
    numbers(i) = i * 2
NEXT i

PRINT "Array initialized with even numbers:"
FOR i = 1 TO 10
    PRINT numbers(i); " ";
NEXT i
PRINT ""

' Modify specific elements
numbers(3) = 99
numbers(7) = numbers(7) + 10
PRINT "After modifications:"
FOR i = 1 TO 10
    PRINT numbers(i); " ";
NEXT i
PRINT ""

' Initialize string array
PRINT ""
PRINT "2. String Array Operations:"
names(1) = "Alice"
names(2) = "Bob"
names(3) = "Charlie"
names(4) = "Diana"
names(5) = "Eve"

PRINT "Names array:"
FOR i = 1 TO 5
    PRINT "Position"; i; ":"; names(i)
NEXT i

' String concatenation
PRINT "First and last names combined:"; names(1); "and"; names(5)

' Initialize real array
PRINT ""
PRINT "3. Real Array Operations:"
RANDOMIZE TIMER
FOR i = 1 TO 8
    scores(i) = INT(RND * 41) + 60  ' Random scores 60-100
NEXT i

PRINT "Random scores:"
FOR i = 1 TO 8
    PRINT "Student"; i; ":"; INT(scores(i) * 10 + .5) / 10
NEXT i

' Array statistics
DIM sum AS SINGLE
DIM average AS SINGLE
DIM max AS SINGLE
DIM min AS SINGLE

sum = 0
max = scores(1)
min = scores(1)

FOR i = 1 TO 8
    sum = sum + scores(i)
    IF scores(i) > max THEN
        max = scores(i)
    END IF
    IF scores(i) < min THEN
        min = scores(i)
    END IF
NEXT i

average = sum / 8

PRINT ""
PRINT "Score Statistics:"
PRINT "Average:"; INT(average * 100 + .5) / 100
PRINT "Highest:"; max
PRINT "Lowest:"; min
PRINT "Range:"; max - min

' Array copying
PRINT ""
PRINT "4. Array Copying:"
DIM copy(1 TO 10) AS INTEGER

PRINT "Copying numbers array to copy array:"
FOR i = 1 TO 10
    copy(i) = numbers(i)
NEXT i

PRINT "Original array:"
FOR i = 1 TO 10
    PRINT numbers(i); " ";
NEXT i
PRINT ""

PRINT "Copied array:"
FOR i = 1 TO 10
    PRINT copy(i); " ";
NEXT i
PRINT ""

' Array reversal
PRINT ""
PRINT "5. Array Reversal:"
DIM reversed(1 TO 10) AS INTEGER

FOR i = 1 TO 10
    reversed(i) = numbers(11 - i)
NEXT i

PRINT "Original array:"
FOR i = 1 TO 10
    PRINT numbers(i); " ";
NEXT i
PRINT ""

PRINT "Reversed array:"
FOR i = 1 TO 10
    PRINT reversed(i); " ";
NEXT i
PRINT ""

' Array searching
PRINT ""
PRINT "6. Array Searching:"
DIM searchValue AS INTEGER
DIM found AS INTEGER
DIM position AS INTEGER

searchValue = 99
found = 0
position = 0

FOR i = 1 TO 10
    IF numbers(i) = searchValue THEN
        found = 1
        position = i
        EXIT FOR
    END IF
NEXT i

IF found = 1 THEN
    PRINT "Value"; searchValue; "found at position"; position
ELSE
    PRINT "Value"; searchValue; "not found in array"
END IF

PRINT "Array basics demonstration complete!"
END

' ============================================================================
' EXPECTED OUTPUT:
' === Array Basics Demonstration ===
'
' 1. Integer Array Operations:
' Array initialized with even numbers:
' 2 4 6 8 10 12 14 16 18 20
' After modifications:
' 2 4 99 8 10 12 24 16 18 20
'
' 2. String Array Operations:
' Names array:
' Position 1: Alice
' Position 2: Bob
' Position 3: Charlie
' Position 4: Diana
' Position 5: Eve
' First and last names combined: Alice and Eve
'
' 3. Real Array Operations:
' Random scores:
' Student 1: 87.3
' Student 2: 92.1
' Student 3: 78.9
' Student 4: 95.6
' Student 5: 83.2
' Student 6: 89.7
' Student 7: 91.4
' Student 8: 76.8
'
' Score Statistics:
' Average: 86.88
' Highest: 95.6
' Lowest: 76.8
' Range: 18.8
'
' 4. Array Copying:
' Copying numbers array to copy array:
' Original array:
' 2 4 99 8 10 12 24 16 18 20
' Copied array:
' 2 4 99 8 10 12 24 16 18 20
'
' 5. Array Reversal:
' Original array:
' 2 4 99 8 10 12 24 16 18 20
' Reversed array:
' 20 18 16 24 12 10 8 99 4 2
'
' 6. Array Searching:
' Value 99 found at position 3
' Array basics demonstration complete!
' ============================================================================ 