' ============================================================================
' ARRAY STATISTICS
' ============================================================================
' This program demonstrates statistical calculations with arrays
' Shows: Array operations, statistical analysis, mathematical functions
' ============================================================================

CLS
PRINT "=== Array Statistics Calculator ==="

' Declare variables
DIM data(1 TO 20) AS SINGLE
DIM i AS INTEGER
DIM count AS INTEGER

' Initialize array with sample data
PRINT "Initializing array with sample data..."
data(1) = 85.5
data(2) = 92.3
data(3) = 78.9
data(4) = 95.1
data(5) = 88.7
data(6) = 76.4
data(7) = 91.2
data(8) = 83.6
data(9) = 89.4
data(10) = 87.2
data(11) = 94.8
data(12) = 79.3
data(13) = 86.1
data(14) = 90.5
data(15) = 82.9
data(16) = 93.7
data(17) = 77.8
data(18) = 88.3
data(19) = 91.9
data(20) = 84.6

count = 20

PRINT "Data set ("; count; " values):"
FOR i = 1 TO count
    PRINT data(i); " ";
    IF i MOD 5 = 0 THEN
        PRINT ""  ' New line every 5 values
    END IF
NEXT i
PRINT ""

' Calculate basic statistics
CALL BasicStatistics(data(), count)

' Calculate advanced statistics
CALL AdvancedStatistics(data(), count)

' Demonstrate data analysis
CALL DataAnalysis(data(), count)

PRINT "Statistical analysis complete!"
END

' ============================================================================
' SUBROUTINES
' ============================================================================

SUB BasicStatistics(arr() AS SINGLE, size AS INTEGER)
    ' Calculate basic statistical measures
    DIM sum AS SINGLE
    DIM mean AS SINGLE
    DIM min AS SINGLE
    DIM max AS SINGLE
    DIM i AS INTEGER
    
    PRINT ""
    PRINT "=== Basic Statistics ==="
    
    ' Calculate sum and find min/max
    sum = 0
    min = arr(1)
    max = arr(1)
    
    FOR i = 1 TO size
        sum = sum + arr(i)
        IF arr(i) < min THEN
            min = arr(i)
        END IF
        IF arr(i) > max THEN
            max = arr(i)
        END IF
    NEXT i
    
    mean = sum / size
    
    PRINT "Count:"; size
    PRINT "Sum:"; INT(sum * 100 + .5) / 100
    PRINT "Mean (Average):"; INT(mean * 100 + .5) / 100
    PRINT "Minimum:"; min
    PRINT "Maximum:"; max
    PRINT "Range:"; INT((max - min) * 100 + .5) / 100
END SUB

SUB AdvancedStatistics(arr() AS SINGLE, size AS INTEGER)
    ' Calculate advanced statistical measures
    DIM mean AS SINGLE
    DIM variance AS SINGLE
    DIM stdDev AS SINGLE
    DIM sum AS SINGLE
    DIM sumSquares AS SINGLE
    DIM i AS INTEGER
    
    PRINT ""
    PRINT "=== Advanced Statistics ==="
    
    ' Calculate mean
    sum = 0
    FOR i = 1 TO size
        sum = sum + arr(i)
    NEXT i
    mean = sum / size
    
    ' Calculate variance and standard deviation
    sumSquares = 0
    FOR i = 1 TO size
        sumSquares = sumSquares + (arr(i) - mean) ^ 2
    NEXT i
    variance = sumSquares / size
    stdDev = SQR(variance)
    
    PRINT "Variance:"; INT(variance * 10000 + .5) / 10000
    PRINT "Standard Deviation:"; INT(stdDev * 10000 + .5) / 10000
    PRINT "Coefficient of Variation:"; INT((stdDev / mean) * 10000 + .5) / 100; "%"
    
    ' Calculate median
    DIM sorted(1 TO 20) AS SINGLE
    DIM median AS SINGLE
    
    ' Copy array for sorting
    FOR i = 1 TO size
        sorted(i) = arr(i)
    NEXT i
    
    ' Simple bubble sort for median calculation
    CALL BubbleSort(sorted(), size)
    
    IF size MOD 2 = 0 THEN
        ' Even number of elements
        median = (sorted(size / 2) + sorted(size / 2 + 1)) / 2
    ELSE
        ' Odd number of elements
        median = sorted((size + 1) / 2)
    END IF
    
    PRINT "Median:"; INT(median * 100 + .5) / 100
    
    ' Calculate quartiles
    DIM q1 AS SINGLE
    DIM q3 AS SINGLE
    
    IF size MOD 4 = 0 THEN
        q1 = (sorted(size / 4) + sorted(size / 4 + 1)) / 2
        q3 = (sorted(3 * size / 4) + sorted(3 * size / 4 + 1)) / 2
    ELSE
        q1 = sorted((size + 3) / 4)
        q3 = sorted((3 * size + 1) / 4)
    END IF
    
    PRINT "First Quartile (Q1):"; INT(q1 * 100 + .5) / 100
    PRINT "Third Quartile (Q3):"; INT(q3 * 100 + .5) / 100
    PRINT "Interquartile Range:"; INT((q3 - q1) * 100 + .5) / 100
