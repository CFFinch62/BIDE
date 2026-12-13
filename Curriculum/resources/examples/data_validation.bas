' ============================================================================
' DATA VALIDATION
' ============================================================================
' This program demonstrates comprehensive data validation
' Shows: Input validation, error handling, data verification
' ============================================================================

CLS
PRINT "=== Data Validation System ==="
PRINT "1. Numeric validation"
PRINT "2. String validation"
PRINT "3. Date validation"
PRINT "4. Email validation"
PRINT "5. Password validation"
PRINT "6. Form validation"
PRINT "Enter your choice (1-6): ";
INPUT choice

SELECT CASE choice
    CASE 1
        CALL NumericValidation
    CASE 2
        CALL StringValidation
    CASE 3
        CALL DateValidation
    CASE 4
        CALL EmailValidation
    CASE 5
        CALL PasswordValidation
    CASE 6
        CALL FormValidation
    CASE ELSE
        PRINT "Invalid choice! Using numeric validation."
        CALL NumericValidation
END SELECT

PRINT "Data validation demonstration complete!"
END

' ============================================================================
' SUBROUTINES
' ============================================================================

SUB NumericValidation
    ' Demonstrate numeric input validation
    DIM input AS STRING * 20
    DIM number AS SINGLE
    DIM valid AS INTEGER
    
    PRINT ""
    PRINT "=== Numeric Validation ==="
    
    PRINT "Enter a number: ";
    INPUT input
    
    ' Validate numeric input
    valid = IS_NUMERIC(input)
    
    IF valid = 1 THEN
        number = VAL(input)
        PRINT "Valid number:"; number
        
        ' Additional numeric checks
        IF number = INT(number) THEN
            PRINT "Type: Integer"
        ELSE
            PRINT "Type: Real number"
        END IF
        
        IF number > 0 THEN
            PRINT "Sign: Positive"
        ELSEIF number < 0 THEN
            PRINT "Sign: Negative"
        ELSE
            PRINT "Sign: Zero"
        END IF
        
        IF number >= 0 AND number <= 100 THEN
            PRINT "Range: Within 0-100"
        ELSE
            PRINT "Range: Outside 0-100"
        END IF
        
    ELSE
        PRINT "Error: Invalid numeric input!"
    END IF
    
    ' Range validation example
    PRINT ""
    PRINT "Enter a number between 1 and 50: ";
    INPUT input
    
    IF IS_NUMERIC(input) = 1 THEN
        number = VAL(input)
        IF number >= 1 AND number <= 50 THEN
            PRINT "Valid range:"; number
        ELSE
            PRINT "Error: Number must be between 1 and 50!"
        END IF
    ELSE
        PRINT "Error: Invalid numeric input!"
    END IF
END SUB

FUNCTION IS_NUMERIC(str AS STRING) AS INTEGER
    ' Check if string represents a valid number
    DIM i AS INTEGER
    DIM char AS STRING * 1
    DIM hasDigit AS INTEGER
    DIM hasDecimal AS INTEGER
    
    IF LEN(str) = 0 THEN
        IS_NUMERIC = 0
        EXIT FUNCTION
    END IF
    
    hasDigit = 0
    hasDecimal = 0
    
    FOR i = 1 TO LEN(str)
        char = MID$(str, i, 1)
        
        IF char >= "0" AND char <= "9" THEN
            hasDigit = 1
        ELSEIF char = "." AND hasDecimal = 0 THEN
            hasDecimal = 1
        ELSEIF char = "-" AND i = 1 THEN
            ' Allow negative sign at beginning
        ELSEIF char = "+" AND i = 1 THEN
            ' Allow positive sign at beginning
        ELSE
            IS_NUMERIC = 0
            EXIT FUNCTION
        END IF
    NEXT i
    
    IS_NUMERIC = hasDigit
END FUNCTION

