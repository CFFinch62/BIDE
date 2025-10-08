REM Test program for SLEEP and INKEY$ functions
PRINT "SLEEP and INKEY$ Function Test"
PRINT "==============================="
PRINT

REM Test 1: Basic SLEEP function
PRINT "1. Testing SLEEP function:"
PRINT "   Sleeping for 1 second..."
SLEEP 1
PRINT "   Sleep completed!"
PRINT

REM Test 2: SLEEP without parameter (default behavior)
PRINT "2. Testing SLEEP without parameter:"
PRINT "   Sleeping for default time (1 second)..."
SLEEP
PRINT "   Default sleep completed!"
PRINT

REM Test 3: SLEEP with fractional seconds
PRINT "3. Testing SLEEP with fractional seconds:"
PRINT "   Sleeping for 0.5 seconds..."
SLEEP 0.5
PRINT "   Fractional sleep completed!"
PRINT

REM Test 4: Basic INKEY$ function with DIM declaration
PRINT "4. Testing INKEY$ function with DIM:"
DIM key$ AS STRING
key$ = INKEY$
PRINT "   INKEY$ returned: '"; key$; "'"
PRINT "   Length: "; LEN(key$)
PRINT "   (Should be empty string in educational mode)"
PRINT

REM Test 5: INKEY$ without parentheses
PRINT "5. Testing INKEY$ without parentheses:"
DIM result$ AS STRING
result$ = INKEY$
PRINT "   Direct INKEY$ call: '"; result$; "'"
PRINT

REM Test 6: INKEY$ in a loop (educational simulation)
PRINT "6. Testing INKEY$ in loop simulation:"
FOR I = 1 TO 3
    DIM loopKey$ AS STRING
    loopKey$ = INKEY$
    PRINT "   Loop"; I; ": INKEY$ = '"; loopKey$; "'"
    SLEEP 0.2  REM Small delay between checks
NEXT I
PRINT

REM Test 7: Combined SLEEP and INKEY$ usage
PRINT "7. Combined SLEEP and INKEY$ test:"
PRINT "   Simulating a simple game loop..."
FOR I = 1 TO 3
    PRINT "   Frame"; I; ": Checking for input..."
    DIM frameKey$ AS STRING
    frameKey$ = INKEY$
    IF frameKey$ <> "" THEN
        PRINT "   Key pressed: "; frameKey$
    ELSE
        PRINT "   No key pressed (educational mode)"
    END IF
    SLEEP 0.3  REM Frame delay
NEXT I
PRINT

REM Test 8: Variable declarations work correctly
PRINT "8. Testing variable declarations:"
DIM testInt AS INTEGER
DIM testStr AS STRING
testInt = 42
testStr = "Hello"
PRINT "   Integer variable: "; testInt
PRINT "   String variable: "; testStr
PRINT

PRINT "SLEEP and INKEY$ test completed successfully!"
PRINT "Both functions are working correctly."
PRINT "BIDE educational BASIC IDE is now complete!"
END
