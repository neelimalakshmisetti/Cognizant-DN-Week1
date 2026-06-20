-- ============================================================================
-- PL/SQL: STORED PROCEDURES
-- 
-- What is a Stored Procedure?
-- - Compiled PL/SQL code stored in database
-- - Can accept parameters (IN, OUT, IN OUT)
-- - Executed on server side
-- - Improves performance (no network roundtrip for each statement)
-- - Improves security (can enforce business rules)
--
-- Syntax:
-- CREATE PROCEDURE procedure_name (parameters)
-- AS/IS
-- BEGIN
--     -- procedure body
-- EXCEPTION
--     -- error handling
-- END procedure_name;
--
-- ============================================================================

-- ============================================================================
-- Example 1: Simple Procedure with No Parameters
-- ============================================================================
CREATE PROCEDURE greeting_procedure
AS
BEGIN
    DBMS_OUTPUT.PUT_LINE('Welcome to Cognizant Digital Nurture 5.0');
    DBMS_OUTPUT.PUT_LINE('This is a simple stored procedure');
    DBMS_OUTPUT.PUT_LINE('Current date and time: ' || SYSDATE);
END greeting_procedure;
/

-- Call the procedure:
-- EXEC greeting_procedure;
-- or
-- CALL greeting_procedure();

-- ============================================================================
-- Example 2: Procedure with IN Parameters
-- ============================================================================
CREATE PROCEDURE calculate_age (
    p_birth_year IN NUMBER,
    p_name IN VARCHAR2
)
AS
    v_current_year NUMBER;
    v_age NUMBER;
    
BEGIN
    v_current_year := TO_NUMBER(TO_CHAR(SYSDATE, 'YYYY'));
    v_age := v_current_year - p_birth_year;
    
    DBMS_OUTPUT.PUT_LINE('Name: ' || p_name);
    DBMS_OUTPUT.PUT_LINE('Birth Year: ' || p_birth_year);
    DBMS_OUTPUT.PUT_LINE('Age: ' || v_age);
    
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error calculating age: ' || SQLERRM);
        
END calculate_age;
/

-- Call the procedure:
-- EXEC calculate_age(2002, 'Rahul Kumar');

-- ============================================================================
-- Example 3: Procedure with OUT Parameters
-- ============================================================================
CREATE PROCEDURE get_student_details (
    p_student_id IN NUMBER,
    p_name OUT VARCHAR2,
    p_email OUT VARCHAR2,
    p_gpa OUT NUMBER
)
AS
BEGIN
    -- Simulate fetching from database
    -- In real scenario, you would query from students table
    
    IF p_student_id = 1001 THEN
        p_name := 'Neelima Lakshmi Setti';
        p_email := 'neelima@cognizant.com';
        p_gpa := 3.8;
    ELSIF p_student_id = 1002 THEN
        p_name := 'Priya Singh';
        p_email := 'priya@cognizant.com';
        p_gpa := 3.9;
    ELSE
        p_name := 'Student not found';
        p_email := NULL;
        p_gpa := NULL;
    END IF;
    
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
        
END get_student_details;
/

-- Call the procedure:
-- DECLARE
--     v_name VARCHAR2(50);
--     v_email VARCHAR2(50);
--     v_gpa NUMBER;
-- BEGIN
--     get_student_details(1001, v_name, v_email, v_gpa);
--     DBMS_OUTPUT.PUT_LINE('Name: ' || v_name);
--     DBMS_OUTPUT.PUT_LINE('Email: ' || v_email);
--     DBMS_OUTPUT.PUT_LINE('GPA: ' || v_gpa);
-- END;

-- ============================================================================
-- Example 4: Procedure with IN OUT Parameters
-- ============================================================================
CREATE PROCEDURE apply_discount (
    p_original_price IN NUMBER,
    p_discount_percent IN NUMBER,
    p_final_price IN OUT NUMBER
)
AS
    v_discount_amount NUMBER;
    
BEGIN
    v_discount_amount := (p_original_price * p_discount_percent) / 100;
    p_final_price := p_original_price - v_discount_amount;
    
    DBMS_OUTPUT.PUT_LINE('Original Price: ' || p_original_price);
    DBMS_OUTPUT.PUT_LINE('Discount %: ' || p_discount_percent || '%');
    DBMS_OUTPUT.PUT_LINE('Discount Amount: ' || v_discount_amount);
    DBMS_OUTPUT.PUT_LINE('Final Price: ' || p_final_price);
    
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
        
END apply_discount;
/

-- Call:
-- DECLARE
--     v_price NUMBER := 100;
-- BEGIN
--     apply_discount(100, 20, v_price);
-- END;

-- ============================================================================
-- Example 5: Procedure with Default Parameter Values
-- ============================================================================
CREATE PROCEDURE generate_report (
    p_department IN VARCHAR2 DEFAULT 'IT',
    p_year IN NUMBER DEFAULT 2026,
    p_show_details IN BOOLEAN DEFAULT FALSE
)
AS
    
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== REPORT ===');
    DBMS_OUTPUT.PUT_LINE('Department: ' || p_department);
    DBMS_OUTPUT.PUT_LINE('Year: ' || p_year);
    
    IF p_show_details THEN
        DBMS_OUTPUT.PUT_LINE('Report Details:');
        DBMS_OUTPUT.PUT_LINE('- Budget allocation');
        DBMS_OUTPUT.PUT_LINE('- Employee count');
        DBMS_OUTPUT.PUT_LINE('- Performance metrics');
    ELSE
        DBMS_OUTPUT.PUT_LINE('(Use detailed report for more information)');
    END IF;
    