SUB StringValidation
    ' Demonstrate string input validation
    DIM text AS STRING * 50
    
    PRINT ""
    PRINT "=== String Validation ==="
    
    PRINT "Enter text to validate: ";
    INPUT text
    
    PRINT "Text: '"; text; "'"
    PRINT "Length:"; LEN(text); "characters"
    
    ' Basic string checks
    IF LEN(text) = 0 THEN
        PRINT "Status: Empty string"
    ELSE
        PRINT "Status: Non-empty string"
    END IF
    
    IF IS_ALPHABETIC(text) = 1 THEN
        PRINT "Type: Alphabetic only"
    ELSEIF IS_ALPHANUMERIC(text) = 1 THEN
        PRINT "Type: Alphanumeric"
    ELSEIF IS_NUMERIC(text) = 1 THEN
        PRINT "Type: Numeric"
    ELSE
        PRINT "Type: Mixed characters"
    END IF
    
    ' Length validation
    IF LEN(text) < 3 THEN
        PRINT "Warning: String is too short (minimum 3 characters)"
    ELSEIF LEN(text) > 50 THEN
        PRINT "Warning: String is too long (maximum 50 characters)"
    ELSE
        PRINT "Length: Acceptable"
    END IF
    
    ' Case analysis
    DIM upper AS INTEGER
    DIM lower AS INTEGER
    
    upper = COUNT_UPPERCASE(text)
    lower = COUNT_LOWERCASE(text)
    
    PRINT "Uppercase letters:"; upper
    PRINT "Lowercase letters:"; lower
    
    IF upper = 0 AND lower > 0 THEN
        PRINT "Case: All lowercase"
    ELSEIF lower = 0 AND upper > 0 THEN
        PRINT "Case: All uppercase"
    ELSEIF upper > 0 AND lower > 0 THEN
        PRINT "Case: Mixed case"
    ELSE
        PRINT "Case: No letters"
    END IF
END SUB

FUNCTION IS_ALPHABETIC(str AS STRING) AS INTEGER
    ' Check if string contains only letters
    DIM i AS INTEGER
    DIM char AS STRING * 1
    
    IF LEN(str) = 0 THEN
        IS_ALPHABETIC = 0
        EXIT FUNCTION
    END IF
    
    FOR i = 1 TO LEN(str)
        char = MID$(str, i, 1)
        IF NOT IS_LETTER(char) AND char <> " " THEN
            IS_ALPHABETIC = 0
            EXIT FUNCTION
        END IF
    NEXT i
    
    IS_ALPHABETIC = 1
END FUNCTION

FUNCTION IS_ALPHANUMERIC(str AS STRING) AS INTEGER
    ' Check if string contains only letters and digits
    DIM i AS INTEGER
    DIM char AS STRING * 1
    
    IF LEN(str) = 0 THEN
        IS_ALPHANUMERIC = 0
        EXIT FUNCTION
    END IF
    
    FOR i = 1 TO LEN(str)
        char = MID$(str, i, 1)
        IF NOT IS_LETTER(char) AND NOT IS_DIGIT(char) AND char <> " " THEN
            IS_ALPHANUMERIC = 0
            EXIT FUNCTION
        END IF
    NEXT i
    
    IS_ALPHANUMERIC = 1
END FUNCTION

FUNCTION IS_LETTER(char AS STRING) AS INTEGER
    ' Check if character is a letter
    IS_LETTER = (char >= "A" AND char <= "Z") OR (char >= "a" AND char <= "z")
END FUNCTION

FUNCTION IS_DIGIT(char AS STRING) AS INTEGER
    ' Check if character is a digit
    IS_DIGIT = (char >= "0" AND char <= "9")
END FUNCTION

FUNCTION COUNT_UPPERCASE(str AS STRING) AS INTEGER
    ' Count uppercase letters
    DIM count AS INTEGER
    DIM i AS INTEGER
    DIM char AS STRING * 1
    
    count = 0
    FOR i = 1 TO LEN(str)
        char = MID$(str, i, 1)
        IF char >= "A" AND char <= "Z" THEN
            count = count + 1
        END IF
    NEXT i
    
    COUNT_UPPERCASE = count
END FUNCTION

FUNCTION COUNT_LOWERCASE(str AS STRING) AS INTEGER
    ' Count lowercase letters
    DIM count AS INTEGER
    DIM i AS INTEGER
    DIM char AS STRING * 1
    
    count = 0
    FOR i = 1 TO LEN(str)
        char = MID$(str, i, 1)
        IF char >= "a" AND char <= "z" THEN
            count = count + 1
        END IF
    NEXT i
    
    COUNT_LOWERCASE = count
END FUNCTION

