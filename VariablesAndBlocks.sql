-- ============================================================================
-- PL/SQL: VARIABLES AND BLOCKS
-- 
-- What is PL/SQL?
-- - Procedural Language extension to SQL
-- - Runs on Oracle Database Server
-- - Combines SQL power with procedural logic
-- - Used for stored procedures, functions, triggers, packages
--
-- Structure:
-- DECLARE    - Variable declarations
-- BEGIN      - Executable statements
-- EXCEPTION  - Error handling
-- END;
-- ============================================================================

-- ============================================================================
-- Example 1: Simple Anonymous Block with Variables
-- ============================================================================
DECLARE
    -- Variables declaration
    v_student_name VARCHAR2(50);    -- String variable
    v_student_age  NUMBER(3);       -- Number variable
    v_gpa          NUMBER(3, 2);    -- Number with precision and scale
    v_is_active    BOOLEAN;         -- Boolean variable
    v_join_date    DATE;            -- Date variable
    
BEGIN
    -- Assignment
    v_student_name := 'Neelima Lakshmi Setti';
    v_student_age := 24;
    v_gpa := 3.8;
    v_is_active := TRUE;
    v_join_date := SYSDATE;  -- Current date and time
    
    -- Display output
    DBMS_OUTPUT.PUT_LINE('Student Name: ' || v_student_name);
    DBMS_OUTPUT.PUT_LINE('Student Age: ' || v_student_age);
    DBMS_OUTPUT.PUT_LINE('GPA: ' || v_gpa);
    DBMS_OUTPUT.PUT_LINE('Is Active: ' || v_is_active);
    DBMS_OUTPUT.PUT_LINE('Join Date: ' || v_join_date);
    
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/

-- Output:
-- Student Name: Neelima Lakshmi Setti
-- Student Age: 24
-- GPA: 3.8
-- Is Active: 1
-- Join Date: 21-JUN-2026 14:30:45

-- ============================================================================
-- Example 2: Different Data Types
-- ============================================================================
DECLARE
    -- Basic data types
    v_varchar_test VARCHAR2(100);      -- Variable length string (max 32767)
    v_number_test  NUMBER(10, 2);      -- Number with 10 digits, 2 decimal places
    v_integer_test INTEGER;            -- Whole number only
    v_date_test    DATE;               -- Date and time
    v_boolean_test BOOLEAN;            -- TRUE, FALSE, or NULL
    
    -- Constants - can't be changed
    c_pi CONSTANT NUMBER := 3.14159;
    c_company_name CONSTANT VARCHAR2(20) := 'Cognizant';
    
BEGIN
    v_varchar_test := 'PL/SQL Programming';
    v_number_test := 1234.56;
    v_integer_test := 42;
    v_date_test := TO_DATE('2026-06-21', 'YYYY-MM-DD');
    v_boolean_test := FALSE;
    
    DBMS_OUTPUT.PUT_LINE('String: ' || v_varchar_test);
    DBMS_OUTPUT.PUT_LINE('Number: ' || v_number_test);
    DBMS_OUTPUT.PUT_LINE('Integer: ' || v_integer_test);
    DBMS_OUTPUT.PUT_LINE('Date: ' || v_date_test);
    DBMS_OUTPUT.PUT_LINE('Boolean: ' || v_boolean_test);
    DBMS_OUTPUT.PUT_LINE('Constant PI: ' || c_pi);
    DBMS_OUTPUT.PUT_LINE('Company: ' || c_company_name);
    
END;
/

-- ============================================================================
-- Example 3: %TYPE Attribute (Reference to column type)
-- ============================================================================
DECLARE
    -- %TYPE references the data type of a table column
    -- Advantage: If column type changes, variable type changes automatically
    
    v_student_id   students.student_id%TYPE;       -- Same type as column
    v_student_name students.student_name%TYPE;
    v_email        students.email%TYPE;
    
BEGIN
    -- These variables now have the same type as table columns
    v_student_id := 1001;
    v_student_name := 'Rahul Kumar';
    v_email := 'rahul.kumar@cognizant.com';
    
    DBMS_OUTPUT.PUT_LINE('ID: ' || v_student_id);
    DBMS_OUTPUT.PUT_LINE('Name: ' || v_student_name);
    DBMS_OUTPUT.PUT_LINE('Email: ' || v_email);
    
END;
/

-- ============================================================================
-- Example 4: %ROWTYPE Attribute (Reference to entire row)
-- ============================================================================
DECLARE
    -- %ROWTYPE creates a record with all columns of the table
    v_student_record students%ROWTYPE;
    
