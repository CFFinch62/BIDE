# BIDE Assignments and Projects

This document outlines the assignments and projects for the BIDE curriculum module, providing detailed requirements, objectives, and assessment criteria for each.

## Module 1 Assignment: Enhanced Calculator

**Objective:** Convert the PsIDE calculator program to BASIC with enhanced functionality, demonstrating understanding of BASIC syntax, variables, expressions, and I/O operations.

**Requirements:**
1. Implement a calculator program that:
   - Takes two numbers and an operation as input
   - Performs the calculation and displays the result
   - Handles division by zero and other potential errors
   - Includes basic arithmetic operations (+, -, *, /)
2. Enhance the calculator with:
   - Memory storage function (store/recall)
   - History of recent calculations (at least last 5)
   - Additional operations (square root, power, modulo)
   - Persistent operation mode until user chooses to exit

**Expected BASIC Elements:**
- Variable declarations with appropriate type indicators
- INPUT/PRINT statements for user interaction
- IF/THEN/ELSE for operation selection and error handling
- Arithmetic expressions and built-in functions
- Simple array for calculation history

**SCAT Integration:**
- Compare the efficiency of BASIC implementation vs. pseudocode
- Analyze performance of built-in vs. custom math functions
- Submit SCAT analysis with your solution

**Submission Requirements:**
- Complete BASIC source file (.bas extension)
- Brief explanation of your approach (comments in code)
- Screenshot of successful execution with different operations
- SCAT analysis report comparing with PsIDE implementation

**Grading Rubric:**
- Functionality (40%): Program works as specified with all enhancements
- Code Quality (30%): Well-structured, readable BASIC code with proper conventions
- Error Handling (20%): Properly handles invalid inputs and edge cases
- SCAT Analysis (10%): Correct use of SCAT for implementation comparison

## Module 2 Assignment: Data Validation and Processing

**Objective:** Create a data validation and processing program that demonstrates understanding of control structures, logical operations, and error handling.

**Requirements:**
1. Create a program that validates and processes user input:
   - Collect at least 5 different data points from the user (name, age, income, etc.)
   - Validate each input according to appropriate rules:
     - Text: Length, allowed characters, etc.
     - Numbers: Range, whole vs. decimal, etc.
     - Categories: Must be from a predefined list
   - Provide helpful error messages for invalid input
   - Allow user to correct invalid entries
2. After validation, process the data:
   - Calculate derived values (e.g., tax bracket, eligibility)
   - Generate appropriate feedback based on complex conditions
   - Allow user to view a summary of all entered data
   - Provide option to start over with new data

**Expected BASIC Elements:**
- Complex IF/THEN/ELSE structures
- SELECT CASE for multi-option validation
- Logical operators (AND, OR, NOT)
- String manipulation functions
- Error handling techniques
- DO loops for input validation

**SCAT Integration:**
- Analyze the efficiency of different validation approaches
- Compare performance of IF chains vs. SELECT CASE
- Submit SCAT analysis with your solution

**Submission Requirements:**
- Complete BASIC source file (.bas extension)
- Brief explanation of your validation rules and processing logic
- Screenshots showing validation of both valid and invalid inputs
- SCAT analysis report comparing validation methods

**Grading Rubric:**
- Functionality (35%): Program correctly validates and processes all inputs
- Validation Logic (30%): Comprehensive and appropriate validation rules
- User Experience (25%): Clear prompts, helpful error messages, logical flow
- SCAT Analysis (10%): Correct use of SCAT for comparing validation approaches

## Module 3 Assignment: Data Analysis Tool

**Objective:** Create a data analysis program that demonstrates understanding of arrays, loops, and algorithm implementation.

**Requirements:**
1. Create a program that allows the user to:
   - Enter a dataset (at least 10 numeric values)
   - Save the dataset to memory
   - Perform basic statistical analysis:
     - Mean, median, mode
     - Minimum, maximum, range
     - Standard deviation
   - Sort the data using at least two different algorithms:
     - Bubble sort (required)
     - One additional algorithm (selection sort, insertion sort)
   - Search for specific values in the dataset
   - View the data in different formats (raw, sorted, frequency table)

**Expected BASIC Elements:**
- Array declaration and manipulation
- FOR and DO loops for data processing
- Sorting algorithm implementation
- Search algorithm implementation
- Mathematical functions for statistical calculations
- Menu-driven interface with SELECT CASE

