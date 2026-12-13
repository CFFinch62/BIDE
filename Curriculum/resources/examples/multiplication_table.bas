' ============================================================================
' MULTIPLICATION TABLE
' ============================================================================
' This program demonstrates nested loops and table formatting
' Shows: FOR-NEXT loops, nested loops, table formatting, user input
' ============================================================================

CLS
PRINT "=== Multiplication Table Generator ==="
PRINT "1. Standard 10x10 table"
PRINT "2. Custom size table"
PRINT "3. Specific number table"
PRINT "4. Range of tables"
PRINT "Enter your choice (1-4): ";
INPUT choice

SELECT CASE choice
    CASE 1
        CALL StandardTable
    CASE 2
        CALL CustomTable
    CASE 3
        CALL SpecificTable
    CASE 4
        CALL RangeTable
    CASE ELSE
        PRINT "Invalid choice! Using standard table."
        CALL StandardTable
END SELECT

PRINT "Table generation complete!"
END

' ============================================================================
' SUBROUTINES
' ============================================================================

SUB StandardTable
    ' Generate standard 10x10 multiplication table
    DIM i AS INTEGER
    DIM j AS INTEGER
    
    PRINT ""
    PRINT "=== Standard 10x10 Multiplication Table ==="
    
    ' Print header row
    PRINT "   ";  ' Spacing for alignment
    FOR j = 1 TO 10
        IF j < 10 THEN
            PRINT " "; j; " ";
        ELSE
            PRINT j; " ";
        END IF
    NEXT j
    PRINT
    
    ' Print separator line
    PRINT "   ";
    FOR j = 1 TO 10
        PRINT "---";
    NEXT j
    PRINT
    
    ' Print table body
    FOR i = 1 TO 10
        ' Print row header
        IF i < 10 THEN
            PRINT " "; i; " |";
        ELSE
            PRINT i; " |";
        END IF
        
        ' Print multiplication results
        FOR j = 1 TO 10
            IF (i * j) < 10 THEN
                PRINT " "; (i * j); " ";
            ELSEIF (i * j) < 100 THEN
                PRINT " "; (i * j);
            ELSE
                PRINT (i * j);
            END IF
        NEXT j
        PRINT
    NEXT i
END SUB

SUB CustomTable
    ' Generate custom size multiplication table
    DIM size AS INTEGER
    DIM i AS INTEGER
    DIM j AS INTEGER
    
    PRINT ""
    PRINT "Enter table size (1-15): ";
    INPUT size
    
    IF size < 1 OR size > 15 THEN
        PRINT "Invalid size! Using size 10."
        size = 10
    END IF
    
    PRINT "=== "; size; "x"; size; " Multiplication Table ==="
    
    ' Print header row
    PRINT "   ";
    FOR j = 1 TO size
        IF j < 10 THEN
            PRINT " "; j; " ";
        ELSE
            PRINT j; " ";
        END IF
    NEXT j
    PRINT
    
    ' Print separator line
    PRINT "   ";
    FOR j = 1 TO size
        PRINT "---";
    NEXT j
    PRINT
    
    ' Print table body
    FOR i = 1 TO size
        ' Print row header
        IF i < 10 THEN
            PRINT " "; i; " |";
        ELSE
            PRINT i; " |";
        END IF
        
        ' Print multiplication results
        FOR j = 1 TO size
            IF (i * j) < 10 THEN
                PRINT " "; (i * j); " ";
            ELSEIF (i * j) < 100 THEN
                PRINT " "; (i * j);
            ELSE
                PRINT (i * j);
            END IF
        NEXT j
        PRINT
    NEXT i
END SUB

SUB SpecificTable
    ' Generate multiplication table for a specific number
    DIM number AS INTEGER
    DIM i AS INTEGER
    
    PRINT ""
    PRINT "Enter a number for its multiplication table (1-20): ";
    INPUT number
    
    IF number < 1 OR number > 20 THEN
        PRINT "Invalid number! Using 7."
        number = 7
    END IF
    
    PRINT "=== Multiplication Table for"; number; " ==="
    
    FOR i = 1 TO 12
        PRINT number; " x"; i; " ="; number * i
    NEXT i
END SUB

SUB RangeTable
    ' Generate multiplication tables for a range of numbers
    DIM startNum AS INTEGER
    DIM endNum AS INTEGER
    DIM i AS INTEGER
    DIM j AS INTEGER
    
    PRINT ""
    PRINT "Enter start number (1-10): ";
    INPUT startNum
    PRINT "Enter end number ("; startNum; "-15): ";
    INPUT endNum
    
    IF startNum < 1 OR startNum > 10 THEN
        startNum = 1
    END IF
    IF endNum < startNum OR endNum > 15 THEN
        endNum = startNum + 4
    END IF
    
    PRINT "=== Multiplication Tables"; startNum; "to"; endNum; " ==="
    
    FOR i = startNum TO endNum
        PRINT ""
        PRINT "Table for"; i; ":"
        FOR j = 1 TO 12
            PRINT "  "; i; " x"; j; " ="; i * j
        NEXT j
    NEXT i
END SUB

' ============================================================================
' EXPECTED OUTPUT:
' === Multiplication Table Generator ===
' 1. Standard 10x10 table
' 2. Custom size table
' 3. Specific number table
' 4. Range of tables
' Enter your choice (1-4): 1
'
' === Standard 10x10 Multiplication Table ===
'    1  2  3  4  5  6  7  8  9 10
'   --- --- --- --- --- --- --- --- --- ---
' 1 | 1  2  3  4  5  6  7  8  9 10
' 2 | 2  4  6  8 10 12 14 16 18 20
' 3 | 3  6  9 12 15 18 21 24 27 30
' 4 | 4  8 12 16 20 24 28 32 36 40
' 5 | 5 10 15 20 25 30 35 40 45 50
' 6 | 6 12 18 24 30 36 42 48 54 60
' 7 | 7 14 21 28 35 42 49 56 63 70
' 8 | 8 16 24 32 40 48 56 64 72 80
' 9 | 9 18 27 36 45 54 63 72 81 90
'10 |10 20 30 40 50 60 70 80 90 100
'
' Table generation complete!
' ============================================================================ 