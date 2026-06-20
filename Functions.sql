-- ============================================================================
-- PL/SQL: FUNCTIONS
-- 
-- What is a Function?
-- - Similar to stored procedure but MUST RETURN a value
-- - Can be used in SQL expressions
-- - Returns single value of specified data type
--
-- Syntax:
-- CREATE FUNCTION function_name (parameters) RETURN data_type
-- AS/IS
-- BEGIN
--     -- function body
--     RETURN value;
-- END function_name;
--
-- ============================================================================

-- ============================================================================
-- Example 1: Simple Function (No Parameters)
-- ============================================================================
CREATE FUNCTION get_current_year RETURN NUMBER
AS
    v_year NUMBER;
    
BEGIN
    v_year := TO_NUMBER(TO_CHAR(SYSDATE, 'YYYY'));
    RETURN v_year;
    
END get_current_year;
/

-- Call the function:
-- SELECT get_current_year() FROM dual;
-- or
-- DECLARE
--     v_year NUMBER;
-- BEGIN
--     v_year := get_current_year();
--     DBMS_OUTPUT.PUT_LINE('Current Year: ' || v_year);
-- END;

-- ============================================================================
-- Example 2: Function with Parameters (Calculate Age)
-- ============================================================================
CREATE FUNCTION calculate_age_function (
    p_birth_year IN NUMBER
) RETURN NUMBER
AS
    v_age NUMBER;
    
BEGIN
    v_age := TO_NUMBER(TO_CHAR(SYSDATE, 'YYYY')) - p_birth_year;
    RETURN v_age;
    
END calculate_age_function;
/

-- Call:
-- SELECT calculate_age_function(1998) FROM dual;  -- Returns 28 (if current year is 2026)
-- Result: 28

-- ============================================================================
-- Example 3: Function with Multiple Parameters
-- ============================================================================
CREATE FUNCTION calculate_bonus (
    p_salary IN NUMBER,
    p_years_of_service IN NUMBER
) RETURN NUMBER
AS
    v_bonus NUMBER;
    
BEGIN
    -- Bonus calculation based on years of service
    IF p_years_of_service >= 5 THEN
        v_bonus := p_salary * 0.20;  -- 20% bonus
    ELSIF p_years_of_service >= 3 THEN
        v_bonus := p_salary * 0.15;  -- 15% bonus
    ELSIF p_years_of_service >= 1 THEN
        v_bonus := p_salary * 0.10;  -- 10% bonus
    ELSE
        v_bonus := p_salary * 0.05;  -- 5% bonus
    END IF;
    
    RETURN v_bonus;
    
END calculate_bonus;
/

-- Call:
-- SELECT calculate_bonus(50000, 5) FROM dual;  -- Returns 10000

-- ============================================================================
-- Example 4: Function Returning String
-- ============================================================================
CREATE FUNCTION get_grade (
    p_marks IN NUMBER
) RETURN VARCHAR2
AS
    v_grade VARCHAR2(2);
    
BEGIN
    CASE
        WHEN p_marks >= 90 THEN
            v_grade := 'A';
        WHEN p_marks >= 80 THEN
            v_grade := 'B';
        WHEN p_marks >= 70 THEN
            v_grade := 'C';
        WHEN p_marks >= 60 THEN
            v_grade := 'D';
        ELSE
            v_grade := 'F';
    END CASE;
    
    RETURN v_grade;
    
END get_grade;
/

-- Call:
-- SELECT get_grade(85) FROM dual;  -- Returns 'B'

-- ============================================================================
-- Example 5: Function with Local Calculations
-- ============================================================================
CREATE FUNCTION calculate_net_salary (
    p_gross_salary IN NUMBER
) RETURN NUMBER
AS
    v_tax NUMBER;
    v_net_salary NUMBER;
    
BEGIN
    -- Calculate 20% tax
    v_tax := (p_gross_salary * 20) / 100;
    
    -- Calculate net salary
    v_net_salary := p_gross_salary - v_tax;
    
    RETURN v_net_salary;
    
END calculate_net_salary;
/

-- Call:
-- SELECT calculate_net_salary(50000) FROM dual;  -- Returns 40000

-- ============================================================================
-- Example 6: Function with IF-ELSE (Leap Year Check)
-- ============================================================================
CREATE FUNCTION is_leap_year (
    p_year IN NUMBER
) RETURN BOOLEAN
AS
    
BEGIN
    -- A year is leap year if:
    -- 1. Divisible by 400, OR
    -- 2. Divisible by 4 AND not divisible by 100
    
    IF MOD(p_year, 400) = 0 THEN
        RETURN TRUE;
    ELSIF MOD(p_year, 4) = 0 AND MOD(p_year, 100) != 0 THEN
        RETURN TRUE;
    ELSE
        RETURN FALSE;
    END IF;
    
END is_leap_year;
/