SUB DateValidation
    ' Demonstrate date validation
    DIM day AS INTEGER
    DIM month AS INTEGER
    DIM year AS INTEGER
    
    PRINT ""
    PRINT "=== Date Validation ==="
    
    PRINT "Enter day (1-31): ";
    INPUT day
    PRINT "Enter month (1-12): ";
    INPUT month
    PRINT "Enter year (1900-2100): ";
    INPUT year
    
    ' Validate date components
    DIM validDay AS INTEGER
    DIM validMonth AS INTEGER
    DIM validYear AS INTEGER
    DIM validDate AS INTEGER
    
    validDay = (day >= 1 AND day <= 31)
    validMonth = (month >= 1 AND month <= 12)
    validYear = (year >= 1900 AND year <= 2100)
    
    IF validDay = 0 THEN
        PRINT "Error: Invalid day!"
    END IF
    
    IF validMonth = 0 THEN
        PRINT "Error: Invalid month!"
    END IF
    
    IF validYear = 0 THEN
        PRINT "Error: Invalid year!"
    END IF
    
    ' Check if date is valid
    validDate = IS_VALID_DATE(day, month, year)
    
    IF validDate = 1 THEN
        PRINT "Valid date:"; day; "/"; month; "/"; year
        
        ' Additional date information
        IF IS_LEAP_YEAR(year) = 1 THEN
            PRINT "Year: Leap year"
        ELSE
            PRINT "Year: Common year"
        END IF
        
        PRINT "Month:"; GET_MONTH_NAME(month)
        
    ELSE
        PRINT "Error: Invalid date combination!"
    END IF
END SUB

FUNCTION IS_VALID_DATE(day AS INTEGER, month AS INTEGER, year AS INTEGER) AS INTEGER
    ' Check if date combination is valid
    DIM daysInMonth AS INTEGER
    
    ' Basic range checks
    IF day < 1 OR month < 1 OR month > 12 OR year < 1900 OR year > 2100 THEN
        IS_VALID_DATE = 0
        EXIT FUNCTION
    END IF
    
    ' Get days in month
    daysInMonth = GET_DAYS_IN_MONTH(month, year)
    
    ' Check if day is valid for the month
    IS_VALID_DATE = (day <= daysInMonth)
END FUNCTION

FUNCTION GET_DAYS_IN_MONTH(month AS INTEGER, year AS INTEGER) AS INTEGER
    ' Get number of days in a month
    SELECT CASE month
        CASE 1, 3, 5, 7, 8, 10, 12
            GET_DAYS_IN_MONTH = 31
        CASE 4, 6, 9, 11
            GET_DAYS_IN_MONTH = 30
        CASE 2
            IF IS_LEAP_YEAR(year) = 1 THEN
                GET_DAYS_IN_MONTH = 29
            ELSE
                GET_DAYS_IN_MONTH = 28
            END IF
        CASE ELSE
            GET_DAYS_IN_MONTH = 0
    END SELECT
END FUNCTION

FUNCTION IS_LEAP_YEAR(year AS INTEGER) AS INTEGER
    ' Check if year is a leap year
    IS_LEAP_YEAR = ((year MOD 4 = 0 AND year MOD 100 <> 0) OR (year MOD 400 = 0))
END FUNCTION

FUNCTION GET_MONTH_NAME(month AS INTEGER) AS STRING
    ' Get month name
    SELECT CASE month
        CASE 1
            GET_MONTH_NAME = "January"
        CASE 2
            GET_MONTH_NAME = "February"
        CASE 3
            GET_MONTH_NAME = "March"
        CASE 4
            GET_MONTH_NAME = "April"
        CASE 5
            GET_MONTH_NAME = "May"
        CASE 6
            GET_MONTH_NAME = "June"
        CASE 7
            GET_MONTH_NAME = "July"
        CASE 8
            GET_MONTH_NAME = "August"
        CASE 9
            GET_MONTH_NAME = "September"
        CASE 10
            GET_MONTH_NAME = "October"
        CASE 11
            GET_MONTH_NAME = "November"
        CASE 12
            GET_MONTH_NAME = "December"
        CASE ELSE
            GET_MONTH_NAME = "Invalid"
    END SELECT
END FUNCTION

SUB EmailValidation
    ' Demonstrate email validation
    DIM email AS STRING * 50
    
    PRINT ""
    PRINT "=== Email Validation ==="
    
    PRINT "Enter email address: ";
    INPUT email
    
    PRINT "Email: '"; email; "'"
    
    ' Validate email format
    IF IS_VALID_EMAIL(email) = 1 THEN
        PRINT "Status: Valid email format"
        
        ' Extract components
        DIM username AS STRING * 30
        DIM domain AS STRING * 30
        CALL EXTRACT_EMAIL_PARTS(email, username, domain)
        
        PRINT "Username:"; username
        PRINT "Domain:"; domain
        
        ' Additional checks
        IF LEN(username) < 3 THEN
            PRINT "Warning: Username is very short"
        END IF
        
        IF LEN(domain) < 5 THEN
            PRINT "Warning: Domain is very short"
        END IF
        
    ELSE
        PRINT "Status: Invalid email format"
        PRINT "Requirements:"
        PRINT "- Must contain @ symbol"
        PRINT "- Username before @"
        PRINT "- Domain after @"
        PRINT "- No spaces allowed"
    END IF
