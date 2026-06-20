-- ============================================================================
-- PL/SQL: PACKAGES
-- 
-- What is a Package?
-- - Container for related procedures, functions, and variables
-- - Encapsulation: Public (interface) and private (implementation)
-- - Two parts: Specification (interface) and Body (implementation)
--
-- Advantages:
-- 1. Organization: Group related subprograms
-- 2. Encapsulation: Hide implementation details
-- 3. Easy Maintenance: Changes in body don't affect clients
-- 4. Namespace: Avoid name conflicts
-- 5. Performance: Entire package loaded into memory once
--
-- Structure:
-- 1. Package Specification (PKG_name.pks)
--    - Declares procedures, functions, variables, types, exceptions
--    - Acts as interface
-- 2. Package Body (PKG_name.pkb)
--    - Implements procedures and functions
--    - Contains private code
--
-- ============================================================================

-- ============================================================================
-- Example 1: Employee Package - Specification
-- ============================================================================
CREATE PACKAGE pkg_employee_management AS
    
    -- PUBLIC: These are visible to all users
    
    -- Procedures
    PROCEDURE create_employee (
        p_emp_id IN NUMBER,
        p_name IN VARCHAR2,
        p_salary IN NUMBER
    );
    
    PROCEDURE update_salary (
        p_emp_id IN NUMBER,
        p_new_salary IN NUMBER
    );
    
    PROCEDURE delete_employee (
        p_emp_id IN NUMBER
    );
    
    -- Functions
    FUNCTION get_employee_name (
        p_emp_id IN NUMBER
    ) RETURN VARCHAR2;
    
    FUNCTION calculate_annual_salary (
        p_emp_id IN NUMBER
    ) RETURN NUMBER;
    
    FUNCTION get_employee_age (
        p_emp_id IN NUMBER
    ) RETURN NUMBER;
    
    -- Variables (shared within package)
    v_company_name CONSTANT VARCHAR2(50) := 'Cognizant';
    v_default_bonus CONSTANT NUMBER := 5000;
    
    -- Exception
    EMPLOYEE_NOT_FOUND EXCEPTION;
    
END pkg_employee_management;
/