-- Call:
-- DECLARE
--     v_result BOOLEAN;
-- BEGIN
--     v_result := is_leap_year(2024);
--     IF v_result THEN
--         DBMS_OUTPUT.PUT_LINE('2024 is a leap year');
--     ELSE
--         DBMS_OUTPUT.PUT_LINE('2024 is not a leap year');
--     END IF;
-- END;

-- ============================================================================
-- Example 7: Function Used in SQL Query (Scalar Function)
-- ============================================================================
-- CREATE TABLE employees (
--     employee_id NUMBER PRIMARY KEY,
--     name VARCHAR2(50),
--     salary NUMBER
-- );
--
-- INSERT INTO employees VALUES (1, 'John', 50000);
-- INSERT INTO employees VALUES (2, 'Jane', 60000);
--
-- Query using function:
-- SELECT 
--     employee_id,
--     name,
--     salary,
--     calculate_net_salary(salary) as net_salary
-- FROM employees;
--
-- Output:
-- employee_id | name | salary | net_salary
-- 1           | John | 50000  | 40000
-- 2           | Jane | 60000  | 48000

-- ============================================================================
-- Example 8: Function with Error Handling
-- ============================================================================
CREATE FUNCTION divide_numbers (
    p_dividend IN NUMBER,
    p_divisor IN NUMBER
) RETURN NUMBER
AS
    v_result NUMBER;
    
BEGIN
    IF p_divisor = 0 THEN
        RAISE_APPLICATION_ERROR(-20001, 'Divisor cannot be zero');
    END IF;
    
    v_result := p_dividend / p_divisor;
    RETURN v_result;
    
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
        RETURN NULL;
        
END divide_numbers;
/

-- Call:
-- SELECT divide_numbers(100, 5) FROM dual;  -- Returns 20
-- SELECT divide_numbers(100, 0) FROM dual;  -- Returns error

-- ============================================================================
-- Example 9: Function Returning Complex String
-- ============================================================================
CREATE FUNCTION format_salary_report (
    p_name IN VARCHAR2,
    p_salary IN NUMBER
) RETURN VARCHAR2
AS
    v_report VARCHAR2(200);
    
BEGIN
    v_report := 'Employee: ' || p_name || 
                ' | Salary: ' || p_salary || 
                ' | Net Salary: ' || ROUND(calculate_net_salary(p_salary), 2);
    
    RETURN v_report;
    
END format_salary_report;
/

-- Call:
-- SELECT format_salary_report('Neelima', 50000) FROM dual;
-- Returns: Employee: Neelima | Salary: 50000 | Net Salary: 40000

-- ============================================================================
-- Example 10: Function vs Procedure Comparison
-- ============================================================================

-- Procedure:
-- CREATE PROCEDURE get_emp_salary (p_emp_id IN NUMBER, p_salary OUT NUMBER)
-- AS
-- BEGIN
--     SELECT salary INTO p_salary FROM employees WHERE employee_id = p_emp_id;
-- END;
--
-- Call:
-- DECLARE
--     v_salary NUMBER;
-- BEGIN
--     get_emp_salary(1, v_salary);
-- END;

-- Function:
-- CREATE FUNCTION get_emp_salary_func (p_emp_id IN NUMBER) RETURN NUMBER
-- AS
--     v_salary NUMBER;
-- BEGIN
--     SELECT salary INTO v_salary FROM employees WHERE employee_id = p_emp_id;
--     RETURN v_salary;
-- END;
--
-- Call:
-- SELECT get_emp_salary_func(1) FROM dual;

-- ============================================================================
-- FUNCTION SUMMARY
-- ============================================================================
--
-- Key Differences from Procedures:
-- 1. Must have RETURN clause specifying return data type
-- 2. Must have RETURN statement in code
-- 3. Can be used in SQL expressions (SELECT, WHERE, etc.)
-- 4. Cannot have OUT parameters (returns value via RETURN)
-- 5. Typically do computations and return results
--
-- Advantages:
-- 1. Can be used directly in SQL queries
-- 2. Simpler than procedures for simple operations
-- 3. Clear intent: computes and returns a value
-- 4. Reusable in multiple SQL statements
-- 5. Good for business logic and calculations
--
-- Return Types:
-- - NUMBER
-- - VARCHAR2
-- - DATE
-- - BOOLEAN
-- - Any other PL/SQL data type
--
-- Usage Examples:
-- SELECT function_name(param1, param2) FROM dual;
-- SELECT col1, function_name(col2) FROM table_name;
-- DECLARE v_result type; BEGIN v_result := function_name(...);
--
-- Best Practices:
-- 1. Keep functions simple and focused
-- 2. Use meaningful names
-- 3. Add comments explaining logic
-- 4. Include error handling
-- 5. Test thoroughly
-- 6. Document parameters and return values
--
-- ============================================================================