BEGIN
    -- Access individual columns from record
    v_student_record.student_id := 2001;
    v_student_record.student_name := 'Priya Singh';
    v_student_record.email := 'priya.singh@cognizant.com';
    v_student_record.age := 22;
    v_student_record.gpa := 3.9;
    
    DBMS_OUTPUT.PUT_LINE('Student Record:');
    DBMS_OUTPUT.PUT_LINE('ID: ' || v_student_record.student_id);
    DBMS_OUTPUT.PUT_LINE('Name: ' || v_student_record.student_name);
    DBMS_OUTPUT.PUT_LINE('Email: ' || v_student_record.email);
    DBMS_OUTPUT.PUT_LINE('Age: ' || v_student_record.age);
    DBMS_OUTPUT.PUT_LINE('GPA: ' || v_student_record.gpa);
    
END;
/

-- ============================================================================
-- Example 5: DECLARE with Multiple Variables and Calculations
-- ============================================================================
DECLARE
    v_salary      NUMBER(10, 2) := 50000;
    v_bonus       NUMBER(10, 2) := 5000;
    v_total_comp  NUMBER(10, 2);
    v_tax         NUMBER(10, 2);
    v_net_salary  NUMBER(10, 2);
    
BEGIN
    v_total_comp := v_salary + v_bonus;
    v_tax := v_total_comp * 0.15;  -- 15% tax
    v_net_salary := v_total_comp - v_tax;
    
    DBMS_OUTPUT.PUT_LINE('=== SALARY CALCULATION ===');
    DBMS_OUTPUT.PUT_LINE('Salary: ' || v_salary);
    DBMS_OUTPUT.PUT_LINE('Bonus: ' || v_bonus);
    DBMS_OUTPUT.PUT_LINE('Total Compensation: ' || v_total_comp);
    DBMS_OUTPUT.PUT_LINE('Tax (15%): ' || ROUND(v_tax, 2));
    DBMS_OUTPUT.PUT_LINE('Net Salary: ' || ROUND(v_net_salary, 2));
    
END;
/

-- ============================================================================
-- Example 6: NULL Handling
-- ============================================================================
DECLARE
    v_middle_name VARCHAR2(50) := NULL;  -- Explicitly set to NULL
    v_phone       VARCHAR2(15);          -- Default is NULL
    v_result      VARCHAR2(100);
    
BEGIN
    -- NVL function: replaces NULL with default value
    v_result := NVL(v_middle_name, 'Not Provided');
    DBMS_OUTPUT.PUT_LINE('Middle Name: ' || v_result);
    
    v_result := NVL(v_phone, 'Not Provided');
    DBMS_OUTPUT.PUT_LINE('Phone: ' || v_result);
    
    -- Check if variable is NULL
    IF v_middle_name IS NULL THEN
        DBMS_OUTPUT.PUT_LINE('Middle name is NULL');
    END IF;
    
    IF v_phone IS NOT NULL THEN
        DBMS_OUTPUT.PUT_LINE('Phone is provided');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Phone is not provided');
    END IF;
    
END;
/

-- ============================================================================
-- Example 7: Block Structure with Error Handling
-- ============================================================================
DECLARE
    v_name   VARCHAR2(50);
    v_age    NUMBER;
    v_result VARCHAR2(100);
    
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== BLOCK EXECUTION START ===');
    
    -- Calculations
    v_name := 'John Doe';
    v_age := 25;
    v_result := v_name || ' is ' || v_age || ' years old';
    
    DBMS_OUTPUT.PUT_LINE(v_result);
    
    DBMS_OUTPUT.PUT_LINE('=== BLOCK EXECUTION END ===');
    
EXCEPTION
    -- Exception handling
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('ERROR OCCURRED:');
        DBMS_OUTPUT.PUT_LINE('Error Code: ' || SQLCODE);
        DBMS_OUTPUT.PUT_LINE('Error Message: ' || SQLERRM);
        
END;
/

-- ============================================================================
-- IMPORTANT NOTES:
-- ============================================================================
-- 1. DBMS_OUTPUT.PUT_LINE is used to display output
--    (Enable output with: SET SERVEROUTPUT ON;)
--
-- 2. Variables must be declared before BEGIN
--
-- 3. Assignment uses :=, not =
--    Wrong:  v_name = 'John';
--    Right:  v_name := 'John';
--
-- 4. String concatenation uses ||
--    Example: 'Hello' || ' ' || 'World' = 'Hello World'
--
-- 5. Always end block with /
--
-- 6. Data Types:
--    - VARCHAR2(n): Variable length string (n = max length)
--    - NUMBER(p, s): p = total digits, s = decimal places
--    - NUMBER: Integer or decimal
--    - DATE: Date and time
--    - BOOLEAN: TRUE, FALSE, NULL
--    - CHAR(n): Fixed length string (n = length)
--
-- 7. Use %TYPE to reference column types
--    Advantage: Automatic updates if column type changes
--
-- 8. Use %ROWTYPE to reference entire table row
--    Advantage: One variable holds all columns
--
-- 9. NULL is different from empty string or 0
--    NULL represents absence of value
--
-- 10. Constants use CONSTANT keyword and can't be changed
--
-- ============================================================================