-- ============================================================================
-- Example 1 Continued: Employee Package - Body Implementation
-- ============================================================================
CREATE PACKAGE BODY pkg_employee_management AS
    
    -- PRIVATE: These are NOT visible outside package
    -- Private procedures and functions
    
    FUNCTION employee_exists (p_emp_id IN NUMBER) RETURN BOOLEAN IS
        v_count NUMBER;
    BEGIN
        SELECT COUNT(*) INTO v_count FROM employees WHERE employee_id = p_emp_id;
        RETURN (v_count > 0);
    END employee_exists;
    
    -- Public procedures implementation
    
    PROCEDURE create_employee (
        p_emp_id IN NUMBER,
        p_name IN VARCHAR2,
        p_salary IN NUMBER
    ) AS
    BEGIN
        INSERT INTO employees (employee_id, name, salary, created_date)
        VALUES (p_emp_id, p_name, p_salary, SYSDATE);
        
        COMMIT;
        DBMS_OUTPUT.PUT_LINE('Employee ' || p_name || ' created successfully');
        
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            DBMS_OUTPUT.PUT_LINE('Employee ID already exists');
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Error creating employee: ' || SQLERRM);
            ROLLBACK;
    END create_employee;
    
    PROCEDURE update_salary (
        p_emp_id IN NUMBER,
        p_new_salary IN NUMBER
    ) AS
    BEGIN
        IF NOT employee_exists(p_emp_id) THEN
            RAISE EMPLOYEE_NOT_FOUND;
        END IF;
        
        UPDATE employees
        SET salary = p_new_salary, modified_date = SYSDATE
        WHERE employee_id = p_emp_id;
        
        COMMIT;
        DBMS_OUTPUT.PUT_LINE('Salary updated for employee ' || p_emp_id);
        
    EXCEPTION
        WHEN EMPLOYEE_NOT_FOUND THEN
            DBMS_OUTPUT.PUT_LINE('Employee not found');
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Error updating salary: ' || SQLERRM);
            ROLLBACK;
    END update_salary;
    
    PROCEDURE delete_employee (
        p_emp_id IN NUMBER
    ) AS
        v_rows NUMBER;
    BEGIN
        DELETE FROM employees WHERE employee_id = p_emp_id;
        v_rows := SQL%ROWCOUNT;
        
        IF v_rows > 0 THEN
            COMMIT;
            DBMS_OUTPUT.PUT_LINE('Employee ' || p_emp_id || ' deleted');
        ELSE
            DBMS_OUTPUT.PUT_LINE('Employee not found');
        END IF;
        
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Error deleting employee: ' || SQLERRM);
            ROLLBACK;
    END delete_employee;
    
    -- Public functions implementation
    
    FUNCTION get_employee_name (p_emp_id IN NUMBER) RETURN VARCHAR2 AS
        v_name VARCHAR2(50);
    BEGIN
        SELECT name INTO v_name FROM employees WHERE employee_id = p_emp_id;
        RETURN v_name;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RETURN 'Unknown';
        WHEN OTHERS THEN
            RETURN NULL;
    END get_employee_name;
    
    FUNCTION calculate_annual_salary (p_emp_id IN NUMBER) RETURN NUMBER AS
        v_monthly_salary NUMBER;
        v_annual_salary NUMBER;
    BEGIN
        SELECT salary INTO v_monthly_salary FROM employees
        WHERE employee_id = p_emp_id;
        
        v_annual_salary := v_monthly_salary * 12 + v_default_bonus;
        RETURN v_annual_salary;
        
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RETURN 0;
    END calculate_annual_salary;
    
    FUNCTION get_employee_age (p_emp_id IN NUMBER) RETURN NUMBER AS
        v_birth_year NUMBER;
        v_age NUMBER;
    BEGIN
        SELECT EXTRACT(YEAR FROM birth_date) INTO v_birth_year
        FROM employees WHERE employee_id = p_emp_id;
        
        v_age := TO_NUMBER(TO_CHAR(SYSDATE, 'YYYY')) - v_birth_year;
        RETURN v_age;
        
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RETURN NULL;
    END get_employee_age;
    
END pkg_employee_management;
/

-- ============================================================================
-- Example 2: Using the Employee Package
-- ============================================================================
DECLARE
    v_name VARCHAR2(50);
    v_annual_sal NUMBER;
    
BEGIN
    -- Call procedures from package
    pkg_employee_management.create_employee(101, 'Neelima Lakshmi Setti', 50000);
    
    -- Call functions from package
    v_name := pkg_employee_management.get_employee_name(101);
    v_annual_sal := pkg_employee_management.calculate_annual_salary(101);
    
    DBMS_OUTPUT.PUT_LINE('Name: ' || v_name);
    DBMS_OUTPUT.PUT_LINE('Annual Salary: ' || v_annual_sal);
    
    -- Update salary using procedure
    pkg_employee_management.update_salary(101, 55000);
    
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/

-- ============================================================================
-- Example 3: Sales Package with Variables
-- ============================================================================
CREATE PACKAGE pkg_sales AS
    
    -- Public variables (package-level)
    v_current_quarter NUMBER := 2;
    v_target_revenue NUMBER := 1000000;
    
    -- Procedures
    PROCEDURE record_sale (
        p_sale_id IN NUMBER,
        p_amount IN NUMBER,
        p_salesman IN VARCHAR2
    );
    
    FUNCTION get_sales_total (
        p_quarter IN NUMBER
    ) RETURN NUMBER;
    
    FUNCTION get_performance_status (
        p_quarter IN NUMBER
    ) RETURN VARCHAR2;
    
END pkg_sales;
/