END generate_report;
/

-- Call with defaults:
-- EXEC generate_report();
--
-- Call with partial parameters:
-- EXEC generate_report('FINANCE');
--
-- Call with named parameters:
-- EXEC generate_report(p_year => 2025, p_show_details => TRUE);

-- ============================================================================
-- Example 6: Procedure with Local Variables
-- ============================================================================
CREATE PROCEDURE monthly_salary_calculation (
    p_employee_id IN NUMBER,
    p_basic_salary IN NUMBER
)
AS
    v_dearness_allowance NUMBER;
    v_house_rent_allowance NUMBER;
    v_gross_salary NUMBER;
    v_tax NUMBER;
    v_net_salary NUMBER;
    v_employee_name VARCHAR2(50);
    
BEGIN
    v_employee_name := 'Employee ' || p_employee_id;
    
    -- Allowances
    v_dearness_allowance := p_basic_salary * 0.10;    -- 10% of basic
    v_house_rent_allowance := p_basic_salary * 0.15;  -- 15% of basic
    
    -- Gross salary
    v_gross_salary := p_basic_salary + v_dearness_allowance + v_house_rent_allowance;
    
    -- Tax
    v_tax := v_gross_salary * 0.20;  -- 20% tax
    
    -- Net salary
    v_net_salary := v_gross_salary - v_tax;
    
    -- Display results
    DBMS_OUTPUT.PUT_LINE('=== SALARY SLIP ===');
    DBMS_OUTPUT.PUT_LINE('Employee Name: ' || v_employee_name);
    DBMS_OUTPUT.PUT_LINE('Basic Salary: ' || p_basic_salary);
    DBMS_OUTPUT.PUT_LINE('Dearness Allowance: ' || ROUND(v_dearness_allowance, 2));
    DBMS_OUTPUT.PUT_LINE('House Rent Allowance: ' || ROUND(v_house_rent_allowance, 2));
    DBMS_OUTPUT.PUT_LINE('Gross Salary: ' || ROUND(v_gross_salary, 2));
    DBMS_OUTPUT.PUT_LINE('Tax: ' || ROUND(v_tax, 2));
    DBMS_OUTPUT.PUT_LINE('Net Salary: ' || ROUND(v_net_salary, 2));
    
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
        
END monthly_salary_calculation;
/

-- ============================================================================
-- Example 7: Procedure with Error Handling
-- ============================================================================
CREATE PROCEDURE validate_employee_data (
    p_age IN NUMBER,
    p_salary IN NUMBER
)
AS
    
BEGIN
    -- Validate age
    IF p_age < 18 THEN
        RAISE_APPLICATION_ERROR(-20001, 'Age must be at least 18');
    END IF;
    
    -- Validate salary
    IF p_salary < 0 THEN
        RAISE_APPLICATION_ERROR(-20002, 'Salary cannot be negative');
    END IF;
    
    IF p_salary > 10000000 THEN
        RAISE_APPLICATION_ERROR(-20003, 'Salary exceeds maximum limit');
    END IF;
    
    -- If all validations pass
    DBMS_OUTPUT.PUT_LINE('Employee data is valid');
    DBMS_OUTPUT.PUT_LINE('Age: ' || p_age);
    DBMS_OUTPUT.PUT_LINE('Salary: ' || p_salary);
    
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Validation Error: ' || SQLERRM);
        
END validate_employee_data;
/

-- Call:
-- EXEC validate_employee_data(25, 50000);

-- ============================================================================
-- Example 8: Drop and Recreate Procedure
-- ============================================================================
-- DROP PROCEDURE greeting_procedure;  -- Drops the procedure
--
-- Useful when you want to modify procedure:
-- 1. DROP the old procedure
-- 2. CREATE a new one with changes

-- ============================================================================
-- STORED PROCEDURE SUMMARY
-- ============================================================================
--
-- Parameter Types:
-- - IN: Input parameter (read-only inside procedure)
-- - OUT: Output parameter (write-only, value returned to caller)
-- - IN OUT: Input and output (can read and write)
--
-- Advantages:
-- 1. Compilation: Compiled once, executed many times
-- 2. Performance: Runs on server, reduces network traffic
-- 3. Security: Can enforce business rules at database level
-- 4. Reusability: Called from multiple applications
-- 5. Transaction Control: Can handle transactions
-- 6. Error Handling: EXCEPTION blocks for error management
--
-- Disadvantages:
-- 1. Database Dependency: Code tied to specific database
-- 2. Complexity: Harder to test and debug
-- 3. Version Control: Difficult to track changes
-- 4. Performance: May be slower than optimized SQL queries
--
-- Calling Procedures:
-- - EXEC procedure_name(params);
-- - CALL procedure_name(params);
-- - From PL/SQL: procedure_name(params);
--
-- Best Practices:
-- 1. Use meaningful names (e.g., calculate_salary not calc_sal)
-- 2. Add comments explaining purpose
-- 3. Use IN for inputs, OUT for outputs
-- 4. Include error handling (EXCEPTION block)
-- 5. Test thoroughly before deploying
-- 6. Document parameters and return values
--
-- ============================================================================
