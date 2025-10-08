#!/usr/bin/env python3
"""
Comprehensive Test Suite for BasicIDE BASIC Interpreter
Tests all functionality listed in the README to identify what works and what needs implementation.

Usage: python3 test_suite.py

This test suite systematically tests all BASIC language features and provides:
- Pass/fail status for each feature
- Categorized results (working vs. needs work)
- Implementation roadmap with priorities
- Overall completion percentage

Run this periodically to track implementation progress and ensure no regressions.
"""

import sys
import io
import contextlib
from basic_interpreter.core import Lexer, Parser, Interpreter

class TestResult:
    def __init__(self, name, success, output="", error=""):
        self.name = name
        self.success = success
        self.output = output
        self.error = error

class BasicTester:
    def __init__(self):
        self.results = []
        self.passed = 0
        self.failed = 0
    
    def run_test(self, name, code, expected_output=None, should_fail=False):
        """Run a single test case"""
        print(f"Testing: {name}...")
        
        try:
            # Capture output
            output_lines = []
            inputs = iter(["test", "42", "3.14", "y"])  # Default inputs for INPUT statements
            
            def mock_output(text):
                output_lines.append(text.rstrip('\n'))
            
            def mock_input(prompt):
                try:
                    return next(inputs)
                except StopIteration:
                    return "test"
            
            # Tokenize, parse, and interpret
            lexer = Lexer(code)
            tokens = lexer.generate_tokens()
            parser = Parser(tokens)
            ast = parser.parse()
            
            interpreter = Interpreter()
            interpreter.output_func = mock_output
            interpreter.input_func = mock_input
            interpreter.interpret(ast)
            
            output = '\n'.join(output_lines)
            
            if should_fail:
                success = False
                error = "Test should have failed but didn't"
            elif expected_output is not None:
                success = expected_output.strip() in output
                error = f"Expected '{expected_output}', got '{output}'" if not success else ""
            else:
                success = True  # Just check it doesn't crash
                error = ""
            
            result = TestResult(name, success, output, error)
            
        except Exception as e:
            if should_fail:
                success = True
                error = ""
                output = f"Failed as expected: {e}"
            else:
                success = False
                error = str(e)
                output = ""
            
            result = TestResult(name, success, output, error)
        
        self.results.append(result)
        if result.success:
            self.passed += 1
            print(f"  ✓ PASS")
        else:
            self.failed += 1
            print(f"  ✗ FAIL: {result.error}")
        
        return result
    
    def print_summary(self):
        """Print test summary and categorize results"""
        print("\n" + "="*80)
        print("TEST SUMMARY")
        print("="*80)
        print(f"Total Tests: {len(self.results)}")
        print(f"Passed: {self.passed}")
        print(f"Failed: {self.failed}")
        print(f"Success Rate: {(self.passed/len(self.results)*100):.1f}%")
        
        # Categorize results
        working_features = []
        broken_features = []
        
        for result in self.results:
            if result.success:
                working_features.append(result.name)
            else:
                broken_features.append((result.name, result.error))
        
        print("\n" + "="*80)
        print("WORKING FEATURES")
        print("="*80)
        for feature in working_features:
            print(f"✓ {feature}")
        
        print("\n" + "="*80)
        print("FEATURES NEEDING WORK")
        print("="*80)
        for feature, error in broken_features:
            print(f"✗ {feature}")
            print(f"  Error: {error}")
        
        return working_features, broken_features

