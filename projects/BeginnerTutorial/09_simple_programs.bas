REM ========================================
REM BASIC Programming Tutorial - Lesson 9
REM Simple Complete Programs
REM ========================================

PRINT "Lesson 9: Simple Complete Programs"
PRINT "=================================="
PRINT

PRINT "Putting It All Together"
PRINT "Now that you've learned the basics, let's create some"
PRINT "complete programs that use everything you've learned!"
PRINT

REM Program 1: Simple Calculator
PRINT "Program 1: Simple Calculator"
PRINT "============================"

PRINT "This calculator can add, subtract, multiply, and divide."
PRINT

INPUT "Enter first number: "; num1
INPUT "Enter second number: "; num2

PRINT
PRINT "Choose an operation:"
PRINT "1. Addition (+)"
PRINT "2. Subtraction (-)"
PRINT "3. Multiplication (*)"
PRINT "4. Division (/)"
PRINT

INPUT "Enter your choice (1-4): "; choice

PRINT
IF choice = 1 THEN
    result = num1 + num2
    PRINT num1; " + "; num2; " = "; result
ELSEIF choice = 2 THEN
    result = num1 - num2
    PRINT num1; " - "; num2; " = "; result
ELSEIF choice = 3 THEN
    result = num1 * num2
    PRINT num1; " * "; num2; " = "; result
ELSEIF choice = 4 THEN
    IF num2 <> 0 THEN
        result = num1 / num2
        PRINT num1; " / "; num2; " = "; result
    ELSE
        PRINT "Error: Cannot divide by zero!"
    END IF
ELSE
    PRINT "Invalid choice!"
END IF

PRINT
PRINT "Press Enter to continue to the next program..."
INPUT dummy$

REM Program 2: Number Guessing Game
PRINT
PRINT "Program 2: Number Guessing Game"
PRINT "==============================="

secretNumber = INT(RND * 100) + 1
attempts = 0
maxAttempts = 7
guessed = 0

PRINT "I'm thinking of a number between 1 and 100."
PRINT "You have"; maxAttempts; "attempts to guess it!"
PRINT

WHILE attempts < maxAttempts AND guessed = 0
    attempts = attempts + 1
    PRINT "Attempt"; attempts; "of"; maxAttempts
    INPUT "Enter your guess: "; guess
    
    IF guess = secretNumber THEN
        PRINT "Congratulations! You guessed it!"
        PRINT "The number was"; secretNumber
        PRINT "You got it in"; attempts; "attempts!"
        guessed = 1
    ELSEIF guess < secretNumber THEN
        PRINT "Too low!"
        IF attempts < maxAttempts THEN
            PRINT "Try a higher number."
        END IF
    ELSE
        PRINT "Too high!"
        IF attempts < maxAttempts THEN
            PRINT "Try a lower number."
        END IF
    END IF
    PRINT
WEND

IF guessed = 0 THEN
    PRINT "Sorry! You've used all your attempts."
    PRINT "The number was"; secretNumber
END IF

PRINT
PRINT "Press Enter to continue to the next program..."
INPUT dummy$

REM Program 3: Grade Calculator
PRINT
PRINT "Program 3: Grade Calculator"
PRINT "==========================="

INPUT "How many test scores do you have? "; numTests

IF numTests <= 0 THEN
    PRINT "Invalid number of tests!"
ELSE
    DIM scores(numTests - 1)
    total = 0
    
    PRINT "Enter your test scores:"
    FOR i = 0 TO numTests - 1
        INPUT "Test " + STR$(i + 1) + " score: "; scores(i)
        total = total + scores(i)
    NEXT i
    
    average = total / numTests
    
    PRINT
    PRINT "Grade Report:"
    PRINT "============="
    FOR i = 0 TO numTests - 1
        PRINT "Test"; i + 1; ":"; scores(i)
    NEXT i
    
    PRINT
    PRINT "Total points:"; total
    PRINT "Average:"; INT(average * 100) / 100
    
    IF average >= 90 THEN
        letterGrade$ = "A"
    ELSEIF average >= 80 THEN
        letterGrade$ = "B"
    ELSEIF average >= 70 THEN
        letterGrade$ = "C"
    ELSEIF average >= 60 THEN
        letterGrade$ = "D"
    ELSE
        letterGrade$ = "F"
    END IF
    
    PRINT "Letter Grade: " + letterGrade$
END IF

PRINT
PRINT "Press Enter to continue to the next program..."
INPUT dummy$

REM Program 4: Text Adventure Game
PRINT
PRINT "Program 4: Simple Text Adventure"
PRINT "================================"

playerName$ = ""
WHILE LEN(playerName$) = 0
    INPUT "What is your name, brave adventurer? "; playerName$
WEND

PRINT
PRINT "Welcome, " + playerName$ + "!"
PRINT "You find yourself at the entrance of a mysterious cave."
PRINT

health = 100
hasKey = 0
hasTreasure = 0

PRINT "Your adventure begins..."
PRINT

