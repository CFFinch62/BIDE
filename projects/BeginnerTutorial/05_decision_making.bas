REM ========================================
REM BASIC Programming Tutorial - Lesson 5
REM Decision Making (IF Statements)
REM ========================================

PRINT "Lesson 5: Decision Making"
PRINT "========================="
PRINT

PRINT "Making Decisions in Programs"
PRINT "Programs often need to make choices based on conditions."
PRINT "This is like asking questions and doing different things"
PRINT "depending on the answer."
PRINT

REM Simple IF statement
PRINT "Simple IF Statements:"
PRINT "===================="

age = 18

PRINT "Let's check if someone can vote (age >= 18)"
PRINT "Age ="; age

IF age >= 18 THEN
    PRINT "You can vote!"
END IF

PRINT

REM IF-ELSE statement
PRINT "IF-ELSE Statements:"
PRINT "=================="

temperature = 75

PRINT "Temperature is"; temperature; "degrees"

IF temperature > 80 THEN
    PRINT "It's hot outside!"
ELSE
    PRINT "It's not too hot."
END IF

PRINT

REM Multiple conditions with ELSEIF
PRINT "Multiple Conditions (ELSEIF):"
PRINT "============================="

score = 85

PRINT "Test score:"; score

IF score >= 90 THEN
    PRINT "Grade: A - Excellent!"
ELSEIF score >= 80 THEN
    PRINT "Grade: B - Good job!"
ELSEIF score >= 70 THEN
    PRINT "Grade: C - Satisfactory"
ELSEIF score >= 60 THEN
    PRINT "Grade: D - Needs improvement"
ELSE
    PRINT "Grade: F - Please study more"
END IF

PRINT

REM Logical operators
PRINT "Logical Operators:"
PRINT "=================="

age2 = 25
hasLicense = 1

PRINT "Age:"; age2; ", Has License:"; hasLicense; "(1=yes, 0=no)"

IF age2 >= 16 AND hasLicense = 1 THEN
    PRINT "Can drive a car!"
ELSE
    PRINT "Cannot drive yet."
END IF

PRINT

REM OR operator
weather$ = "sunny"
temperature2 = 70

PRINT "Weather: " + weather$ + ", Temperature:"; temperature2

IF weather$ = "sunny" OR temperature2 > 75 THEN
    PRINT "Good day for outdoor activities!"
ELSE
    PRINT "Maybe stay inside today."
END IF

PRINT

REM NOT operator
isRaining = 0

PRINT "Is it raining?"; isRaining; "(1=yes, 0=no)"

IF NOT isRaining THEN
    PRINT "No umbrella needed!"
ELSE
    PRINT "Don't forget your umbrella!"
END IF

PRINT

REM Interactive example
PRINT "Interactive Example - Number Guessing:"
PRINT "====================================="

secretNumber = 7

INPUT "Guess a number between 1 and 10: "; guess

IF guess = secretNumber THEN
    PRINT "Congratulations! You guessed it!"
ELSEIF guess < secretNumber THEN
    PRINT "Too low! The number was"; secretNumber
ELSE
    PRINT "Too high! The number was"; secretNumber
END IF

PRINT

REM Complex conditions
PRINT "Complex Conditions:"
PRINT "=================="

INPUT "Enter your age: "; userAge
INPUT "Do you have a student ID? (1=yes, 0=no): "; hasStudentID

IF userAge < 18 THEN
    PRINT "Child ticket: $5"
ELSEIF userAge >= 65 THEN
    PRINT "Senior ticket: $8"
ELSEIF hasStudentID = 1 THEN
    PRINT "Student ticket: $10"
ELSE
    PRINT "Adult ticket: $15"
END IF

PRINT

REM Nested IF statements
PRINT "Nested IF Statements:"
PRINT "===================="

INPUT "Enter a number: "; number

IF number > 0 THEN
    PRINT "The number is positive."
    IF number MOD 2 = 0 THEN
        PRINT "It's also even."
    ELSE
        PRINT "It's also odd."
    END IF
ELSEIF number < 0 THEN
    PRINT "The number is negative."
ELSE
    PRINT "The number is zero."
END IF

PRINT

PRINT "Key Concepts from this lesson:"
PRINT "1. IF statements make decisions based on conditions"
PRINT "2. Use ELSE for alternative actions"
PRINT "3. Use ELSEIF for multiple conditions"
PRINT "4. Logical operators: AND, OR, NOT"
PRINT "5. Comparison operators: =, <, >, <=, >=, <>"
PRINT "6. You can nest IF statements inside other IF statements"
PRINT

PRINT "Press Enter to finish this lesson..."
INPUT dummy$ 