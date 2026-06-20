-- ============================================================================
-- PL/SQL: TRIGGERS
-- 
-- What is a Trigger?
-- - Automatically executes PL/SQL code in response to DML events
-- - Fires when INSERT, UPDATE, or DELETE occurs
-- - Can fire BEFORE or AFTER the event
-- - Can be ROW level or STATEMENT level
--
-- When to use Triggers:
-- - Maintain computed columns
-- - Enforce complex security authorizations
-- - Maintain audit trails
-- - Prevent invalid transactions
-- - Automatically generate values for derived columns
-- - Maintain referential integrity
--
-- Trigger Components:
-- 1. Timing: BEFORE or AFTER
-- 2. Event: INSERT, UPDATE, DELETE
-- 3. Level: ROW or STATEMENT
-- 4. Body: PL/SQL code
--
-- ============================================================================

-- ============================================================================
-- Example 1: BEFORE INSERT Trigger (Validation)
-- ============================================================================
CREATE OR REPLACE TRIGGER trg_validate_employee_salary
BEFORE INSERT ON employees
FOR EACH ROW
DECLARE
    
BEGIN
    -- Validation: Salary cannot be negative
    IF :NEW.salary < 0 THEN
        RAISE_APPLICATION_ERROR(-20001, 'Salary cannot be negative');
    END IF;
    
    -- Validation: Salary should have reasonable value
    IF :NEW.salary > 10000000 THEN
        RAISE_APPLICATION_ERROR(-20002, 'Salary exceeds maximum limit');
    END IF;
    
    -- Set created_date to current date
    :NEW.created_date := SYSDATE;
    
    DBMS_OUTPUT.PUT_LINE('Trigger fired: New employee salary validated');
    
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error in trigger: ' || SQLERRM);
        RAISE;
        
END trg_validate_employee_salary;
/

-- ============================================================================
-- Example 2: AFTER INSERT Trigger (Audit Trail)
-- ============================================================================
-- First create audit table
CREATE TABLE employee_audit (
    audit_id NUMBER PRIMARY KEY,
    action VARCHAR2(10),
    employee_id NUMBER,
    employee_name VARCHAR2(50),
    action_date DATE,
    action_user VARCHAR2(50)
);

CREATE OR REPLACE TRIGGER trg_audit_employee_insert
AFTER INSERT ON employees
FOR EACH ROW
BEGIN
    -- Record the insert in audit table
    INSERT INTO employee_audit (
        audit_id,
        action,
        employee_id,
        employee_name,
        action_date,
        action_user
    )
    VALUES (
        SQ_AUDIT_ID.NEXTVAL,  -- Sequence for audit_id
        'INSERT',
        :NEW.employee_id,
        :NEW.name,
        SYSDATE,
        USER
    );
    
    DBMS_OUTPUT.PUT_LINE('Audit: Employee ' || :NEW.name || ' inserted by ' || USER);
    
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error in audit trigger: ' || SQLERRM);
        
END trg_audit_employee_insert;
/

-- ============================================================================
-- Example 3: BEFORE UPDATE Trigger (Prevent Update of Key Columns)
-- ============================================================================
CREATE OR REPLACE TRIGGER trg_prevent_emp_id_update
BEFORE UPDATE ON employees
FOR EACH ROW
BEGIN
    -- Check if employee_id is being changed
    IF :OLD.employee_id != :NEW.employee_id THEN
        RAISE_APPLICATION_ERROR(-20003, 'Cannot modify Employee ID');
    END IF;
    
    -- If salary is being updated, check new salary
    IF :NEW.salary < :OLD.salary THEN
        DBMS_OUTPUT.PUT_LINE('WARNING: Salary decreased from ' || :OLD.salary || 
                           ' to ' || :NEW.salary);
    END IF;
    
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error in update trigger: ' || SQLERRM);
        RAISE;
        
END trg_prevent_emp_id_update;
/