def main():
    tester = BasicTester()
    
    print("BasicIDE Interpreter Comprehensive Test Suite")
    print("=" * 60)
    
    # 1. BASIC I/O OPERATIONS
    print("\n1. I/O OPERATIONS")
    print("-" * 30)
    
    tester.run_test("PRINT - Simple", 'PRINT "Hello World"', "Hello World")
    tester.run_test("PRINT - Multiple items", 'PRINT "A"; "B"; "C"', "A B C")
    tester.run_test("PRINT - Numbers", 'PRINT 42', "42")
    tester.run_test("PRINT - Semicolon formatting", 'PRINT "A";', "A")
    tester.run_test("INPUT - Simple", 'INPUT x\nPRINT x')
    
    # 2. VARIABLE ASSIGNMENT AND TYPES
    print("\n2. VARIABLES AND ASSIGNMENT")
    print("-" * 30)
    
    tester.run_test("LET assignment", 'LET x = 5\nPRINT x', "5")
    tester.run_test("Implicit assignment", 'x = 10\nPRINT x', "10")
    tester.run_test("String assignment", 'a$ = "test"\nPRINT a$', "test")
    tester.run_test("Integer suffix", 'x% = 42\nPRINT x%', "42")
    tester.run_test("Single suffix", 'x! = 3.14\nPRINT x!', "3.14")
    tester.run_test("Double suffix", 'x# = 2.718\nPRINT x#', "2.718")
    
    # 3. ARITHMETIC OPERATIONS
    print("\n3. ARITHMETIC OPERATIONS")
    print("-" * 30)
    
    tester.run_test("Addition", 'PRINT 2 + 3', "5")
    tester.run_test("Subtraction", 'PRINT 10 - 4', "6")
    tester.run_test("Multiplication", 'PRINT 6 * 7', "42")
    tester.run_test("Division", 'PRINT 15 / 3', "5")
    tester.run_test("Integer division", 'PRINT 17 \\ 5', "3")
    tester.run_test("Modulo", 'PRINT 17 MOD 5', "2")
    tester.run_test("Power", 'PRINT 2 ^ 3', "8")
    tester.run_test("Unary minus", 'PRINT -5', "-5")
    tester.run_test("Unary plus", 'PRINT +5', "5")
    
    # 4. COMPARISON OPERATIONS
    print("\n4. COMPARISON OPERATIONS")
    print("-" * 30)
    
    tester.run_test("Equal", 'PRINT 5 = 5', "-1")  # BASIC uses -1 for true
    tester.run_test("Not equal", 'PRINT 5 <> 3', "-1")
    tester.run_test("Less than", 'PRINT 3 < 5', "-1")
    tester.run_test("Greater than", 'PRINT 7 > 5', "-1")
    tester.run_test("Less or equal", 'PRINT 5 <= 5', "-1")
    tester.run_test("Greater or equal", 'PRINT 5 >= 5', "-1")
    
    # 5. LOGICAL OPERATIONS
    print("\n5. LOGICAL OPERATIONS")
    print("-" * 30)
    
    tester.run_test("AND", 'PRINT -1 AND -1', "-1")
    tester.run_test("OR", 'PRINT 0 OR -1', "-1")
    tester.run_test("NOT", 'PRINT NOT 0', "-1")
    tester.run_test("XOR", 'PRINT -1 XOR 0', "-1")
    tester.run_test("EQV", 'PRINT -1 EQV -1', "-1")
    tester.run_test("IMP", 'PRINT -1 IMP -1', "-1")
    
    # 6. CONTROL STRUCTURES
    print("\n6. CONTROL STRUCTURES")
    print("-" * 30)
    
    tester.run_test("IF-THEN", 'IF 5 > 3 THEN\nPRINT "True"\nEND IF', "True")
    tester.run_test("IF-THEN-ELSE", 'IF 2 > 5 THEN\nPRINT "False"\nELSE\nPRINT "True"\nEND IF', "True")
    tester.run_test("IF-ELSEIF-ELSE", 'x=10\nIF x>10 THEN\nPRINT "Greater"\nELSEIF x=10 THEN\nPRINT "Equal"\nELSE\nPRINT "Less"\nEND IF', "Equal")
    tester.run_test("SELECT CASE", 'x=2\nSELECT CASE x\nCASE 1\nPRINT "One"\nCASE 2\nPRINT "Two"\nEND SELECT', "Two")
    tester.run_test("SELECT CASE Range", 'x=85\nSELECT CASE x\nCASE 80 TO 89\nPRINT "B"\nEND SELECT', "B")
    tester.run_test("SELECT CASE ELSE", 'x=99\nSELECT CASE x\nCASE 1 TO 10\nPRINT "Low"\nCASE ELSE\nPRINT "High"\nEND SELECT', "High")
    
    # 7. LOOP STRUCTURES
    print("\n7. LOOP STRUCTURES")
    print("-" * 30)
    
    tester.run_test("FOR-NEXT", 'FOR i=1 TO 3\nPRINT i;\nNEXT i')  # Just check it works
    tester.run_test("FOR-NEXT with STEP", 'FOR i=10 TO 6 STEP -2\nPRINT i;\nNEXT i')
    tester.run_test("WHILE-WEND", 'i=1\nWHILE i<=3\nPRINT i;\ni=i+1\nWEND')
    tester.run_test("DO-LOOP UNTIL", 'i=1\nDO\nPRINT i;\ni=i+1\nLOOP UNTIL i>3')
    tester.run_test("DO WHILE-LOOP", 'i=1\nDO WHILE i<=3\nPRINT i;\ni=i+1\nLOOP')
    
    # 8. ARRAYS
    print("\n8. ARRAYS")
    print("-" * 30)
    
    tester.run_test("DIM array", 'DIM a(5)\na(1)=10\nPRINT a(1)', "10")
    tester.run_test("Multi-dimensional array", 'DIM a(3,3)\na(2,2)=42\nPRINT a(2,2)', "42")
    
    # 9. MATHEMATICAL FUNCTIONS
    print("\n9. MATHEMATICAL FUNCTIONS")
    print("-" * 30)
    
    tester.run_test("ABS", 'PRINT ABS(-5)', "5")
    tester.run_test("SQR", 'PRINT SQR(16)', "4")
    tester.run_test("INT", 'PRINT INT(3.7)', "3")
    tester.run_test("SIN", 'PRINT SIN(0)', "0")
    tester.run_test("COS", 'PRINT COS(0)', "1")
    tester.run_test("TAN", 'PRINT TAN(0)', "0")
    tester.run_test("ATN", 'x=ATN(1)\nPRINT INT(x*4)', "3")  # ATN(1) ≈ π/4, so 4*ATN(1) ≈ π ≈ 3.14
    tester.run_test("EXP", 'PRINT INT(EXP(1))', "2")  # e ≈ 2.718
    tester.run_test("LOG", 'PRINT INT(LOG(EXP(1)))', "1")  # LOG(e) = 1
    tester.run_test("SGN positive", 'PRINT SGN(5)', "1")
    tester.run_test("SGN negative", 'PRINT SGN(-5)', "-1")
    tester.run_test("SGN zero", 'PRINT SGN(0)', "0")
    tester.run_test("RND", 'x=RND\nPRINT "OK"', "OK")  # Just test it doesn't crash
    
    # 10. STRING FUNCTIONS
    print("\n10. STRING FUNCTIONS")
    print("-" * 30)
    
    tester.run_test("LEN", 'PRINT LEN("Hello")', "5")
    tester.run_test("LEFT$", 'PRINT LEFT$("Hello", 3)', "Hel")
    tester.run_test("RIGHT$", 'PRINT RIGHT$("Hello", 3)', "llo")
    tester.run_test("MID$ with length", 'PRINT MID$("Hello", 2, 3)', "ell")
    tester.run_test("MID$ without length", 'PRINT MID$("Hello", 3)', "llo")
    tester.run_test("CHR$", 'PRINT CHR$(65)', "A")
    tester.run_test("ASC", 'PRINT ASC("A")', "65")
    
    # 11. ADVANCED STRING FUNCTIONS
    print("\n11. ADVANCED STRING FUNCTIONS")
    print("-" * 30)
    
    tester.run_test("STR$", 'PRINT STR$(42)', "42")
    tester.run_test("VAL", 'PRINT VAL("123")', "123")
    tester.run_test("SPACE$", 'PRINT "A" + SPACE$(3) + "B"', "A   B")
    tester.run_test("STRING$", 'PRINT STRING$(5, "*")', "*****")
    tester.run_test("LTRIM$", 'PRINT LTRIM$("  hello")', "hello")
    tester.run_test("RTRIM$", 'PRINT RTRIM$("hello  ")', "hello")
    tester.run_test("UCASE$", 'PRINT UCASE$("hello")', "HELLO")
    tester.run_test("LCASE$", 'PRINT LCASE$("HELLO")', "hello")
    tester.run_test("INSTR", 'PRINT INSTR("hello", "ll")', "3")
    
    # 12. TYPE CONVERSION FUNCTIONS
    print("\n12. TYPE CONVERSION FUNCTIONS")
    print("-" * 30)
    
    tester.run_test("CINT", 'PRINT CINT(3.7)', "4")
    tester.run_test("CLNG", 'PRINT CLNG(3.7)', "4")
    tester.run_test("CSNG", 'PRINT CSNG(5)', "5")
    tester.run_test("CDBL", 'PRINT CDBL(5)', "5")
    
    # 13. DATA STATEMENTS
    print("\n13. DATA STATEMENTS")
    print("-" * 30)
    
    tester.run_test("DATA-READ", 'DATA 10, 20, 30\nREAD x\nPRINT x', "10")
    tester.run_test("Multiple READ", 'DATA 1, 2, 3\nREAD a, b, c\nPRINT a; b; c', "1 2 3")
    tester.run_test("RESTORE", 'DATA 10, 20\nREAD x\nRESTORE\nREAD y\nPRINT x; y', "10 10")
    
    # 14. COMMENTS
    print("\n14. COMMENTS")
    print("-" * 30)
    
    tester.run_test("REM statement", 'REM This is a comment\nPRINT "Hello"', "Hello")
    tester.run_test("Single quote comment", "'This is a comment\nPRINT \"Hello\"", "Hello")
    
    # 15. SCREEN CONTROL
    print("\n15. SCREEN CONTROL")
    print("-" * 30)
    
    tester.run_test("CLS", 'CLS\nPRINT "Cleared"', "Cleared")
    tester.run_test("LOCATE", 'LOCATE 1, 1\nPRINT "Position"', "Position")
    tester.run_test("COLOR", 'COLOR 7, 0\nPRINT "Colored"', "Colored")
    
    # 16. SYSTEM FUNCTIONS
    print("\n16. SYSTEM FUNCTIONS")
    print("-" * 30)
    
    tester.run_test("DATE$", 'PRINT LEN(DATE$)', "10")  # Just check it returns something
    tester.run_test("TIME$", 'PRINT LEN(TIME$)', "8")   # Just check it returns something
    tester.run_test("TIMER", 'x=TIMER\nPRINT "OK"', "OK")  # Just check it doesn't crash
    
    # 17. SUBROUTINES
    print("\n17. SUBROUTINES")
    print("-" * 30)
    
    tester.run_test("GOSUB-RETURN", 'GOSUB 100\nPRINT "Main"\nEND\n100:\nPRINT "Sub"\nRETURN', "Sub")
    tester.run_test("SUB procedure", 'SUB Test\nPRINT "In sub"\nEND SUB\nTest', "In sub")
    tester.run_test("FUNCTION", 'FUNCTION Add(a, b)\nAdd = a + b\nEND FUNCTION\nPRINT Add(3, 4)', "7")
    
    # Print final summary
    working, broken = tester.print_summary()
    
    print("\n" + "="*80)
    print("IMPLEMENTATION ROADMAP")
    print("="*80)
    
    if broken:
        print("\nPRIORITY ITEMS TO IMPLEMENT:")
        core_features = [
            "DATA-READ", "Multiple READ", "RESTORE", "GOSUB-RETURN", 
            "SUB procedure", "FUNCTION", "STR$", "VAL"
        ]
        
        high_priority = [(name, error) for name, error in broken if any(core in name for core in core_features)]
        
        if high_priority:
            print("\nHIGH PRIORITY (Core BASIC features):")
            for name, error in high_priority:
                print(f"  • {name}")
        
        print("\nMEDIUM PRIORITY (Advanced features):")
        high_priority_names = [name for name, _ in high_priority]
        remaining = [(name, error) for name, error in broken if name not in high_priority_names]
        for name, error in remaining:
            print(f"  • {name}")
    
    print(f"\nOverall Status: {len(working)}/{len(working)+len(broken)} features working ({(len(working)/(len(working)+len(broken))*100):.1f}%)")
    
    return len(broken) == 0

if __name__ == "__main__":
    success = main()
    sys.exit(0 if success else 1) 