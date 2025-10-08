REM ========================================
REM BASIC Programming Tutorial - Lesson 6
REM Loops and Repetition
REM ========================================

PRINT "Lesson 6: Loops and Repetition"
PRINT "=============================="
PRINT

PRINT "What are Loops?"
PRINT "Loops let you repeat code multiple times."
PRINT "Instead of writing the same code over and over,"
PRINT "you can use loops to do it automatically!"
PRINT

REM FOR loops
PRINT "FOR Loops:"
PRINT "=========="
PRINT "FOR loops repeat a specific number of times."
PRINT

PRINT "Counting from 1 to 5:"
FOR i = 1 TO 5
    PRINT "Count:"; i
NEXT i

PRINT

PRINT "Counting by 2s from 0 to 10:"
FOR i = 0 TO 10 STEP 2
    PRINT i;
NEXT i
PRINT
PRINT

PRINT "Counting backwards from 10 to 1:"
FOR i = 10 TO 1 STEP -1
    PRINT i;
NEXT i
PRINT
PRINT

REM Nested FOR loops
PRINT "Nested FOR Loops:"
PRINT "================="
PRINT "You can put loops inside other loops!"
PRINT

PRINT "Multiplication table (3x3):"
FOR row = 1 TO 3
    FOR col = 1 TO 3
        result = row * col
        PRINT result;
    NEXT col
    PRINT
NEXT row
PRINT

REM WHILE loops
PRINT "WHILE Loops:"
PRINT "============"
PRINT "WHILE loops repeat as long as a condition is true."
PRINT

counter = 1
PRINT "Counting with WHILE (1 to 5):"
WHILE counter <= 5
    PRINT "Counter:"; counter
    counter = counter + 1
WEND

PRINT

REM DO loops
PRINT "DO Loops:"
PRINT "========="
PRINT "DO loops are another way to repeat code."
PRINT

number = 1
PRINT "Powers of 2 (up to 64):"
DO
    PRINT number;
    number = number * 2
LOOP UNTIL number > 64
PRINT
PRINT

REM Interactive example with loops
PRINT "Interactive Example - Guessing Game:"
PRINT "==================================="

secretNum = INT(RND * 10) + 1
attempts = 0
maxAttempts = 3

PRINT "I'm thinking of a number between 1 and 10."
PRINT "You have"; maxAttempts; "attempts to guess it!"
PRINT

FOR attempt = 1 TO maxAttempts
    INPUT "Enter your guess: "; userGuess
    attempts = attempts + 1

    IF userGuess = secretNum THEN
        PRINT "Congratulations! You guessed it in"; attempts; "attempts!"
        EXIT FOR
    ELSEIF userGuess < secretNum THEN
        PRINT "Too low!"
    ELSE
        PRINT "Too high!"
    END IF

    IF attempt < maxAttempts THEN
        PRINT "Try again!"
    END IF
NEXT attempt

IF userGuess <> secretNum THEN
    PRINT "Sorry! The number was"; secretNum
END IF

PRINT

REM Practical examples
PRINT "Practical Examples:"
PRINT "=================="

PRINT "1. Sum of numbers from 1 to 10:"
sum = 0
FOR i = 1 TO 10
    sum = sum + i
NEXT i
PRINT "Sum ="; sum
PRINT

PRINT "2. Factorial of 5 (5! = 5*4*3*2*1):"
factorial = 1
FOR i = 1 TO 5
    factorial = factorial * i
NEXT i
PRINT "5! ="; factorial
PRINT

PRINT "3. Finding even numbers from 1 to 20:"
FOR i = 1 TO 20
    IF i MOD 2 = 0 THEN
        PRINT i;
    END IF
NEXT i
PRINT
PRINT

PRINT "4. Simple pattern:"
FOR row = 1 TO 5
    FOR col = 1 TO row
        PRINT "*";
    NEXT col
    PRINT
NEXT row
PRINT

REM User input validation with loops
PRINT "Input Validation Example:"
PRINT "========================"

validInput = 0
WHILE validInput = 0
    INPUT "Enter a number between 1 and 100: "; userNum
    IF userNum >= 1 AND userNum <= 100 THEN
        PRINT "Thank you! You entered"; userNum
        validInput = 1
    ELSE
        PRINT "Invalid input. Please try again."
    END IF
WEND

PRINT

PRINT "Key Concepts from this lesson:"
PRINT "1. FOR loops repeat a specific number of times"
PRINT "2. Use STEP to change the increment (can be negative)"
PRINT "3. WHILE loops repeat while a condition is true"
PRINT "4. DO loops can check condition at start or end"
PRINT "5. Loops can be nested (loops inside loops)"
PRINT "6. Use loops for calculations, patterns, and validation"
PRINT

PRINT "Press Enter to finish this lesson..."
INPUT dummy$ 