**SCAT Integration:**
- Analyze and compare sorting algorithm efficiency
- Compare linear vs. binary search performance
- Identify performance bottlenecks in statistical calculations
- Submit SCAT analysis with your solution

**Submission Requirements:**
- Complete BASIC source file (.bas extension)
- Brief explanation of your algorithm implementations
- Screenshots showing successful analysis of a dataset
- SCAT analysis report comparing algorithm performance

**Grading Rubric:**
- Functionality (35%): Program correctly performs all required operations
- Algorithm Implementation (30%): Correct implementation of sorting and searching
- Code Quality (25%): Well-structured, efficient code with appropriate comments
- SCAT Analysis (10%): Thorough analysis of algorithm performance

## Module 4 Final Project: Comprehensive BASIC Application

**Objective:** Create a modular BASIC application that demonstrates mastery of all key BASIC concepts including procedures, functions, arrays, and program design.

**Project Options (choose one):**

### Option 1: Personal Finance Manager

Create a personal finance application that:
- Tracks income and expenses in different categories
- Calculates monthly budget and balance
- Provides financial reports and visualizations
- Offers budget recommendations based on spending patterns
- Saves and loads data for multiple months

### Option 2: Inventory Management System

Create an inventory tracking system that:
- Manages product information (name, ID, price, quantity)
- Processes inventory transactions (add, remove, update)
- Provides inventory reports and alerts
- Tracks sales and restocking needs
- Includes search and filtering capabilities

### Option 3: Educational Quiz Game

Create an educational quiz game that:
- Stores questions and answers on multiple topics
- Presents random or sequential questions to users
- Tracks score and provides feedback
- Adjusts difficulty based on user performance
- Displays statistics and learning progress

**Required Technical Elements:**
1. Modular design with at least 5 distinct procedures/functions
2. Use of arrays for data storage and manipulation
3. Comprehensive error handling throughout
4. User-friendly menu-driven interface
5. Efficient algorithms for data processing
6. At least one sorting or searching algorithm
7. Data persistence between program runs (if possible within BIDE constraints)

**SCAT Integration:**
- Analyze overall program efficiency and structure
- Identify and optimize performance bottlenecks
- Compare algorithm choices and implementations
- Submit comprehensive SCAT analysis with your solution

**Submission Requirements:**
- Complete BASIC source files (.bas extension)
- Design document explaining program structure and features
- User guide explaining how to use the application
- Screenshots demonstrating key functionality
- SCAT analysis report with optimization recommendations

**Grading Rubric:**
- Functionality (30%): Program meets all requirements and works reliably
- Program Design (25%): Well-structured, modular design with clear organization
- Code Quality (20%): Readable, well-documented code following best practices
- User Interface (15%): Intuitive, error-resistant interface with clear instructions
- SCAT Analysis (10%): Thorough analysis and evidence-based optimization

## Challenge Extensions (Optional)

For students seeking additional challenge, the following extensions can be applied to any assignment:

1. **Advanced Algorithms:**
   - Implement more sophisticated algorithms beyond basic requirements
   - Optimize existing algorithms for better performance
   - Compare multiple algorithm implementations

2. **Enhanced User Interface:**
   - Create more interactive and user-friendly interfaces
   - Implement data visualization where appropriate
   - Add color or formatting features if supported

3. **Data Validation and Error Recovery:**
   - Implement comprehensive input validation
   - Add graceful error recovery mechanisms
   - Create a robust program that handles unexpected situations

4. **Advanced SCAT Analysis:**
   - Perform detailed performance profiling
   - Identify and address advanced optimization opportunities
   - Document performance improvements with benchmarks

Challenge extensions can earn up to 10% bonus points on any assignment.

## Submission Guidelines

For all assignments:

1. Use proper file naming convention: `[StudentName]_BIDE_Module[Number].[extension]`
2. Include a header comment block with:
   - Your name
   - Assignment name
   - Date
   - Brief description of program
3. Comment your code appropriately:
   - Function/procedure descriptions
   - Algorithm explanations
   - Complex logic clarification
4. Submit both your BASIC file and SCAT analysis
5. Ensure your code follows proper BASIC conventions and style

---

© 2025 Chuck Finch - Fragillidae Software
