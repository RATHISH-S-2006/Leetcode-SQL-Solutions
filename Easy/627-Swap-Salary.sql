-- LeetCode 627: Swap Salary
-- Difficulty: Easy | MySQL 8

UPDATE Salary
SET sex = CASE WHEN sex = 'm' THEN 'f' ELSE 'm' END;

/*
STEP-BY-STEP LOGIC
Update every row and map m to f and f to m.

WHY THIS APPROACH
One set-based UPDATE is simpler than separate updates or row-by-row processing.

IMPORTANT SQL CONCEPTS
UPDATE, CASE, set-based operation.

TIME AND SPACE COMPLEXITY
O(n) rows updated; logging and index costs depend on the engine.
Actual performance depends on indexes, data distribution, MySQL version, and execution plan.
*/
