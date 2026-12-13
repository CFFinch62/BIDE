' ============================================================================
' NUMBER GUESSING GAME
' ============================================================================
' This program demonstrates control structures, loops, and random numbers
' Shows: RND function, DO-WHILE loops, IF-THEN-ELSE, INPUT validation
' ============================================================================

CLS
PRINT "=== Number Guessing Game ==="
PRINT "I'm thinking of a number between 1 and 100."
PRINT "You have 10 attempts to guess it."
PRINT ""

' Declare variables
DIM secretNumber AS INTEGER
DIM guess AS INTEGER
DIM attempts AS INTEGER
DIM maxAttempts AS INTEGER
DIM gameWon AS INTEGER

' Initialize game
maxAttempts = 10
attempts = 0
gameWon = 0

' Generate random number between 1 and 100
RANDOMIZE TIMER
secretNumber = INT(RND * 100) + 1

DO WHILE attempts < maxAttempts AND gameWon = 0
    attempts = attempts + 1
    PRINT "Attempt"; attempts; "of"; maxAttempts; ": ";
    INPUT guess
    
    ' Validate input
    IF guess < 1 OR guess > 100 THEN
        PRINT "Please enter a number between 1 and 100."
        attempts = attempts - 1  ' Don't count invalid attempts
    ELSE
        ' Check guess
        IF guess = secretNumber THEN
            PRINT "Congratulations! You guessed it in"; attempts; "attempts!"
            gameWon = 1
        ELSEIF guess < secretNumber THEN
            PRINT "Too low! Try a higher number."
        ELSE
            PRINT "Too high! Try a lower number."
        END IF
        
        ' Give hint every 3 attempts
        IF attempts MOD 3 = 0 AND gameWon = 0 THEN
            IF secretNumber MOD 2 = 0 THEN
                PRINT "Hint: The number is even."
            ELSE
                PRINT "Hint: The number is odd."
            END IF
        END IF
    END IF
    PRINT ""
LOOP

IF gameWon = 0 THEN
    PRINT "Game Over! The number was"; secretNumber
END IF

PRINT "Thanks for playing!"
END

' ============================================================================
' EXPECTED OUTPUT:
' === Number Guessing Game ===
' I'm thinking of a number between 1 and 100.
' You have 10 attempts to guess it.
'
' Attempt 1 of 10: 50
' Too high! Try a lower number.
'
' Attempt 2 of 10: 25
' Too low! Try a higher number.
'
' Attempt 3 of 10: 37
' Too low! Try a higher number.
' Hint: The number is even.
'
' Attempt 4 of 10: 42
' Congratulations! You guessed it in 4 attempts!
'
' Thanks for playing!
' ============================================================================ 