END SUB

FUNCTION IS_VALID_EMAIL(email AS STRING) AS INTEGER
    ' Check if email format is valid
    DIM atPosition AS INTEGER
    DIM username AS STRING * 30
    DIM domain AS STRING * 30
    
    ' Check for @ symbol
    atPosition = INSTR(email, "@")
    
    IF atPosition = 0 THEN
        IS_VALID_EMAIL = 0
        EXIT FUNCTION
    END IF
    
    ' Extract username and domain
    username = LEFT$(email, atPosition - 1)
    domain = MID$(email, atPosition + 1)
    
    ' Basic validation
    IF LEN(username) < 1 OR LEN(domain) < 1 THEN
        IS_VALID_EMAIL = 0
        EXIT FUNCTION
    END IF
    
    ' Check for spaces
    IF INSTR(email, " ") > 0 THEN
        IS_VALID_EMAIL = 0
        EXIT FUNCTION
    END IF
    
    ' Check for multiple @ symbols
    DIM atCount AS INTEGER
    atCount = COUNT_CHAR(email, "@")
    
    IF atCount <> 1 THEN
        IS_VALID_EMAIL = 0
        EXIT FUNCTION
    END IF
    
    IS_VALID_EMAIL = 1
END FUNCTION

SUB EXTRACT_EMAIL_PARTS(email AS STRING, username AS STRING, domain AS STRING)
    ' Extract username and domain from email
    DIM atPosition AS INTEGER
    
    atPosition = INSTR(email, "@")
    
    IF atPosition > 0 THEN
        username = LEFT$(email, atPosition - 1)
        domain = MID$(email, atPosition + 1)
    ELSE
        username = ""
        domain = ""
    END IF
END SUB

FUNCTION COUNT_CHAR(str AS STRING, char AS STRING) AS INTEGER
    ' Count occurrences of character in string
    DIM count AS INTEGER
    DIM i AS INTEGER
    DIM strChar AS STRING * 1
    
    count = 0
    FOR i = 1 TO LEN(str)
        strChar = MID$(str, i, 1)
        IF strChar = char THEN
            count = count + 1
        END IF
    NEXT i
    
    COUNT_CHAR = count
END FUNCTION

SUB PasswordValidation
    ' Demonstrate password validation
    DIM password AS STRING * 30
    
    PRINT ""
    PRINT "=== Password Validation ==="
    
    PRINT "Enter password: ";
    INPUT password
    
    PRINT "Password: '"; password; "'"
    
    ' Validate password strength
    DIM score AS INTEGER
    DIM feedback AS STRING * 50
    
    score = CALCULATE_PASSWORD_STRENGTH(password, feedback)
    
    PRINT "Password strength:"; score; "/10"
    PRINT "Feedback:"; feedback
    
    ' Detailed analysis
    CALL ANALYZE_PASSWORD(password)
    
    ' Recommendations
    IF score < 5 THEN
        PRINT "Recommendations:"
        PRINT "- Use at least 8 characters"
        PRINT "- Include uppercase and lowercase letters"
        PRINT "- Include numbers and special characters"
        PRINT "- Avoid common words"
    END IF
END SUB

