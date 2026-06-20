-- ============================================================================
-- PL/SQL: EXPLICIT CURSORS
-- 
-- What is a Cursor?
-- - Pointer to a private SQL area
-- - Holds one row at a time
-- - Allows row-by-row processing
-- - Two types: Implicit (automatic) and Explicit (manual control)
--
-- Why use Explicit Cursors?
-- - Better control over row-by-row processing
-- - Can process multiple rows from same query
-- - Can use cursor attributes (%FOUND, %NOTFOUND, %ROWCOUNT)
-- - Process complex result sets
--
-- Cursor Attributes:
-- - %FOUND: TRUE if fetch returned a row
-- - %NOTFOUND: TRUE if fetch did not return a row
-- - %ROWCOUNT: Number of rows fetched so far
-- - %ISOPEN: TRUE if cursor is open
--
-- ============================================================================

-- ============================================================================
-- Example 1: Basic Explicit Cursor (Simple Processing)
-- ============================================================================
DECLARE
    -- Declare cursor
    CURSOR c_students IS
        SELECT employee_id, name, salary
        FROM employees
        WHERE salary > 40000;
    
    -- Declare variables to hold fetched data
    v_emp_id employees.employee_id%TYPE;
    v_name   employees.name%TYPE;
    v_salary employees.salary%TYPE;
    
BEGIN
    -- OPEN the cursor
    OPEN c_students;
    
    -- FETCH rows one by one
    LOOP
        FETCH c_students INTO v_emp_id, v_name, v_salary;
        
        -- Check if fetch was successful
        EXIT WHEN c_students%NOTFOUND;
        
        -- Process the fetched row
        DBMS_OUTPUT.PUT_LINE('ID: ' || v_emp_id || ', Name: ' || v_name || 
                           ', Salary: ' || v_salary);
    END LOOP;
    
    -- CLOSE the cursor
    CLOSE c_students;
    
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
        IF c_students%ISOPEN THEN
            CLOSE c_students;
        END IF;
        
END;
/

-- ============================================================================
-- Example 2: Cursor with WHERE Clause (Parametric Cursor)
-- ============================================================================
DECLARE
    -- Cursor with parameters
    CURSOR c_salary_range (
        p_min_salary IN NUMBER,
        p_max_salary IN NUMBER
    ) IS
        SELECT employee_id, name, salary
        FROM employees
        WHERE salary BETWEEN p_min_salary AND p_max_salary
        ORDER BY salary;
    
    v_emp_id  NUMBER;
    v_name    VARCHAR2(50);
    v_salary  NUMBER;
    
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== Employees with salary between 30000 and 60000 ===');
    
    OPEN c_salary_range(30000, 60000);
    
    LOOP
        FETCH c_salary_range INTO v_emp_id, v_name, v_salary;
        EXIT WHEN c_salary_range%NOTFOUND;
        
        DBMS_OUTPUT.PUT_LINE(v_emp_id || ' - ' || v_name || ' - ' || v_salary);
    END LOOP;
    
    DBMS_OUTPUT.PUT_LINE('Total records fetched: ' || c_salary_range%ROWCOUNT);
    
    CLOSE c_salary_range;
    
END;
/

-- ============================================================================
-- Example 3: Cursor with %ROWTYPE
-- ============================================================================
DECLARE
    CURSOR c_emp_details IS
        SELECT * FROM employees
        WHERE department_id = 10;
    
    -- Declare record variable with %ROWTYPE
    v_emp_record c_emp_details%ROWTYPE;
    
BEGIN
    OPEN c_emp_details;
    
    LOOP
        FETCH c_emp_details INTO v_emp_record;
        EXIT WHEN c_emp_details%NOTFOUND;
        
        -- Access individual columns from record
        DBMS_OUTPUT.PUT_LINE('ID: ' || v_emp_record.employee_id);
        DBMS_OUTPUT.PUT_LINE('Name: ' || v_emp_record.name);
        DBMS_OUTPUT.PUT_LINE('Salary: ' || v_emp_record.salary);
        DBMS_OUTPUT.PUT_LINE('---');
    END LOOP;
    
    CLOSE c_emp_details;
    