REM Game loop
gameOver = 0
WHILE gameOver = 0
    PRINT "You are standing in a dark cave."
    PRINT "Health:"; health
    IF hasKey = 1 THEN PRINT "You have a golden key."
    IF hasTreasure = 1 THEN PRINT "You have found treasure!"
    PRINT
    
    PRINT "What do you want to do?"
    PRINT "1. Go deeper into the cave"
    PRINT "2. Search for items"
    PRINT "3. Rest and recover health"
    PRINT "4. Leave the cave"
    PRINT
    
    INPUT "Enter your choice (1-4): "; action
    PRINT
    
    IF action = 1 THEN
        IF hasKey = 1 THEN
            PRINT "You use the golden key to unlock a secret chamber!"
            PRINT "Inside, you find a chest full of treasure!"
            hasTreasure = 1
            PRINT "Congratulations! You have completed your quest!"
            gameOver = 1
        ELSE
            PRINT "You encounter a locked door. You need a key!"
            damage = INT(RND * 20) + 10
            health = health - damage
            PRINT "A monster attacks you! You lose"; damage; "health."
            IF health <= 0 THEN
                PRINT "You have been defeated! Game Over."
                gameOver = 1
            END IF
        END IF
        
    ELSEIF action = 2 THEN
        IF hasKey = 0 THEN
            findChance = INT(RND * 100) + 1
            IF findChance <= 30 THEN
                PRINT "You found a golden key!"
                hasKey = 1
            ELSE
                PRINT "You search but find nothing useful."
            END IF
        ELSE
            PRINT "You already have the key."
        END IF
        
    ELSEIF action = 3 THEN
        healing = INT(RND * 30) + 20
        health = health + healing
        IF health > 100 THEN health = 100
        PRINT "You rest and recover"; healing; "health."
        PRINT "Current health:"; health
        
    ELSEIF action = 4 THEN
        PRINT "You leave the cave."
        IF hasTreasure = 1 THEN
            PRINT "You return home wealthy and famous!"
        ELSE
            PRINT "You return home empty-handed but alive."
        END IF
        gameOver = 1
        
    ELSE
        PRINT "Invalid choice! Try again."
    END IF
    
    PRINT
    IF gameOver = 0 THEN
        PRINT "Press Enter to continue..."
        INPUT dummy$
        PRINT
    END IF
WEND

PRINT
PRINT "Thanks for playing, " + playerName$ + "!"
PRINT

PRINT "Press Enter to continue to the final program..."
INPUT dummy$

REM Program 5: Simple Database
PRINT
PRINT "Program 5: Simple Contact Database"
PRINT "=================================="

DIM contactNames$(9)
DIM contactPhones$(9)
numContacts = 0

PRINT "Welcome to your contact database!"
PRINT

REM Database loop
done = 0
WHILE done = 0
    PRINT "Contact Database Menu:"
    PRINT "1. Add a contact"
    PRINT "2. View all contacts"
    PRINT "3. Search for a contact"
    PRINT "4. Exit"
    PRINT
    
    INPUT "Enter your choice (1-4): "; menuChoice
    PRINT
    
    IF menuChoice = 1 THEN
        IF numContacts < 10 THEN
            INPUT "Enter contact name: "; newName$
            INPUT "Enter phone number: "; newPhone$
            
            contactNames$(numContacts) = newName$
            contactPhones$(numContacts) = newPhone$
            numContacts = numContacts + 1
            
            PRINT "Contact added successfully!"
        ELSE
            PRINT "Database is full! (Maximum 10 contacts)"
        END IF
        
    ELSEIF menuChoice = 2 THEN
        IF numContacts = 0 THEN
            PRINT "No contacts in database."
        ELSE
            PRINT "All Contacts:"
            PRINT "============="
            FOR i = 0 TO numContacts - 1
                PRINT STR$(i + 1) + ". " + contactNames$(i) + " - " + contactPhones$(i)
            NEXT i
        END IF
        
    ELSEIF menuChoice = 3 THEN
        IF numContacts = 0 THEN
            PRINT "No contacts to search."
        ELSE
            INPUT "Enter name to search for: "; searchName$
            found = 0
            
            FOR i = 0 TO numContacts - 1
                IF UCASE$(contactNames$(i)) = UCASE$(searchName$) THEN
                    PRINT "Found: " + contactNames$(i) + " - " + contactPhones$(i)
                    found = 1
                END IF
            NEXT i
            
            IF found = 0 THEN
                PRINT "Contact not found."
            END IF
        END IF
        
    ELSEIF menuChoice = 4 THEN
        PRINT "Goodbye!"
        done = 1
        
    ELSE
        PRINT "Invalid choice! Please try again."
    END IF
    
    PRINT
    IF done = 0 THEN
        PRINT "Press Enter to continue..."
        INPUT dummy$
        PRINT
    END IF
WEND

PRINT
PRINT "Congratulations!"
PRINT "You have completed all the tutorial programs!"
PRINT
PRINT "Key Programming Concepts You've Learned:"
PRINT "1. Variables and data types"
PRINT "2. Input and output"
PRINT "3. Mathematical operations"
PRINT "4. Decision making (IF statements)"
PRINT "5. Loops and repetition"
PRINT "6. String manipulation"
PRINT "7. Arrays and data structures"
PRINT "8. Program structure and flow"
PRINT "9. User interaction and validation"
PRINT "10. Problem solving with code"
PRINT
PRINT "You're now ready to create your own BASIC programs!"
PRINT
PRINT "Press Enter to finish the tutorial..."
INPUT dummy$ 