FUNCTION CALCULATE_PASSWORD_STRENGTH(password AS STRING, feedback AS STRING) AS INTEGER
    ' Calculate password strength score
    DIM score AS INTEGER
    DIM hasUpper AS INTEGER
    DIM hasLower AS INTEGER
    DIM hasDigit AS INTEGER
    DIM hasSpecial AS INTEGER
    DIM length AS INTEGER
    
    score = 0
    length = LEN(password)
    
    ' Length check
    IF length >= 8 THEN
        score = score + 2
    ELSEIF length >= 6 THEN
        score = score + 1
    END IF
    
    ' Character type checks
    hasUpper = HAS_UPPERCASE(password)
    hasLower = HAS_LOWERCASE(password)
    hasDigit = HAS_DIGIT(password)
    hasSpecial = HAS_SPECIAL_CHAR(password)
    
    IF hasUpper = 1 THEN score = score + 1
    IF hasLower = 1 THEN score = score + 1
    IF hasDigit = 1 THEN score = score + 1
    IF hasSpecial = 1 THEN score = score + 1
    
    ' Complexity bonus
    IF hasUpper = 1 AND hasLower = 1 AND hasDigit = 1 AND hasSpecial = 1 THEN
        score = score + 2
    END IF
    
    ' Length bonus
    IF length >= 12 THEN
        score = score + 1
    END IF
    
    ' Set feedback
    IF score >= 8 THEN
        feedback = "Strong password"
    ELSEIF score >= 6 THEN
        feedback = "Moderate password"
    ELSEIF score >= 4 THEN
        feedback = "Weak password"
    ELSE
        feedback = "Very weak password"
    END IF
    
    CALCULATE_PASSWORD_STRENGTH = score
END FUNCTION

FUNCTION HAS_UPPERCASE(str AS STRING) AS INTEGER
    ' Check if string has uppercase letters
    HAS_UPPERCASE = (COUNT_UPPERCASE(str) > 0)
END FUNCTION

FUNCTION HAS_LOWERCASE(str AS STRING) AS INTEGER
    ' Check if string has lowercase letters
    HAS_LOWERCASE = (COUNT_LOWERCASE(str) > 0)
END FUNCTION

FUNCTION HAS_DIGIT(str AS STRING) AS INTEGER
    ' Check if string has digits
    DIM i AS INTEGER
    DIM char AS STRING * 1
    
    FOR i = 1 TO LEN(str)
        char = MID$(str, i, 1)
        IF char >= "0" AND char <= "9" THEN
            HAS_DIGIT = 1
            EXIT FUNCTION
        END IF
    NEXT i
    
    HAS_DIGIT = 0
END FUNCTION

FUNCTION HAS_SPECIAL_CHAR(str AS STRING) AS INTEGER
    ' Check if string has special characters
    DIM i AS INTEGER
    DIM char AS STRING * 1
    DIM specialChars AS STRING * 20
    
    specialChars = "!@#$%^&*()_+-=[]{}|;:,.<>?"
    
    FOR i = 1 TO LEN(str)
        char = MID$(str, i, 1)
        IF INSTR(specialChars, char) > 0 THEN
            HAS_SPECIAL_CHAR = 1
            EXIT FUNCTION
        END IF
    NEXT i
    
    HAS_SPECIAL_CHAR = 0
END FUNCTION

SUB ANALYZE_PASSWORD(password AS STRING)
    ' Analyze password characteristics
    DIM length AS INTEGER
    DIM upper AS INTEGER
    DIM lower AS INTEGER
    DIM digit AS INTEGER
    DIM special AS INTEGER
    
    length = LEN(password)
    upper = COUNT_UPPERCASE(password)
    lower = COUNT_LOWERCASE(password)
    digit = COUNT_DIGITS(password)
    special = COUNT_SPECIAL_CHARS(password)
    
    PRINT ""
    PRINT "Password Analysis:"
    PRINT "Length:"; length; "characters"
    PRINT "Uppercase letters:"; upper
    PRINT "Lowercase letters:"; lower
    PRINT "Digits:"; digit
    PRINT "Special characters:"; special
    
    ' Character distribution
    IF length > 0 THEN
        PRINT "Character distribution:"
        PRINT "  Letters:"; INT(((upper + lower) / length) * 1000 + .5) / 10; "%"
        PRINT "  Digits:"; INT((digit / length) * 1000 + .5) / 10; "%"
        PRINT "  Special:"; INT((special / length) * 1000 + .5) / 10; "%"
    END IF
END SUB

FUNCTION COUNT_DIGITS(str AS STRING) AS INTEGER
    ' Count digits in string
    DIM count AS INTEGER
    DIM i AS INTEGER
    DIM char AS STRING * 1
    
    count = 0
    FOR i = 1 TO LEN(str)
        char = MID$(str, i, 1)
        IF char >= "0" AND char <= "9" THEN
            count = count + 1
        END IF
    NEXT i
    
    COUNT_DIGITS = count
END FUNCTION