END;
/

-- ============================================================================
-- Example 4: Cursor FOR LOOP (Automatic OPEN, FETCH, CLOSE)
-- ============================================================================
DECLARE
    CURSOR c_high_earners IS
        SELECT employee_id, name, salary
        FROM employees
        WHERE salary > 50000
        ORDER BY salary DESC;
    
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== High Earners (Salary > 50000) ===');
    
    -- FOR LOOP handles OPEN, FETCH, and CLOSE automatically
    FOR rec IN c_high_earners LOOP
        DBMS_OUTPUT.PUT_LINE(rec.employee_id || ' - ' || rec.name || 
                           ' - ' || rec.salary);
    END LOOP;
    
    -- Cursor automatically closed here
    
END;
/

-- ============================================================================
-- Example 5: Cursor for Update
-- ============================================================================
DECLARE
    CURSOR c_update_salary IS
        SELECT employee_id, salary
        FROM employees
        WHERE salary < 40000
        FOR UPDATE;  -- Lock rows for update
    
    v_emp_id NUMBER;
    v_old_salary NUMBER;
    v_new_salary NUMBER;
    
BEGIN
    OPEN c_update_salary;
    
    LOOP
        FETCH c_update_salary INTO v_emp_id, v_old_salary;
        EXIT WHEN c_update_salary%NOTFOUND;
        
        -- Calculate 10% raise
        v_new_salary := v_old_salary * 1.10;
        
        -- Update using WHERE CURRENT OF
        UPDATE employees
        SET salary = v_new_salary
        WHERE CURRENT OF c_update_salary;
        
        DBMS_OUTPUT.PUT_LINE('Updated ID ' || v_emp_id || ': ' || v_old_salary || 
                           ' -> ' || v_new_salary);
    END LOOP;
    
    CLOSE c_update_salary;
    COMMIT;
    
END;
/

-- ============================================================================
-- Example 6: Nested Cursors
-- ============================================================================
DECLARE
    CURSOR c_departments IS
        SELECT department_id, department_name
        FROM departments;
    
    CURSOR c_emp_by_dept (p_dept_id IN NUMBER) IS
        SELECT employee_id, name, salary
        FROM employees
        WHERE department_id = p_dept_id;
    
    v_dept_id NUMBER;
    v_dept_name VARCHAR2(50);
    
BEGIN
    OPEN c_departments;
    
    LOOP
        FETCH c_departments INTO v_dept_id, v_dept_name;
        EXIT WHEN c_departments%NOTFOUND;
        
        DBMS_OUTPUT.PUT_LINE('=== Department: ' || v_dept_name || ' ===');
        
        -- Open inner cursor for this department
        OPEN c_emp_by_dept(v_dept_id);
        
        LOOP
            DECLARE
                v_emp_id NUMBER;
                v_emp_name VARCHAR2(50);
                v_salary NUMBER;
            BEGIN
                FETCH c_emp_by_dept INTO v_emp_id, v_emp_name, v_salary;
                EXIT WHEN c_emp_by_dept%NOTFOUND;
                
                DBMS_OUTPUT.PUT_LINE('  ' || v_emp_name || ' - ' || v_salary);
            END;
        END LOOP;
        
        CLOSE c_emp_by_dept;
        DBMS_OUTPUT.PUT_LINE('');
    END LOOP;
    
    CLOSE c_departments;
    
END;
/

-- ============================================================================
-- Example 7: Cursor Attributes Usage
-- ============================================================================
DECLARE
    CURSOR c_emp_list IS
        SELECT employee_id, name
        FROM employees
        WHERE salary > 45000;
    
    v_count NUMBER := 0;
    
