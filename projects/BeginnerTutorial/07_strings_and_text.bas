REM ========================================
REM BASIC Programming Tutorial - Lesson 7
REM Strings and Text Processing
REM ========================================

PRINT "Lesson 7: Strings and Text Processing"
PRINT "====================================="
PRINT

PRINT "Working with Text"
PRINT "Text (called 'strings') is very important in programming."
PRINT "BASIC provides many functions to work with text."
PRINT

REM Basic string operations
PRINT "Basic String Operations:"
PRINT "======================="

firstName$ = "John"
lastName$ = "Smith"
fullName$ = firstName$ + " " + lastName$

PRINT "firstName$ = " + CHR$(34) + firstName$ + CHR$(34)
PRINT "lastName$ = " + CHR$(34) + lastName$ + CHR$(34)
PRINT "fullName$ = " + CHR$(34) + fullName$ + CHR$(34)
PRINT

REM String length
PRINT "String Length:"
PRINT "============="

message$ = "Hello, World!"
length = LEN(message$)

PRINT "Message: " + CHR$(34) + message$ + CHR$(34)
PRINT "Length:"; length; "characters"
PRINT

REM Extracting parts of strings
PRINT "Extracting Parts of Strings:"
PRINT "============================"

text$ = "Programming"

PRINT "Original text: " + CHR$(34) + text$ + CHR$(34)
PRINT "LEFT$(text$, 4) = " + CHR$(34) + LEFT$(text$, 4) + CHR$(34)
PRINT "RIGHT$(text$, 4) = " + CHR$(34) + RIGHT$(text$, 4) + CHR$(34)
PRINT "MID$(text$, 3, 4) = " + CHR$(34) + MID$(text$, 3, 4) + CHR$(34)
PRINT

REM Finding text within text
PRINT "Finding Text Within Text:"
PRINT "========================"

sentence$ = "The quick brown fox"
searchWord$ = "brown"
position = INSTR(sentence$, searchWord$)

PRINT "Sentence: " + CHR$(34) + sentence$ + CHR$(34)
PRINT "Looking for: " + CHR$(34) + searchWord$ + CHR$(34)
PRINT "Found at position:"; position
PRINT

REM Converting between text and numbers
PRINT "Converting Between Text and Numbers:"
PRINT "==================================="

number = 123
numberAsText$ = STR$(number)
textNumber$ = "456"
textAsNumber = VAL(textNumber$)

PRINT "Number"; number; "as text: " + CHR$(34) + numberAsText$ + CHR$(34)
PRINT "Text " + CHR$(34) + textNumber$ + CHR$(34) + " as number:"; textAsNumber
PRINT

REM Character codes
PRINT "Character Codes (ASCII):"
PRINT "======================="

letter$ = "A"
code = ASC(letter$)
backToLetter$ = CHR$(code)

PRINT "Letter " + CHR$(34) + letter$ + CHR$(34) + " has ASCII code:"; code
PRINT "ASCII code"; code; "is letter: " + CHR$(34) + backToLetter$ + CHR$(34)
PRINT

REM Case conversion
PRINT "Case Conversion:"
PRINT "==============="

mixedCase$ = "Hello World"
upperCase$ = UCASE$(mixedCase$)

PRINT "Original: " + CHR$(34) + mixedCase$ + CHR$(34)
PRINT "Uppercase: " + CHR$(34) + upperCase$ + CHR$(34)
PRINT

REM Creating repeated characters
PRINT "Creating Repeated Characters:"
PRINT "============================"

spaces$ = SPACE$(5)
stars$ = STRING$(10, "*")

PRINT "5 spaces between arrows: >" + spaces$ + "<"
PRINT "10 stars: " + stars$
PRINT

REM Trimming whitespace
PRINT "Trimming Whitespace:"
PRINT "==================="

messyText$ = "   Hello World   "
leftTrimmed$ = LTRIM$(messyText$)
rightTrimmed$ = RTRIM$(messyText$)

PRINT "Original: >" + messyText$ + "<"
PRINT "Left trimmed: >" + leftTrimmed$ + "<"
PRINT "Right trimmed: >" + rightTrimmed$ + "<"
PRINT

REM Interactive string example
PRINT "Interactive Example - Name Formatter:"
PRINT "===================================="

INPUT "Enter your first name: "; userFirst$
INPUT "Enter your last name: "; userLast$

REM Convert to proper case (first letter uppercase)
IF LEN(userFirst$) > 0 THEN
    firstChar$ = LEFT$(userFirst$, 1)
    restOfFirst$ = RIGHT$(userFirst$, LEN(userFirst$) - 1)
    properFirst$ = UCASE$(firstChar$) + restOfFirst$
ELSE
    properFirst$ = userFirst$
END IF

IF LEN(userLast$) > 0 THEN
    firstChar$ = LEFT$(userLast$, 1)
    restOfLast$ = RIGHT$(userLast$, LEN(userLast$) - 1)
    properLast$ = UCASE$(firstChar$) + restOfLast$
ELSE
    properLast$ = userLast$
END IF

initials$ = LEFT$(properFirst$, 1) + "." + LEFT$(properLast$, 1) + "."
fullProperName$ = properFirst$ + " " + properLast$

PRINT
PRINT "Formatted Results:"
PRINT "=================="
PRINT "Full name: " + fullProperName$
PRINT "Initials: " + initials$
PRINT "Name length:"; LEN(fullProperName$); "characters"
PRINT

REM String comparison
PRINT "String Comparison:"
PRINT "=================="

password$ = "secret123"
INPUT "Enter password: "; userPassword$

IF userPassword$ = password$ THEN
    PRINT "Access granted!"
ELSE
    PRINT "Access denied!"
END IF

PRINT

REM Building strings with loops
PRINT "Building Strings with Loops:"
PRINT "============================"

alphabet$ = ""
FOR i = 65 TO 90
    alphabet$ = alphabet$ + CHR$(i)
NEXT i

PRINT "Alphabet: " + alphabet$
PRINT

countdown$ = ""
FOR i = 10 TO 1 STEP -1
    countdown$ = countdown$ + STR$(i) + " "
NEXT i
countdown$ = countdown$ + "Blast off!"

PRINT "Countdown: " + countdown$
PRINT

PRINT "Key Concepts from this lesson:"
PRINT "1. Use $ at end of variable names for strings"
PRINT "2. LEN() gets string length"
PRINT "3. LEFT$(), RIGHT$(), MID$() extract parts"
PRINT "4. INSTR() finds text within text"
PRINT "5. STR$() converts numbers to text"
PRINT "6. VAL() converts text to numbers"
PRINT "7. ASC() and CHR$() work with character codes"
PRINT "8. UCASE$() converts to uppercase"
PRINT "9. SPACE$() and STRING$() create repeated characters"
PRINT "10. LTRIM$() and RTRIM$() remove whitespace"
PRINT

PRINT "Press Enter to finish this lesson..."
INPUT dummy$ 