CREATE PACKAGE BODY pkg_sales AS
    
    PROCEDURE record_sale (
        p_sale_id IN NUMBER,
        p_amount IN NUMBER,
        p_salesman IN VARCHAR2
    ) AS
    BEGIN
        INSERT INTO sales (sale_id, amount, salesman, sale_date)
        VALUES (p_sale_id, p_amount, p_salesman, SYSDATE);
        
        DBMS_OUTPUT.PUT_LINE('Sale recorded: ' || p_amount || ' by ' || p_salesman);
        
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Error recording sale: ' || SQLERRM);
    END record_sale;
    
    FUNCTION get_sales_total (p_quarter IN NUMBER) RETURN NUMBER AS
        v_total NUMBER := 0;
    BEGIN
        SELECT SUM(amount) INTO v_total FROM sales
        WHERE EXTRACT(QUARTER FROM sale_date) = p_quarter;
        
        RETURN NVL(v_total, 0);
        
    EXCEPTION
        WHEN OTHERS THEN
            RETURN 0;
    END get_sales_total;
    
    FUNCTION get_performance_status (p_quarter IN NUMBER) RETURN VARCHAR2 AS
        v_total NUMBER;
        v_status VARCHAR2(50);
    BEGIN
        v_total := get_sales_total(p_quarter);
        
        IF v_total >= v_target_revenue THEN
            v_status := 'Target Achieved';
        ELSIF v_total >= (v_target_revenue * 0.8) THEN
            v_status := 'On Track';
        ELSE
            v_status := 'Below Target';
        END IF;
        
        RETURN v_status;
        
    EXCEPTION
        WHEN OTHERS THEN
            RETURN 'Unknown';
    END get_performance_status;
    
END pkg_sales;
/

-- ============================================================================
-- Example 4: Using Sales Package
-- ============================================================================
DECLARE
    v_status VARCHAR2(50);
    v_total NUMBER;
    
BEGIN
    DBMS_OUTPUT.PUT_LINE('Current Quarter: ' || pkg_sales.v_current_quarter);
    DBMS_OUTPUT.PUT_LINE('Target Revenue: ' || pkg_sales.v_target_revenue);
    DBMS_OUTPUT.PUT_LINE('');
    
    -- Record some sales
    pkg_sales.record_sale(1001, 50000, 'John');
    pkg_sales.record_sale(1002, 75000, 'Jane');
    
    -- Check performance
    v_total := pkg_sales.get_sales_total(2);
    v_status := pkg_sales.get_performance_status(2);
    
    DBMS_OUTPUT.PUT_LINE('Total Sales (Q2): ' || v_total);
    DBMS_OUTPUT.PUT_LINE('Status: ' || v_status);
    
END;
/

-- ============================================================================
-- Package Benefits & Best Practices
-- ============================================================================
--
-- Benefits:
-- 1. Encapsulation: Public interface vs private implementation
-- 2. Namespace: Avoid naming conflicts (pkg_name.procedure_name)
-- 3. Performance: Entire package loaded once into memory
-- 4. Maintenance: Changes in body don't affect clients
-- 5. Organization: Group related functionality
-- 6. Shared Variables: Persistent for session duration
-- 7. Easy Updates: Don't need to drop dependent objects
--
-- Package Specification contains:
-- - Procedure declarations (without body)
-- - Function declarations (without body)
-- - Public variables
-- - Public types
-- - Public exceptions
--
-- Package Body contains:
-- - Procedure implementations
-- - Function implementations
-- - Private procedures and functions
-- - Private variables
-- - Initialization code (optional)
--
-- Visibility:
-- - Package Specification: PUBLIC (visible to all users)
-- - Package Body: PRIVATE (not directly visible)
--
-- Calling Package Elements:
-- - pkg_name.procedure_name(params);
-- - pkg_name.function_name(params);
-- - v_var := pkg_name.v_variable;
--
-- Best Practices:
-- 1. Use meaningful package names (pkg_ prefix)
-- 2. Keep related functionality together
-- 3. Hide implementation details in body
-- 4. Document public interface in specification
-- 5. Use private procedures for helper functions
-- 6. Include error handling
-- 7. Test thoroughly before deployment
-- 8. Version packages when making changes
--
-- Common Package Types:
-- 1. Utility packages (general functions)
-- 2. Business logic packages (specific domain)
-- 3. API packages (interface to tables)
-- 4. Report packages (generate reports)
--
-- ============================================================================
