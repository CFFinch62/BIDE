REM ========================================
REM BASIC Programming Tutorial - Lesson 2
REM Variables and Data Types
REM ========================================

PRINT "Lesson 2: Variables and Data Types"
PRINT "=================================="
PRINT

REM Variables are like containers that store information
REM Think of them as labeled boxes where you can put things

PRINT "What are Variables?"
PRINT "Variables are containers that store data (information)."
PRINT "Like a box with a label, you can put things in and take them out."
PRINT

REM Let's create some variables
name$ = "Alice"
age = 25
height = 5.5
isStudent = 1

PRINT "Creating Variables:"
PRINT "name$ = " + CHR$(34) + name$ + CHR$(34)
PRINT "age ="; age
PRINT "height ="; height
PRINT "isStudent ="; isStudent
PRINT

PRINT "Data Types in BASIC:"
PRINT "1. Numbers (integers): 1, 2, 100, -5"
PRINT "2. Decimal numbers: 3.14, 2.5, -1.7"
PRINT "3. Text (strings): " + CHR$(34) + "Hello" + CHR$(34) + ", " + CHR$(34) + "World" + CHR$(34)
PRINT "4. True/False values: 1 (true) or 0 (false)"
PRINT

REM Variable naming rules
PRINT "Variable Naming Rules:"
PRINT "- Use letters and numbers"
PRINT "- Start with a letter"
PRINT "- Use $ at the end for text (strings)"
PRINT "- Examples: name$, age, score1, playerName$"
PRINT

REM Let's do some math with variables
num1 = 10
num2 = 5
result = num1 + num2

PRINT "Math with Variables:"
PRINT "num1 ="; num1
PRINT "num2 ="; num2
PRINT "result = num1 + num2 ="; result
PRINT

REM String operations
firstName$ = "John"
lastName$ = "Smith"
fullName$ = firstName$ + " " + lastName$

PRINT "Working with Text:"
PRINT "firstName$ = " + CHR$(34) + firstName$ + CHR$(34)
PRINT "lastName$ = " + CHR$(34) + lastName$ + CHR$(34)
PRINT "fullName$ = " + CHR$(34) + fullName$ + CHR$(34)
PRINT

PRINT "Try it yourself!"
PRINT "Enter your name:"
INPUT "What's your name? "; yourName$
PRINT "Enter your age:"
INPUT "How old are you? "; yourAge

PRINT
PRINT "Nice to meet you, " + yourName$ + "!"
PRINT "You are"; yourAge; "years old."
PRINT

PRINT "Key Concepts from this lesson:"
PRINT "1. Variables store data"
PRINT "2. Use $ for text variables"
PRINT "3. Numbers can be whole or decimal"
PRINT "4. You can do math with number variables"
PRINT "5. You can combine text with + operator"
PRINT

PRINT "Press Enter to finish this lesson..."
INPUT dummy$ 