BEGIN
    DBMS_OUTPUT.PUT_LINE('Cursor ISOPEN before OPEN: ' || 
                         CASE WHEN c_emp_list%ISOPEN THEN 'YES' ELSE 'NO' END);
    
    OPEN c_emp_list;
    
    DBMS_OUTPUT.PUT_LINE('Cursor ISOPEN after OPEN: ' || 
                         CASE WHEN c_emp_list%ISOPEN THEN 'YES' ELSE 'NO' END);
    
    LOOP
        FETCH c_emp_list INTO v_count, v_count;  -- Dummy fetch to test attributes
        
        IF c_emp_list%FOUND THEN
            DBMS_OUTPUT.PUT_LINE('Row found! Total rows so far: ' || c_emp_list%ROWCOUNT);
        END IF;
        
        EXIT WHEN c_emp_list%NOTFOUND;
    END LOOP;
    
    DBMS_OUTPUT.PUT_LINE('Total rows fetched: ' || c_emp_list%ROWCOUNT);
    
    CLOSE c_emp_list;
    
    DBMS_OUTPUT.PUT_LINE('Cursor ISOPEN after CLOSE: ' || 
                         CASE WHEN c_emp_list%ISOPEN THEN 'YES' ELSE 'NO' END);
    
END;
/

-- ============================================================================
-- Example 8: Cursor with Aggregation
-- ============================================================================
DECLARE
    CURSOR c_dept_salary IS
        SELECT 
            department_id,
            COUNT(*) as emp_count,
            AVG(salary) as avg_salary,
            MAX(salary) as max_salary,
            MIN(salary) as min_salary
        FROM employees
        GROUP BY department_id;
    
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== Department Salary Statistics ===');
    DBMS_OUTPUT.PUT_LINE('DeptID | Count | Avg Salary | Max Salary | Min Salary');
    DBMS_OUTPUT.PUT_LINE('-------+-------+------------+------------+----------');
    
    FOR rec IN c_dept_salary LOOP
        DBMS_OUTPUT.PUT_LINE(
            LPAD(rec.department_id, 6) || ' | ' ||
            LPAD(rec.emp_count, 5) || ' | ' ||
            LPAD(ROUND(rec.avg_salary, 2), 10) || ' | ' ||
            LPAD(rec.max_salary, 10) || ' | ' ||
            LPAD(rec.min_salary, 9)
        );
    END LOOP;
    
END;
/

-- ============================================================================
-- CURSOR SUMMARY
-- ============================================================================
--
-- Cursor Declaration:
-- CURSOR cursor_name IS SELECT statement;
-- or with parameters:
-- CURSOR cursor_name (param1 IN type1, param2 IN type2) IS SELECT...;
--
-- Cursor Operations (4 steps):
-- 1. DECLARE cursor
-- 2. OPEN cursor
-- 3. FETCH rows from cursor
-- 4. CLOSE cursor
--
-- FETCH Variations:
-- - FETCH cursor INTO var1, var2, ...;
-- - FETCH cursor INTO record_var;
--
-- Cursor Attributes:
-- - %FOUND: TRUE if last FETCH returned a row
-- - %NOTFOUND: TRUE if last FETCH did NOT return a row
-- - %ROWCOUNT: Number of rows fetched so far
-- - %ISOPEN: TRUE if cursor is currently open
--
-- FOR LOOP Advantage:
-- - Automatically handles OPEN, FETCH, CLOSE
-- - Cleaner code for simple iterations
-- - Syntax: FOR rec IN cursor LOOP ... END LOOP;
--
-- Implicit vs Explicit Cursors:
-- Implicit: Created automatically by Oracle for each SQL statement
-- Explicit: Declared and controlled by programmer for complex processing
--
-- Cursor FOR UPDATE:
-- - Locks rows for exclusive access
-- - Use WHERE CURRENT OF for updates
--
-- Best Practices:
-- 1. Always close cursors in EXCEPTION block
-- 2. Use FOR LOOP for simple iterations
-- 3. Use %ROWTYPE for complete rows
-- 4. Use parameterized cursors for flexibility
-- 5. Handle empty result sets
-- 6. Close cursors to free resources
--
-- ============================================================================