-- ============================================================================
-- Example 4: AFTER UPDATE Trigger (Audit Changes)
-- ============================================================================
CREATE TABLE salary_history (
    history_id NUMBER PRIMARY KEY,
    employee_id NUMBER,
    old_salary NUMBER,
    new_salary NUMBER,
    change_date DATE,
    changed_by VARCHAR2(50)
);

CREATE OR REPLACE TRIGGER trg_salary_history
AFTER UPDATE OF salary ON employees
FOR EACH ROW
BEGIN
    -- Only record if salary actually changed
    IF :OLD.salary != :NEW.salary THEN
        INSERT INTO salary_history (
            history_id,
            employee_id,
            old_salary,
            new_salary,
            change_date,
            changed_by
        )
        VALUES (
            SQ_HISTORY_ID.NEXTVAL,
            :NEW.employee_id,
            :OLD.salary,
            :NEW.salary,
            SYSDATE,
            USER
        );
        
        DBMS_OUTPUT.PUT_LINE('Salary change recorded for employee ' || :NEW.employee_id);
    END IF;
    
END trg_salary_history;
/

-- ============================================================================
-- Example 5: INSTEAD OF Trigger (For Views)
-- ============================================================================
-- Create a view
CREATE VIEW active_employees AS
SELECT employee_id, name, salary
FROM employees
WHERE status = 'ACTIVE';

-- INSTEAD OF trigger on view
CREATE OR REPLACE TRIGGER trg_instead_of_insert_view
INSTEAD OF INSERT ON active_employees
FOR EACH ROW
BEGIN
    -- Instead of inserting to view, insert to actual table
    INSERT INTO employees (employee_id, name, salary, status, created_date)
    VALUES (:NEW.employee_id, :NEW.name, :NEW.salary, 'ACTIVE', SYSDATE);
    
    DBMS_OUTPUT.PUT_LINE('Employee inserted through view');
    
END trg_instead_of_insert_view;
/

-- ============================================================================
-- Example 6: STATEMENT Level Trigger (Fires once per statement, not per row)
-- ============================================================================
CREATE TABLE delete_log (
    log_id NUMBER PRIMARY KEY,
    table_name VARCHAR2(30),
    rows_deleted NUMBER,
    deletion_date DATE,
    deleted_by VARCHAR2(50)
);

CREATE OR REPLACE TRIGGER trg_log_delete_statement
AFTER DELETE ON employees
BEGIN
    -- This trigger fires ONCE for the entire DELETE statement
    -- Not once for each row (unlike FOR EACH ROW)
    
    INSERT INTO delete_log (
        log_id,
        table_name,
        rows_deleted,
        deletion_date,
        deleted_by
    )
    VALUES (
        SQ_DELETE_LOG_ID.NEXTVAL,
        'EMPLOYEES',
        SQL%ROWCOUNT,  -- Number of rows affected
        SYSDATE,
        USER
    );
    
    DBMS_OUTPUT.PUT_LINE(SQL%ROWCOUNT || ' employees deleted');
    
END trg_log_delete_statement;
/

-- ============================================================================
-- Example 7: Multiple Triggers on Same Event (Order Matters)
-- ============================================================================
-- Trigger 1: Validate
CREATE OR REPLACE TRIGGER trg_validate_insert_1
BEFORE INSERT ON employees
FOR EACH ROW
FOLLOWS trg_validate_employee_salary  -- Execute after specific trigger
BEGIN
    IF :NEW.name IS NULL THEN
        RAISE_APPLICATION_ERROR(-20010, 'Employee name cannot be NULL');
    END IF;
    
    DBMS_OUTPUT.PUT_LINE('Validation 1: Name validation passed');
    
END trg_validate_insert_1;
/

-- Trigger 2: Set defaults
CREATE OR REPLACE TRIGGER trg_set_defaults
BEFORE INSERT ON employees
FOR EACH ROW
PRECEDES trg_validate_insert_1  -- Execute before specific trigger
BEGIN
    IF :NEW.created_date IS NULL THEN
        :NEW.created_date := SYSDATE;
    END IF;
    
    IF :NEW.status IS NULL THEN
        :NEW.status := 'ACTIVE';
    END IF;
    
    DBMS_OUTPUT.PUT_LINE('Trigger: Default values set');
    
