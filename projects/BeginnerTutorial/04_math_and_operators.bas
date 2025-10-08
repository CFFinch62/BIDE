REM ========================================
REM BASIC Programming Tutorial - Lesson 4
REM Math and Operators
REM ========================================

PRINT "Lesson 4: Math and Operators"
PRINT "============================"
PRINT

PRINT "Mathematics in Programming"
PRINT "Computers are excellent at math!"
PRINT "BASIC provides many mathematical operations and functions."
PRINT

REM Basic arithmetic operators
PRINT "Basic Arithmetic Operators:"
PRINT "==========================="

a = 15
b = 4

PRINT "Let's use a ="; a; "and b ="; b
PRINT

PRINT "Addition (+):"
PRINT "a + b ="; a + b
PRINT

PRINT "Subtraction (-):"
PRINT "a - b ="; a - b
PRINT

PRINT "Multiplication (*):"
PRINT "a * b ="; a * b
PRINT

PRINT "Division (/):"
PRINT "a / b ="; a / b
PRINT

PRINT "Integer Division (\):"
PRINT "a \ b ="; a \ b; "(whole number result)"
PRINT

PRINT "Modulus (MOD) - remainder after division:"
PRINT "a MOD b ="; a MOD b
PRINT

PRINT "Exponentiation (^) - power:"
PRINT "a ^ b ="; a ^ b; "(a to the power of b)"
PRINT

REM Order of operations
PRINT "Order of Operations (PEMDAS):"
PRINT "============================="
PRINT "1. Parentheses ()"
PRINT "2. Exponents ^"
PRINT "3. Multiplication * and Division /"
PRINT "4. Addition + and Subtraction -"
PRINT

result1 = 2 + 3 * 4
result2 = (2 + 3) * 4
result3 = 2 ^ 3 + 1
result4 = 2 ^ (3 + 1)

PRINT "Examples:"
PRINT "2 + 3 * 4 ="; result1; "(multiplication first)"
PRINT "(2 + 3) * 4 ="; result2; "(parentheses first)"
PRINT "2 ^ 3 + 1 ="; result3; "(exponent first)"
PRINT "2 ^ (3 + 1) ="; result4; "(parentheses first)"
PRINT

REM Mathematical functions
PRINT "Built-in Math Functions:"
PRINT "========================"

x = 16
y = -7
z = 3.7

PRINT "Working with x ="; x; ", y ="; y; ", z ="; z
PRINT

PRINT "ABS(y) - Absolute value:"; ABS(y)
PRINT "SQR(x) - Square root:"; SQR(x)
PRINT "INT(z) - Integer part:"; INT(z)
PRINT "FIX(z) - Fix function:"; FIX(z)
PRINT "SGN(y) - Sign (-1, 0, or 1):"; SGN(y)
PRINT

REM Trigonometric functions
PRINT "Trigonometric Functions:"
PRINT "========================"
angle = 0
PRINT "For angle ="; angle; "radians:"
PRINT "SIN("; angle; ") ="; SIN(angle)
PRINT "COS("; angle; ") ="; COS(angle)
PRINT "TAN("; angle; ") ="; TAN(angle)
PRINT

REM Random numbers
PRINT "Random Numbers:"
PRINT "==============="
PRINT "RND generates random numbers between 0 and 1:"
PRINT "Random 1:"; RND
PRINT "Random 2:"; RND
PRINT "Random 3:"; RND
PRINT

PRINT "To get random integers from 1 to 10:"
random1to10 = INT(RND * 10) + 1
PRINT "Random 1-10:"; random1to10
PRINT

REM Comparison operators
PRINT "Comparison Operators:"
PRINT "===================="
num1 = 5
num2 = 8

PRINT "Using num1 ="; num1; "and num2 ="; num2
PRINT "num1 = num2 (equal):"; num1 = num2
PRINT "num1 < num2 (less than):"; num1 < num2
PRINT "num1 > num2 (greater than):"; num1 > num2
PRINT "num1 <= num2 (less or equal):"; num1 <= num2
PRINT "num1 >= num2 (greater or equal):"; num1 >= num2
PRINT "num1 <> num2 (not equal):"; num1 <> num2
PRINT

REM Practical example
PRINT "Practical Example - Circle Calculator:"
PRINT "====================================="

INPUT "Enter the radius of a circle: "; radius

area = 3.14159 * radius ^ 2
circumference = 2 * 3.14159 * radius
diameter = 2 * radius

PRINT
PRINT "Circle with radius"; radius; ":"
PRINT "Diameter ="; diameter
PRINT "Circumference ="; circumference
PRINT "Area ="; area
PRINT

PRINT "Key Concepts from this lesson:"
PRINT "1. Basic operators: +, -, *, /, \, MOD, ^"
PRINT "2. Order of operations (PEMDAS)"
PRINT "3. Math functions: ABS, SQR, INT, SIN, COS, etc."
PRINT "4. Random numbers with RND"
PRINT "5. Comparison operators: =, <, >, <=, >=, <>"
PRINT

PRINT "Press Enter to finish this lesson..."
INPUT dummy$ 