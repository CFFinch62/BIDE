' ============================================================================
' BUBBLE SORT
' ============================================================================
' This program demonstrates bubble sort algorithm
' Shows: Sorting algorithms, array manipulation, algorithm analysis
' ============================================================================

CLS
PRINT "=== Bubble Sort Algorithm ==="

' Declare variables
DIM numbers(1 TO 10) AS INTEGER
DIM i AS INTEGER
DIM j AS INTEGER
DIM temp AS INTEGER
DIM swapped AS INTEGER
DIM passCount AS INTEGER

' Initialize array with random numbers
PRINT "Initializing array with random numbers..."
RANDOMIZE TIMER
FOR i = 1 TO 10
    numbers(i) = INT(RND * 100) + 1
NEXT i

PRINT "Original array:"
FOR i = 1 TO 10
    PRINT numbers(i); " ";
NEXT i
PRINT ""

' Bubble sort algorithm
passCount = 0
FOR i = 1 TO 9
    swapped = 0
    passCount = passCount + 1
    
    PRINT "Pass"; passCount; ":"
    
    FOR j = 1 TO (10 - i)
        IF numbers(j) > numbers(j + 1) THEN
            ' Swap elements
            temp = numbers(j)
            numbers(j) = numbers(j + 1)
            numbers(j + 1) = temp
            swapped = 1
        END IF
    NEXT j
    
    ' Display array after this pass
    FOR j = 1 TO 10
        PRINT numbers(j); " ";
    NEXT j
    PRINT ""
    
    ' If no swaps occurred, array is sorted
    IF swapped = 0 THEN
        PRINT "Array is sorted! No more passes needed."
        EXIT FOR
    END IF
NEXT i

PRINT ""
PRINT "Final sorted array:"
FOR i = 1 TO 10
    PRINT numbers(i); " ";
NEXT i
PRINT ""

' Demonstrate reverse sorting
PRINT ""
PRINT "=== Reverse Bubble Sort ==="

' Reinitialize array
FOR i = 1 TO 10
    numbers(i) = INT(RND * 100) + 1
NEXT i

PRINT "Original array:"
FOR i = 1 TO 10
    PRINT numbers(i); " ";
NEXT i
PRINT ""

' Reverse bubble sort (descending order)
passCount = 0
FOR i = 1 TO 9
    swapped = 0
    passCount = passCount + 1
    
    FOR j = 1 TO (10 - i)
        IF numbers(j) < numbers(j + 1) THEN
            ' Swap elements
            temp = numbers(j)
            numbers(j) = numbers(j + 1)
            numbers(j + 1) = temp
            swapped = 1
        END IF
    NEXT j
    
    ' Display array after this pass
    PRINT "Pass"; passCount; ": ";
    FOR j = 1 TO 10
        PRINT numbers(j); " ";
    NEXT j
    PRINT ""
    
    IF swapped = 0 THEN
        PRINT "Array is sorted in descending order!"
        EXIT FOR
    END IF
NEXT i

PRINT ""
PRINT "Final reverse sorted array:"
FOR i = 1 TO 10
    PRINT numbers(i); " ";
NEXT i
PRINT ""

' Demonstrate optimized bubble sort
PRINT ""
PRINT "=== Optimized Bubble Sort ==="

' Reinitialize array
FOR i = 1 TO 10
    numbers(i) = INT(RND * 100) + 1
NEXT i

PRINT "Original array:"
FOR i = 1 TO 10
    PRINT numbers(i); " ";
NEXT i
PRINT ""

' Optimized bubble sort with early termination
passCount = 0
i = 1
DO WHILE i <= 9
    swapped = 0
    passCount = passCount + 1
    
    FOR j = 1 TO (10 - i)
        IF numbers(j) > numbers(j + 1) THEN
            temp = numbers(j)
            numbers(j) = numbers(j + 1)
            numbers(j + 1) = temp
            swapped = 1
        END IF
    NEXT j
    
    PRINT "Pass"; passCount; ": ";
    FOR j = 1 TO 10
        PRINT numbers(j); " ";
    NEXT j
    PRINT ""
    
    IF swapped = 0 THEN
        PRINT "Early termination - array is sorted!"
        EXIT DO
    END IF
    
    i = i + 1
LOOP

PRINT ""
PRINT "Final optimized sorted array:"
FOR i = 1 TO 10
    PRINT numbers(i); " ";
NEXT i
PRINT ""

' Algorithm analysis
PRINT ""
PRINT "=== Algorithm Analysis ==="
PRINT "Bubble Sort Characteristics:"
PRINT "- Time Complexity: O(n²) in worst and average cases"
PRINT "- Time Complexity: O(n) in best case (already sorted)"
PRINT "- Space Complexity: O(1) - in-place sorting"
PRINT "- Stable: Yes (maintains relative order of equal elements)"
PRINT "- Adaptive: Yes (performs better on partially sorted arrays)"

PRINT ""
PRINT "Bubble sort demonstration complete!"
END

' ============================================================================
' EXPECTED OUTPUT:
' === Bubble Sort Algorithm ===
' Initializing array with random numbers...
' Original array:
' 64 34 25 12 22 11 90 87 45 33
'
' Pass 1:
' 34 25 12 22 11 64 87 45 33 90
' Pass 2:
' 25 12 22 11 34 64 45 33 87 90
' Pass 3:
' 12 22 11 25 34 45 33 64 87 90
' Pass 4:
' 12 11 22 25 34 33 45 64 87 90
' Pass 5:
' 11 12 22 25 33 34 45 64 87 90
' Pass 6:
' 11 12 22 25 33 34 45 64 87 90
' Array is sorted! No more passes needed.
'
' Final sorted array:
' 11 12 22 25 33 34 45 64 87 90
'
' === Reverse Bubble Sort ===
' Original array:
' 78 45 92 13 67 29 81 54 36 19
'
' Pass 1: 78 92 45 67 29 81 54 36 19 13
' Pass 2: 92 78 67 45 81 54 36 29 19 13
' Pass 3: 92 78 67 81 54 45 36 29 19 13
' Pass 4: 92 78 81 67 54 45 36 29 19 13
' Pass 5: 92 81 78 67 54 45 36 29 19 13
' Pass 6: 92 81 78 67 54 45 36 29 19 13
' Array is sorted in descending order!
'
' Final reverse sorted array:
' 92 81 78 67 54 45 36 29 19 13
'
' === Optimized Bubble Sort ===
' Original array:
' 42 18 95 73 31 56 89 24 67 48
'
' Pass 1: 18 42 73 31 56 89 24 67 48 95
' Pass 2: 18 42 31 56 73 24 67 48 89 95
' Pass 3: 18 31 42 56 24 67 48 73 89 95
' Pass 4: 18 31 42 24 56 48 67 73 89 95
' Pass 5: 18 31 24 42 48 56 67 73 89 95
' Pass 6: 18 24 31 42 48 56 67 73 89 95
' Pass 7: 18 24 31 42 48 56 67 73 89 95
' Early termination - array is sorted!
'
' Final optimized sorted array:
' 18 24 31 42 48 56 67 73 89 95
'
' === Algorithm Analysis ===
' Bubble Sort Characteristics:
' - Time Complexity: O(n²) in worst and average cases
' - Time Complexity: O(n) in best case (already sorted)
' - Space Complexity: O(1) - in-place sorting
' - Stable: Yes (maintains relative order of equal elements)
' - Adaptive: Yes (performs better on partially sorted arrays)
'
' Bubble sort demonstration complete!
' ============================================================================ 