END trg_set_defaults;
/

-- ============================================================================
-- Example 8: Using NEW and OLD Keywords
-- ============================================================================
CREATE OR REPLACE TRIGGER trg_compare_old_new
BEFORE UPDATE ON employees
FOR EACH ROW
BEGIN
    -- :NEW contains new values after update
    -- :OLD contains old values before update
    
    IF :NEW.salary > (:OLD.salary * 1.5) THEN
        -- Salary increased by more than 50%
        DBMS_OUTPUT.PUT_LINE('WARNING: Large salary increase for ' || :NEW.name);
        DBMS_OUTPUT.PUT_LINE('Old: ' || :OLD.salary || ', New: ' || :NEW.salary);
    END IF;
    
    -- Track who made the change
    :NEW.modified_by := USER;
    :NEW.modified_date := SYSDATE;
    
END trg_compare_old_new;
/

-- ============================================================================
-- Example 9: Managing Triggers
-- ============================================================================
-- Disable trigger
-- ALTER TRIGGER trg_validate_employee_salary DISABLE;

-- Enable trigger
-- ALTER TRIGGER trg_validate_employee_salary ENABLE;

-- Disable all triggers on table
-- ALTER TABLE employees DISABLE ALL TRIGGERS;

-- Enable all triggers on table
-- ALTER TABLE employees ENABLE ALL TRIGGERS;

-- Drop trigger
-- DROP TRIGGER trg_validate_employee_salary;

-- View trigger information
-- SELECT trigger_name, trigger_type, triggering_event, table_name
-- FROM user_triggers
-- WHERE table_name = 'EMPLOYEES';

-- ============================================================================
-- TRIGGER SUMMARY
-- ============================================================================
--
-- Syntax:
-- CREATE OR REPLACE TRIGGER trigger_name
-- [BEFORE | AFTER] [INSERT | UPDATE | DELETE] ON table_name
-- [FOR EACH ROW]
-- BEGIN
--     -- PL/SQL code
-- END trigger_name;
--
-- Timing:
-- - BEFORE: Fires before the DML statement executes
-- - AFTER: Fires after the DML statement executes
--
-- Events:
-- - INSERT: Fires when new row is inserted
-- - UPDATE: Fires when existing row is updated
-- - DELETE: Fires when row is deleted
--
-- Level:
-- - ROW: Fires once for each affected row
-- - STATEMENT (default): Fires once for entire statement
--
-- Special Variables:
-- :NEW - New values in INSERT and UPDATE (NULL in DELETE)
-- :OLD - Old values in UPDATE and DELETE (NULL in INSERT)
--
-- Common Uses:
-- 1. Validation: Check data before insert/update
-- 2. Audit Trail: Log changes in separate table
-- 3. Derived Columns: Automatically compute values
-- 4. Referential Integrity: Maintain relationships
-- 5. Complex Constraints: More than CHECK constraints allow
-- 6. Automatic Updates: Timestamp on update
-- 7. Business Rules: Enforce complex logic
--
-- SQL%ROWCOUNT:
-- - Returns number of rows affected by last DML statement
-- - Used in STATEMENT level triggers
--
-- Best Practices:
-- 1. Keep triggers simple and focused
-- 2. Document what trigger does
-- 3. Consider performance impact
-- 4. Avoid recursive triggers
-- 5. Use meaningful names (trg_prefix)
-- 6. Include error handling
-- 7. Test thoroughly
-- 8. Monitor trigger execution
--
-- Pitfalls to Avoid:
-- 1. Recursive triggers: Avoid infinite loops
-- 2. Complex logic: Keep it simple
-- 3. Performance: Triggers fire for every row
-- 4. Multiple triggers: Order matters
-- 5. Debugging: Hard to track trigger execution
--
-- Viewing Triggers:
-- SELECT * FROM user_triggers;
-- SELECT * FROM user_trigger_cols;
--
-- ============================================================================
