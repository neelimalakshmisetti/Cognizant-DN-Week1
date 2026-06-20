-- ============================================================================
-- PL/SQL: CONTROL STRUCTURES
-- 
-- Control structures allow conditional execution of code
-- Includes: IF-THEN-ELSE, CASE statements, and Loops
-- ============================================================================

-- ============================================================================
-- Example 1: IF-THEN-ELSE Statement
-- ============================================================================
DECLARE
    v_age NUMBER := 24;
    v_message VARCHAR2(100);
    
BEGIN
    IF v_age < 18 THEN
        v_message := 'Minor - Not eligible';
    ELSIF v_age >= 18 AND v_age < 65 THEN
        v_message := 'Adult - Eligible to work';
    ELSE
        v_message := 'Senior - May need support';
    END IF;
    
    DBMS_OUTPUT.PUT_LINE('Age: ' || v_age);
    DBMS_OUTPUT.PUT_LINE('Status: ' || v_message);
    
END;
/

-- Output:
-- Age: 24
-- Status: Adult - Eligible to work

-- ============================================================================
-- Example 2: IF with Comparison Operators
-- ============================================================================
DECLARE
    v_score NUMBER := 85;
    v_grade VARCHAR2(2);
    
BEGIN
    IF v_score >= 90 THEN
        v_grade := 'A';
    ELSIF v_score >= 80 THEN
        v_grade := 'B';
    ELSIF v_score >= 70 THEN
        v_grade := 'C';
    ELSIF v_score >= 60 THEN
        v_grade := 'D';
    ELSE
        v_grade := 'F';
    END IF;
    
    DBMS_OUTPUT.PUT_LINE('Score: ' || v_score);
    DBMS_OUTPUT.PUT_LINE('Grade: ' || v_grade);
    
END;
/

-- Output:
-- Score: 85
-- Grade: B

-- ============================================================================
-- Example 3: Nested IF Statements
-- ============================================================================
DECLARE
    v_salary   NUMBER := 50000;
    v_is_senior BOOLEAN := TRUE;
    v_raise    NUMBER;
    
BEGIN
    IF v_salary >= 40000 THEN
        -- If salary is high
        IF v_is_senior THEN
            v_raise := v_salary * 0.15;  -- 15% raise
            DBMS_OUTPUT.PUT_LINE('Senior employee gets 15% raise');
        ELSE
            v_raise := v_salary * 0.10;  -- 10% raise
            DBMS_OUTPUT.PUT_LINE('Junior employee gets 10% raise');
        END IF;
    ELSE
        v_raise := v_salary * 0.05;      -- 5% raise
        DBMS_OUTPUT.PUT_LINE('Entry-level employee gets 5% raise');
    END IF;
    
    DBMS_OUTPUT.PUT_LINE('Current Salary: ' || v_salary);
    DBMS_OUTPUT.PUT_LINE('Raise Amount: ' || ROUND(v_raise, 2));
    DBMS_OUTPUT.PUT_LINE('New Salary: ' || ROUND(v_salary + v_raise, 2));
    
END;
/

-- ============================================================================
-- Example 4: CASE Statement (Simple)
-- ============================================================================
DECLARE
    v_department VARCHAR2(20) := 'IT';
    v_budget     NUMBER;
    
BEGIN
    -- CASE statement for multiple conditions
    CASE v_department
        WHEN 'IT' THEN
            v_budget := 100000;
        WHEN 'HR' THEN
            v_budget := 50000;
        WHEN 'SALES' THEN
            v_budget := 75000;
        WHEN 'FINANCE' THEN
            v_budget := 60000;
        ELSE
            v_budget := 40000;
    END CASE;
    
    DBMS_OUTPUT.PUT_LINE('Department: ' || v_department);
    DBMS_OUTPUT.PUT_LINE('Budget Allocated: ' || v_budget);
    
END;
/

-- Output:
-- Department: IT
-- Budget Allocated: 100000

-- ============================================================================
-- Example 5: CASE Statement (Searched - with expressions)
-- ============================================================================
DECLARE
    v_marks    NUMBER := 85;
    v_feedback VARCHAR2(100);
    
BEGIN
    -- Searched CASE (more flexible)
    CASE
        WHEN v_marks >= 90 THEN
            v_feedback := 'Excellent performance!';
        WHEN v_marks >= 75 THEN
            v_feedback := 'Good performance!';
        WHEN v_marks >= 60 THEN
            v_feedback := 'Acceptable performance';
        ELSE
            v_feedback := 'Needs improvement';
    END CASE;
    
    DBMS_OUTPUT.PUT_LINE('Marks: ' || v_marks);
    DBMS_OUTPUT.PUT_LINE('Feedback: ' || v_feedback);
    
END;
/

-- ============================================================================
-- Example 6: Logical Operators (AND, OR, NOT)
-- ============================================================================
DECLARE
    v_age         NUMBER := 25;
    v_experience  NUMBER := 5;
    v_eligible    BOOLEAN;
    
BEGIN
    -- AND - both conditions must be true
    IF v_age >= 21 AND v_experience >= 2 THEN
        DBMS_OUTPUT.PUT_LINE('Eligible for promotion');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Not eligible for promotion');
    END IF;
    
    -- OR - at least one condition must be true
    IF v_age > 50 OR v_experience > 10 THEN
        DBMS_OUTPUT.PUT_LINE('Eligible for senior position');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Not eligible for senior position');
    END IF;
    
    -- NOT - negates condition
    IF NOT (v_age < 18) THEN
        DBMS_OUTPUT.PUT_LINE('Adult');
    END IF;
    
