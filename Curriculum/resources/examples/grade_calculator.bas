' ============================================================================
' GRADE CALCULATOR
' ============================================================================
' This program demonstrates if-else statements and nested conditions
' Shows: IF-THEN-ELSE, nested conditions, INPUT validation, string operations
' ============================================================================

CLS
PRINT "=== Grade Calculator ==="
PRINT "Enter student scores (enter -1 to finish):"
PRINT ""

' Declare variables
DIM score AS SINGLE
DIM letterGrade AS STRING * 3
DIM totalStudents AS INTEGER
DIM classAverage AS SINGLE
DIM totalScore AS SINGLE

totalStudents = 0
totalScore = 0

DO
    PRINT "Enter score for student"; totalStudents + 1; "(0-100): ";
    INPUT score
    
    IF score = -1 THEN
        EXIT DO
    END IF
    
    ' Validate score
    IF score < 0 OR score > 100 THEN
        PRINT "Invalid score! Please enter a value between 0 and 100."
    ELSE
        totalStudents = totalStudents + 1
        totalScore = totalScore + score
        
        ' Determine letter grade
        IF score >= 90 THEN
            letterGrade = "A"
        ELSEIF score >= 80 THEN
            letterGrade = "B"
        ELSEIF score >= 70 THEN
            letterGrade = "C"
        ELSEIF score >= 60 THEN
            letterGrade = "D"
        ELSE
            letterGrade = "F"
        END IF
        
        ' Add plus/minus for grades A-D
        IF letterGrade <> "F" THEN
            IF score MOD 10 >= 7 THEN
                letterGrade = letterGrade + "+"
            ELSEIF score MOD 10 <= 2 THEN
                letterGrade = letterGrade + "-"
            END IF
        END IF
        
        PRINT "Student"; totalStudents; ":"; score; "% ="; letterGrade
    END IF
LOOP

' Calculate and display class statistics
IF totalStudents > 0 THEN
    classAverage = totalScore / totalStudents
    
    PRINT ""
    PRINT "=== Class Summary ==="
    PRINT "Total students:"; totalStudents
    PRINT "Class average:"; INT(classAverage * 100 + .5) / 100; "%"
    
    ' Determine class performance level
    IF classAverage >= 90 THEN
        PRINT "Class performance: Excellent"
    ELSEIF classAverage >= 80 THEN
        PRINT "Class performance: Good"
    ELSEIF classAverage >= 70 THEN
        PRINT "Class performance: Satisfactory"
    ELSEIF classAverage >= 60 THEN
        PRINT "Class performance: Needs Improvement"
    ELSE
        PRINT "Class performance: Poor"
    END IF
ELSE
    PRINT "No valid scores entered."
END IF

PRINT "Thank you for using Grade Calculator!"
END

' ============================================================================
' EXPECTED OUTPUT:
' === Grade Calculator ===
' Enter student scores (enter -1 to finish):
'
' Enter score for student 1 (0-100): 95
' Student 1: 95% = A
' Enter score for student 2 (0-100): 87
' Student 2: 87% = B+
' Enter score for student 3 (0-100): 72
' Student 3: 72% = C-
' Enter score for student 4 (0-100): 55
' Student 4: 55% = F
' Enter score for student 5 (0-100): -1
'
' === Class Summary ===
' Total students: 4
' Class average: 77.25%
' Class performance: Satisfactory
' Thank you for using Grade Calculator!
' ============================================================================ 