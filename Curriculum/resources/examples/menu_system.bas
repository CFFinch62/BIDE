' ============================================================================
' MENU SYSTEM
' ============================================================================
' This program demonstrates SELECT CASE statements and program flow
' Shows: SELECT CASE, SUB procedures, user interface design
' ============================================================================

CLS
PRINT "=== Menu System ==="
PRINT ""

' Declare variables
DIM choice AS INTEGER
DIM continue AS INTEGER

continue = 1

DO WHILE continue = 1
    ' Display main menu
    PRINT ""
    PRINT "=== Main Menu ==="
    PRINT "1. Personal Information"
    PRINT "2. Temperature Converter"
    PRINT "3. Simple Math Quiz"
    PRINT "4. Display Help"
    PRINT "5. Exit"
    PRINT "Enter your choice (1-5): ";
    INPUT choice
    
    ' Process menu choice
    SELECT CASE choice
        CASE 1
            CALL PersonalInfo
        CASE 2
            CALL TemperatureConverter
        CASE 3
            CALL MathQuiz
        CASE 4
            CALL DisplayHelp
        CASE 5
            continue = 0
        CASE ELSE
            PRINT "Invalid choice! Please enter 1-5."
    END SELECT
LOOP

PRINT "Thank you for using the Menu System!"
END

' ============================================================================
' SUBROUTINES
' ============================================================================

SUB PersonalInfo
    ' Get and display personal information
    DIM name AS STRING * 30
    DIM age AS INTEGER
    
    PRINT ""
    PRINT "=== Personal Information ==="
    PRINT "Enter your name: ";
    INPUT name
    PRINT "Enter your age: ";
    INPUT age
    
    IF age < 0 THEN
        PRINT "Invalid age entered!"
    ELSE
        PRINT "Hello"; name; "!"
        PRINT "You are"; age; "years old."
        
        IF age < 18 THEN
            PRINT "You are a minor."
        ELSEIF age < 65 THEN
            PRINT "You are an adult."
        ELSE
            PRINT "You are a senior citizen."
        END IF
    END IF
END SUB

SUB TemperatureConverter
    ' Convert between Celsius and Fahrenheit
    DIM temp AS SINGLE
    DIM unit AS STRING * 1
    DIM converted AS SINGLE
    
    PRINT ""
    PRINT "=== Temperature Converter ==="
    PRINT "Enter temperature: ";
    INPUT temp
    PRINT "Enter unit (C for Celsius, F for Fahrenheit): ";
    INPUT unit
    
    SELECT CASE UCASE$(unit)
        CASE "C"
            converted = (temp * 9 / 5) + 32
            PRINT temp; "°C ="; INT(converted * 100 + .5) / 100; "°F"
        CASE "F"
            converted = (temp - 32) * 5 / 9
            PRINT temp; "°F ="; INT(converted * 100 + .5) / 100; "°C"
        CASE ELSE
            PRINT "Invalid unit! Use C or F."
    END SELECT
END SUB

SUB MathQuiz
    ' Simple math quiz with random numbers
    DIM num1 AS INTEGER
    DIM num2 AS INTEGER
    DIM answer AS INTEGER
    DIM userAnswer AS INTEGER
    DIM correct AS INTEGER
    
    PRINT ""
    PRINT "=== Math Quiz ==="
    
    RANDOMIZE TIMER
    num1 = INT(RND * 10) + 1
    num2 = INT(RND * 10) + 1
    answer = num1 + num2
    
    PRINT "What is"; num1; "+"; num2; "? ";
    INPUT userAnswer
    
    correct = (userAnswer = answer)
    
    IF correct THEN
        PRINT "Correct! Well done!"
    ELSE
        PRINT "Incorrect. The answer is"; answer
    END IF
END SUB

SUB DisplayHelp
    ' Display help information
    PRINT ""
    PRINT "=== Help ==="
    PRINT "This menu system demonstrates:"
    PRINT "- SELECT CASE statements for menu selection"
    PRINT "- SUB procedure calls for modular code"
    PRINT "- Input validation and error handling"
    PRINT "- User interface design"
    PRINT ""
    PRINT "Each menu option performs a different function:"
    PRINT "1. Collects and displays personal information"
    PRINT "2. Converts temperatures between units"
    PRINT "3. Presents a simple math quiz"
    PRINT "4. Shows this help information"
    PRINT "5. Exits the program"
END SUB

' ============================================================================
' EXPECTED OUTPUT:
' === Menu System ===
'
' === Main Menu ===
' 1. Personal Information
' 2. Temperature Converter
' 3. Simple Math Quiz
' 4. Display Help
' 5. Exit
' Enter your choice (1-5): 1
'
' === Personal Information ===
' Enter your name: John
' Enter your age: 25
' Hello John!
' You are 25 years old.
' You are an adult.
'
' === Main Menu ===
' 1. Personal Information
' 2. Temperature Converter
' 3. Simple Math Quiz
' 4. Display Help
' 5. Exit
' Enter your choice (1-5): 5
' Thank you for using the Menu System!
' ============================================================================ 