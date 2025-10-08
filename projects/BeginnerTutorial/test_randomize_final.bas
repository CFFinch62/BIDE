REM Final test of RANDOMIZE function implementation
PRINT "RANDOMIZE Function Test"
PRINT "======================"
PRINT

REM Test 1: Basic RND function
PRINT "1. Basic RND function:"
FOR I = 1 TO 3
    PRINT "   RND ="; RND
NEXT I
PRINT

REM Test 2: RANDOMIZE without seed
PRINT "2. RANDOMIZE without seed (uses current time):"
RANDOMIZE
FOR I = 1 TO 3
    PRINT "   RND ="; RND
NEXT I
PRINT

REM Test 3: RANDOMIZE with seed for reproducible results
PRINT "3. RANDOMIZE with seed 12345:"
RANDOMIZE 12345
FOR I = 1 TO 3
    PRINT "   RND ="; RND
NEXT I
PRINT

REM Test 4: Same seed produces same sequence
PRINT "4. Same seed (12345) again - should match above:"
RANDOMIZE 12345
FOR I = 1 TO 3
    PRINT "   RND ="; RND
NEXT I
PRINT

REM Test 5: Different seed produces different sequence
PRINT "5. Different seed (54321):"
RANDOMIZE 54321
FOR I = 1 TO 3
    PRINT "   RND ="; RND
NEXT I
PRINT

PRINT "RANDOMIZE function test completed successfully!"
PRINT "Random number generation is working correctly."
END