END;
/

-- ============================================================================
-- Example 7: LOOP (Basic Loop)
-- ============================================================================
DECLARE
    v_counter NUMBER := 1;
    
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== BASIC LOOP ===');
    
    LOOP
        DBMS_OUTPUT.PUT_LINE('Iteration: ' || v_counter);
        v_counter := v_counter + 1;
        
        IF v_counter > 5 THEN
            EXIT;  -- Exit the loop
        END IF;
    END LOOP;
    
    DBMS_OUTPUT.PUT_LINE('Loop completed');
    
END;
/

-- Output:
-- === BASIC LOOP ===
-- Iteration: 1
-- Iteration: 2
-- Iteration: 3
-- Iteration: 4
-- Iteration: 5
-- Loop completed

-- ============================================================================
-- Example 8: WHILE LOOP
-- ============================================================================
DECLARE
    v_counter NUMBER := 1;
    
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== WHILE LOOP ===');
    
    WHILE v_counter <= 5 LOOP
        DBMS_OUTPUT.PUT_LINE('Count: ' || v_counter);
        v_counter := v_counter + 1;
    END LOOP;
    
    DBMS_OUTPUT.PUT_LINE('While loop completed');
    
END;
/

-- ============================================================================
-- Example 9: FOR LOOP (ascending)
-- ============================================================================
DECLARE
    
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== FOR LOOP (1 to 10) ===');
    
    FOR i IN 1..10 LOOP
        IF MOD(i, 2) = 0 THEN
            DBMS_OUTPUT.PUT_LINE(i || ' is even');
        ELSE
            DBMS_OUTPUT.PUT_LINE(i || ' is odd');
        END IF;
    END LOOP;
    
END;
/

-- ============================================================================
-- Example 10: FOR LOOP (descending)
-- ============================================================================
DECLARE
    
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== FOR LOOP (10 to 1) REVERSE ===');
    
    FOR i IN REVERSE 1..10 LOOP
        IF i <= 5 THEN
            DBMS_OUTPUT.PUT_LINE(i);
        END IF;
    END LOOP;
    
END;
/

-- Output:
-- 5
-- 4
-- 3
-- 2
-- 1

-- ============================================================================
-- Example 11: Loop with EXIT WHEN
-- ============================================================================
DECLARE
    v_sum      NUMBER := 0;
    v_counter  NUMBER := 1;
    
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== LOOP with EXIT WHEN ===');
    
    LOOP
        v_sum := v_sum + v_counter;
        DBMS_OUTPUT.PUT_LINE('Adding: ' || v_counter || ', Sum so far: ' || v_sum);
        
        v_counter := v_counter + 1;
        
        EXIT WHEN v_counter > 5;  -- Exit when condition is true
    END LOOP;
    
    DBMS_OUTPUT.PUT_LINE('Final Sum: ' || v_sum);
    
END;
/

-- ============================================================================
-- Example 12: CONTINUE Statement
-- ============================================================================
DECLARE
    
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== LOOP with CONTINUE ===');
    
    FOR i IN 1..10 LOOP
        -- Skip even numbers
        IF MOD(i, 2) = 0 THEN
            CONTINUE;  -- Skip to next iteration
        END IF;
        
        DBMS_OUTPUT.PUT_LINE('Odd number: ' || i);
    END LOOP;
    
END;
/

-- Output:
-- Odd number: 1
-- Odd number: 3
-- Odd number: 5
-- Odd number: 7
-- Odd number: 9

-- ============================================================================
-- Example 13: Combining Loops and Conditionals
-- ============================================================================
DECLARE
    
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== MULTIPLICATION TABLE (5) ===');
    
    FOR i IN 1..10 LOOP
        DBMS_OUTPUT.PUT_LINE('5 x ' || i || ' = ' || (5 * i));
    END LOOP;
    
END;
/

-- Output:
-- 5 x 1 = 5
-- 5 x 2 = 10
-- 5 x 3 = 15
-- ... (and so on)

-- ============================================================================
-- CONTROL STRUCTURE SUMMARY
-- ============================================================================
--
-- IF-THEN-ELSE:
-- - Basic conditional
-- - Uses: IF, ELSIF, ELSE, END IF
-- - When: Simple conditions
--
-- CASE Statement:
-- - Multiple conditions
-- - Two types: Simple CASE and Searched CASE
-- - When: Many alternatives
--
-- LOOP:
-- - Basic loop with EXIT
-- - When: Uncertain number of iterations
-- - Syntax: LOOP ... EXIT ... END LOOP;
--
-- WHILE Loop:
-- - Continues while condition is TRUE
-- - When: Condition-based iteration
-- - Syntax: WHILE condition LOOP ... END LOOP;
--
-- FOR Loop:
-- - Iterates fixed number of times
-- - When: Known number of iterations
-- - Syntax: FOR i IN start..end LOOP ... END LOOP;
--
-- EXIT Statement:
-- - Breaks out of loop immediately
-- - EXIT WHEN condition: conditional exit
--
-- CONTINUE Statement:
-- - Skips to next iteration
-- - CONTINUE WHEN condition: conditional continue
--
-- Comparison Operators:
-- =, !=, <, >, <=, >=
--
-- Logical Operators:
-- AND, OR, NOT
--
-- ============================================================================