FUNCTION COUNT_SPECIAL_CHARS(str AS STRING) AS INTEGER
    ' Count special characters in string
    DIM count AS INTEGER
    DIM i AS INTEGER
    DIM char AS STRING * 1
    DIM specialChars AS STRING * 20
    
    count = 0
    specialChars = "!@#$%^&*()_+-=[]{}|;:,.<>?"
    
    FOR i = 1 TO LEN(str)
        char = MID$(str, i, 1)
        IF INSTR(specialChars, char) > 0 THEN
            count = count + 1
        END IF
    NEXT i
    
    COUNT_SPECIAL_CHARS = count
END FUNCTION

SUB FormValidation
    ' Demonstrate complete form validation
    DIM name AS STRING * 30
    DIM email AS STRING * 50
    DIM phone AS STRING * 20
    DIM age AS INTEGER
    DIM valid AS INTEGER
    
    PRINT ""
    PRINT "=== Form Validation ==="
    
    valid = 1
    
    ' Name validation
    PRINT "Enter full name: ";
    INPUT name
    IF IS_VALID_NAME(name) = 0 THEN
        PRINT "Error: Invalid name format!"
        valid = 0
    END IF
    
    ' Email validation
    PRINT "Enter email: ";
    INPUT email
    IF IS_VALID_EMAIL(email) = 0 THEN
        PRINT "Error: Invalid email format!"
        valid = 0
    END IF
    
    ' Phone validation
    PRINT "Enter phone number: ";
    INPUT phone
    IF IS_VALID_PHONE(phone) = 0 THEN
        PRINT "Error: Invalid phone format!"
        valid = 0
    END IF
    
    ' Age validation
    PRINT "Enter age: ";
    INPUT age
    IF age < 13 OR age > 120 THEN
        PRINT "Error: Age must be between 13 and 120!"
        valid = 0
    END IF
    
    ' Final result
    PRINT ""
    IF valid = 1 THEN
        PRINT "Form validation: PASSED"
        PRINT "All fields are valid!"
    ELSE
        PRINT "Form validation: FAILED"
        PRINT "Please correct the errors above."
    END IF
END SUB

FUNCTION IS_VALID_NAME(name AS STRING) AS INTEGER
    ' Validate name format
    DIM length AS INTEGER
    DIM wordCount AS INTEGER
    
    length = LEN(name)
    wordCount = COUNT_WORDS(name)
    
    ' Basic checks
    IF length < 2 OR length > 50 THEN
        IS_VALID_NAME = 0
        EXIT FUNCTION
    END IF
    
    IF wordCount < 2 THEN
        IS_VALID_NAME = 0
        EXIT FUNCTION
    END IF
    
    ' Check for valid characters
    IF IS_ALPHABETIC(name) = 0 THEN
        IS_VALID_NAME = 0
        EXIT FUNCTION
    END IF
    
    IS_VALID_NAME = 1
END FUNCTION

FUNCTION IS_VALID_PHONE(phone AS STRING) AS INTEGER
    ' Validate phone number format
    DIM digits AS INTEGER
    DIM i AS INTEGER
    DIM char AS STRING * 1
    
    digits = 0
    
    FOR i = 1 TO LEN(phone)
        char = MID$(phone, i, 1)
        IF char >= "0" AND char <= "9" THEN
            digits = digits + 1
        ELSEIF char <> " " AND char <> "-" AND char <> "(" AND char <> ")" THEN
            IS_VALID_PHONE = 0
            EXIT FUNCTION
        END IF
    NEXT i
    
    ' Check for reasonable number of digits
    IS_VALID_PHONE = (digits >= 10 AND digits <= 15)
END FUNCTION

FUNCTION COUNT_WORDS(text AS STRING) AS INTEGER
    ' Count words in text
    DIM count AS INTEGER
    DIM i AS INTEGER
    DIM inWord AS INTEGER
    DIM char AS STRING * 1
    
    count = 0
    inWord = 0
    
    FOR i = 1 TO LEN(text)
        char = MID$(text, i, 1)
        IF char = " " THEN
            inWord = 0
        ELSEIF inWord = 0 THEN
            count = count + 1
            inWord = 1
        END IF
    NEXT i
    
    COUNT_WORDS = count
END FUNCTION

' ============================================================================
' EXPECTED OUTPUT:
' === Data Validation System ===
' 1. Numeric validation
' 2. String validation
' 3. Date validation
' 4. Email validation
' 5. Password validation
' 6. Form validation
' Enter your choice (1-6): 1
'
' === Numeric Validation ===
' Enter a number: 42.5
' Valid number: 42.5
' Type: Real number
' Sign: Positive
' Range: Within 0-100
'
' Data validation demonstration complete!
' ============================================================================ 