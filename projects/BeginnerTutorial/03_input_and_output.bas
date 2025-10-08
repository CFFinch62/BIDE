REM ========================================
REM BASIC Programming Tutorial - Lesson 3
REM Input and Output
REM ========================================

PRINT "Lesson 3: Input and Output"
PRINT "=========================="
PRINT

PRINT "Communication with the User"
PRINT "Programs need to communicate with users:"
PRINT "- OUTPUT: Showing information to the user (PRINT)"
PRINT "- INPUT: Getting information from the user (INPUT)"
PRINT

REM PRINT statement variations
PRINT "Different ways to use PRINT:"
PRINT "1. Simple text:"
PRINT "   Hello, World!"
PRINT

PRINT "2. Numbers:"
PRINT "  "; 42
PRINT "  "; 3.14159
PRINT

PRINT "3. Variables:"
message$ = "Welcome to BASIC!"
number = 100
PRINT "   " + message$
PRINT "   The number is"; number
PRINT

PRINT "4. Multiple items on one line:"
PRINT "   Name: John"; "   Age: 25"; "   Score: 95"
PRINT

PRINT "5. Using semicolons vs commas:"
PRINT "   With semicolons: "; "A"; "B"; "C"
PRINT "   With commas: ", "X", "Y", "Z"
PRINT

REM INPUT statement examples
PRINT "Getting Input from Users:"
PRINT

PRINT "Simple input:"
INPUT "Enter your favorite color: "; color$
PRINT "You chose: " + color$
PRINT

PRINT "Input with numbers:"
INPUT "Enter your lucky number: "; luckyNum
PRINT "Your lucky number is"; luckyNum
PRINT

PRINT "Multiple inputs:"
INPUT "Enter your first name: "; first$
INPUT "Enter your last name: "; last$
INPUT "Enter your birth year: "; birthYear

currentYear = 2024
age = currentYear - birthYear

PRINT
PRINT "Hello, " + first$ + " " + last$ + "!"
PRINT "You are approximately"; age; "years old."
PRINT

REM Formatting output
PRINT "Formatting Your Output:"
PRINT

score1 = 85
score2 = 92
score3 = 78
average = (score1 + score2 + score3) / 3

PRINT "Test Scores Report"
PRINT "=================="
PRINT "Test 1:"; score1
PRINT "Test 2:"; score2  
PRINT "Test 3:"; score3
PRINT "Average:"; INT(average * 100) / 100
PRINT

REM Interactive example
PRINT "Let's create a simple calculator!"
PRINT

INPUT "Enter first number: "; num1
INPUT "Enter second number: "; num2

sum = num1 + num2
difference = num1 - num2
product = num1 * num2
quotient = num1 / num2

PRINT
PRINT "Calculator Results:"
PRINT "==================="
PRINT num1; " + "; num2; " = "; sum
PRINT num1; " - "; num2; " = "; difference
PRINT num1; " * "; num2; " = "; product
PRINT num1; " / "; num2; " = "; quotient
PRINT

PRINT "Key Concepts from this lesson:"
PRINT "1. PRINT displays information to users"
PRINT "2. INPUT gets information from users"
PRINT "3. Use semicolons (;) to print items close together"
PRINT "4. Use commas (,) to print items with spacing"
PRINT "5. Combine text and numbers in output"
PRINT "6. Always give clear prompts for input"
PRINT

PRINT "Press Enter to finish this lesson..."
INPUT dummy$ 