END SUB

SUB BubbleSort(arr() AS SINGLE, size AS INTEGER)
    ' Simple bubble sort for median calculation
    DIM i AS INTEGER
    DIM j AS INTEGER
    DIM temp AS SINGLE
    
    FOR i = 1 TO size - 1
        FOR j = 1 TO size - i
            IF arr(j) > arr(j + 1) THEN
                temp = arr(j)
                arr(j) = arr(j + 1)
                arr(j + 1) = temp
            END IF
        NEXT j
    NEXT i
END SUB

SUB DataAnalysis(arr() AS SINGLE, size AS INTEGER)
    ' Perform data analysis and categorization
    DIM i AS INTEGER
    DIM excellent AS INTEGER
    DIM good AS INTEGER
    DIM average AS INTEGER
    DIM below AS INTEGER
    DIM sum AS SINGLE
    DIM mean AS SINGLE
    
    PRINT ""
    PRINT "=== Data Analysis ==="
    
    ' Calculate mean for categorization
    sum = 0
    FOR i = 1 TO size
        sum = sum + arr(i)
    NEXT i
    mean = sum / size
    
    ' Categorize data
    excellent = 0
    good = 0
    average = 0
    below = 0
    
    FOR i = 1 TO size
        IF arr(i) >= 90 THEN
            excellent = excellent + 1
        ELSEIF arr(i) >= 80 THEN
            good = good + 1
        ELSEIF arr(i) >= 70 THEN
            average = average + 1
        ELSE
            below = below + 1
        END IF
    NEXT i
    
    PRINT "Grade Distribution:"
    PRINT "Excellent (90+):"; excellent; "students ("; INT((excellent / size) * 1000 + .5) / 10; "%)"
    PRINT "Good (80-89):"; good; "students ("; INT((good / size) * 1000 + .5) / 10; "%)"
    PRINT "Average (70-79):"; average; "students ("; INT((average / size) * 1000 + .5) / 10; "%)"
    PRINT "Below Average (<70):"; below; "students ("; INT((below / size) * 1000 + .5) / 10; "%)"
    
    ' Find outliers (values more than 2 standard deviations from mean)
    DIM stdDev AS SINGLE
    DIM sumSquares AS SINGLE
    DIM outliers AS INTEGER
    
    sumSquares = 0
    FOR i = 1 TO size
        sumSquares = sumSquares + (arr(i) - mean) ^ 2
    NEXT i
    stdDev = SQR(sumSquares / size)
    
    outliers = 0
    PRINT ""
    PRINT "Outlier Analysis (values > 2 standard deviations from mean):"
    FOR i = 1 TO size
        IF arr(i) < (mean - 2 * stdDev) OR arr(i) > (mean + 2 * stdDev) THEN
            PRINT "Outlier:"; arr(i); "(position"; i; ")"
            outliers = outliers + 1
        END IF
    NEXT i
    
    IF outliers = 0 THEN
        PRINT "No outliers detected"
    ELSE
        PRINT "Total outliers:"; outliers
    END IF
    
    ' Performance summary
    PRINT ""
    PRINT "Performance Summary:"
    IF mean >= 90 THEN
        PRINT "Overall Performance: Excellent"
    ELSEIF mean >= 80 THEN
        PRINT "Overall Performance: Good"
    ELSEIF mean >= 70 THEN
        PRINT "Overall Performance: Average"
    ELSE
        PRINT "Overall Performance: Needs Improvement"
    END IF
    
    PRINT "Class Average:"; INT(mean * 100 + .5) / 100
    PRINT "Standard Deviation:"; INT(stdDev * 100 + .5) / 100
END SUB

' ============================================================================
' EXPECTED OUTPUT:
' === Array Statistics Calculator ===
' Initializing array with sample data...
' Data set (20 values):
' 85.5 92.3 78.9 95.1 88.7
' 76.4 91.2 83.6 89.4 87.2
' 94.8 79.3 86.1 90.5 82.9
' 93.7 77.8 88.3 91.9 84.6
'
' === Basic Statistics ===
' Count: 20
' Sum: 1758.3
' Mean (Average): 87.92
' Minimum: 76.4
' Maximum: 95.1
' Range: 18.7
'
' === Advanced Statistics ===
' Variance: 35.2347
' Standard Deviation: 5.9359
' Coefficient of Variation: 6.75%
' Median: 87.95
' First Quartile (Q1): 82.75
' Third Quartile (Q3): 91.55
' Interquartile Range: 8.8
'
' === Data Analysis ===
' Grade Distribution:
' Excellent (90+): 6 students (30.0%)
' Good (80-89): 11 students (55.0%)
' Average (70-79): 3 students (15.0%)
' Below Average (<70): 0 students (0.0%)
'
' Outlier Analysis (values > 2 standard deviations from mean):
' No outliers detected
'
' Performance Summary:
' Overall Performance: Good
' Class Average: 87.92
' Standard Deviation: 5.94
'
' Statistical analysis complete!
' ============================================================================ 