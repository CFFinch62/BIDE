REM ========================================
REM BASIC Programming Tutorial - Lesson 8
REM Arrays and Lists
REM ========================================

PRINT "Lesson 8: Arrays and Lists"
PRINT "=========================="
PRINT

PRINT "What are Arrays?"
PRINT "Arrays are like containers that can hold multiple values."
PRINT "Think of them as a list of numbered boxes where you can"
PRINT "store different items."
PRINT

REM Declaring arrays
PRINT "Declaring Arrays:"
PRINT "================"

DIM numbers(5)
DIM names$(3)
DIM scores(10)

PRINT "We just created three arrays:"
PRINT "- numbers(5): holds 6 numbers (0 to 5)"
PRINT "- names$(3): holds 4 text values (0 to 3)"
PRINT "- scores(10): holds 11 numbers (0 to 10)"
PRINT

REM Storing values in arrays
PRINT "Storing Values in Arrays:"
PRINT "========================"

numbers(0) = 10
numbers(1) = 20
numbers(2) = 30
numbers(3) = 40
numbers(4) = 50
numbers(5) = 60

names$(0) = "Alice"
names$(1) = "Bob"
names$(2) = "Charlie"
names$(3) = "Diana"

PRINT "Stored numbers: 10, 20, 30, 40, 50, 60"
PRINT "Stored names: Alice, Bob, Charlie, Diana"
PRINT

REM Reading values from arrays
PRINT "Reading Values from Arrays:"
PRINT "=========================="

PRINT "numbers(0) ="; numbers(0)
PRINT "numbers(2) ="; numbers(2)
PRINT "names$(1) = " + names$(1)
PRINT "names$(3) = " + names$(3)
PRINT

REM Using loops with arrays
PRINT "Using Loops with Arrays:"
PRINT "======================="

PRINT "All numbers in the array:"
FOR i = 0 TO 5
    PRINT "numbers("; i; ") ="; numbers(i)
NEXT i

PRINT

PRINT "All names in the array:"
FOR i = 0 TO 3
    PRINT "names$("; i; ") = " + names$(i)
NEXT i

PRINT

REM Practical example - test scores
PRINT "Practical Example - Test Scores:"
PRINT "==============================="

DIM testScores(4)

PRINT "Enter 5 test scores:"
FOR i = 0 TO 4
    INPUT "Score " + STR$(i + 1) + ": "; testScores(i)
NEXT i

PRINT
PRINT "Your test scores:"
total = 0
FOR i = 0 TO 4
    PRINT "Test"; i + 1; ":"; testScores(i)
    total = total + testScores(i)
NEXT i

average = total / 5
PRINT
PRINT "Total points:"; total
PRINT "Average score:"; average

REM Find highest and lowest scores
highest = testScores(0)
lowest = testScores(0)

FOR i = 1 TO 4
    IF testScores(i) > highest THEN
        highest = testScores(i)
    END IF
    IF testScores(i) < lowest THEN
        lowest = testScores(i)
    END IF
NEXT i

PRINT "Highest score:"; highest
PRINT "Lowest score:"; lowest
PRINT

REM String arrays example
PRINT "String Arrays Example - Shopping List:"
PRINT "====================================="

DIM shoppingList$(4)

shoppingList$(0) = "Milk"
shoppingList$(1) = "Bread"
shoppingList$(2) = "Eggs"
shoppingList$(3) = "Butter"
shoppingList$(4) = "Cheese"

PRINT "Shopping List:"
FOR i = 0 TO 4
    PRINT STR$(i + 1) + ". " + shoppingList$(i)
NEXT i

PRINT

REM Searching in arrays
PRINT "Searching in Arrays:"
PRINT "==================="

INPUT "What item are you looking for? "; searchItem$

found = 0
foundAt = -1

FOR i = 0 TO 4
    IF UCASE$(shoppingList$(i)) = UCASE$(searchItem$) THEN
        found = 1
        foundAt = i
    END IF
NEXT i

IF found = 1 THEN
    PRINT searchItem$ + " is item #" + STR$(foundAt + 1) + " on your list."
ELSE
    PRINT searchItem$ + " is not on your shopping list."
END IF

PRINT

REM Sorting arrays (simple bubble sort)
PRINT "Sorting Arrays:"
PRINT "=============="

DIM sortNumbers(4)
sortNumbers(0) = 64
sortNumbers(1) = 34
sortNumbers(2) = 25
sortNumbers(3) = 12
sortNumbers(4) = 90

PRINT "Original numbers:"
FOR i = 0 TO 4
    PRINT sortNumbers(i);
NEXT i
PRINT

REM Bubble sort algorithm
FOR i = 0 TO 3
    FOR j = 0 TO 3 - i
        IF sortNumbers(j) > sortNumbers(j + 1) THEN
            temp = sortNumbers(j)
            sortNumbers(j) = sortNumbers(j + 1)
            sortNumbers(j + 1) = temp
        END IF
    NEXT j
NEXT i

PRINT "Sorted numbers:"
FOR i = 0 TO 4
    PRINT sortNumbers(i);
NEXT i
PRINT
PRINT

REM Two-dimensional arrays
PRINT "Two-Dimensional Arrays (Tables):"
PRINT "==============================="

DIM table(2, 2)

REM Fill the table
FOR row = 0 TO 2
    FOR col = 0 TO 2
        table(row, col) = (row + 1) * (col + 1)
    NEXT col
NEXT row

PRINT "Multiplication table (3x3):"
FOR row = 0 TO 2
    FOR col = 0 TO 2
        PRINT table(row, col);
    NEXT col
    PRINT
NEXT row

PRINT

REM Interactive array example
PRINT "Interactive Example - Grade Book:"
PRINT "================================"

DIM studentNames$(2)
DIM studentGrades(2)

PRINT "Enter information for 3 students:"
FOR i = 0 TO 2
    INPUT "Student " + STR$(i + 1) + " name: "; studentNames$(i)
    INPUT "Student " + STR$(i + 1) + " grade: "; studentGrades(i)
NEXT i

PRINT
PRINT "Grade Report:"
PRINT "============="
classTotal = 0
FOR i = 0 TO 2
    PRINT studentNames$(i) + ": " + STR$(studentGrades(i))
    classTotal = classTotal + studentGrades(i)
NEXT i

classAverage = classTotal / 3
PRINT
PRINT "Class average:"; classAverage

PRINT

PRINT "Key Concepts from this lesson:"
PRINT "1. Arrays store multiple values in one variable"
PRINT "2. Use DIM to declare arrays"
PRINT "3. Array indices start at 0"
PRINT "4. Use loops to work with arrays efficiently"
PRINT "5. Arrays can hold numbers or strings"
PRINT "6. You can search, sort, and calculate with arrays"
PRINT "7. Two-dimensional arrays create tables"
PRINT "8. Arrays are perfect for lists of related data"
PRINT

PRINT "Press Enter to finish this lesson..."
INPUT dummy$ 