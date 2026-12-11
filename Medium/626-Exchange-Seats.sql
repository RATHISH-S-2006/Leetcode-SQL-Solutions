-- LeetCode 626: Exchange Seats
-- Difficulty: Medium
-- Database: MySQL 8

-- Optimal / interview-friendly solution
SELECT
    CASE
        WHEN id % 2 = 1 AND id = (SELECT MAX(id) FROM Seat)
            THEN id
        WHEN id % 2 = 1 THEN id + 1
        ELSE id - 1
    END AS id,
    student
FROM Seat
ORDER BY id;

/*
LOGIC
1. For an odd id that is not the last row, use id + 1.
2. For an even id, use id - 1.
3. If the id is odd and is the maximum id, keep it unchanged.
4. Sort by the calculated id to show the swapped order.

WHY THIS APPROACH
A CASE expression calculates the new position without a self-join. The maximum-id check handles an odd number of rows.

IMPORTANT SQL CONCEPTS
CASE; modulo; scalar aggregate subquery; ORDER BY.

TIME AND SPACE COMPLEXITY
O(n log n) due to sorting; O(1) extra per row plus sort workspace.

Complexity notes are estimates; actual execution depends on indexes,
cardinality, MySQL's optimizer, and the execution plan.
*/
