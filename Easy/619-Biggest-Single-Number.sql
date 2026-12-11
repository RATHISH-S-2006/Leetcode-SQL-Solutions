-- LeetCode 619: Biggest Single Number
-- Difficulty: Easy
-- Database: MySQL 8

-- Optimal / interview-friendly solution
SELECT MAX(num) AS num
FROM (
    SELECT num
    FROM MyNumbers
    GROUP BY num
    HAVING COUNT(*) = 1
) AS single_values;

/*
LOGIC
1. Group rows by num.
2. Keep values appearing exactly once using HAVING COUNT(*) = 1.
3. MAX selects the largest remaining value.
4. If no value qualifies, MAX returns NULL.

WHY THIS APPROACH
The grouped filter enforces the single-occurrence rule before taking the maximum.

IMPORTANT SQL CONCEPTS
GROUP BY; HAVING; COUNT; MAX; derived table.

TIME AND SPACE COMPLEXITY
O(n log n) worst-case grouping; O(n) temporary space.

Complexity notes are estimates; actual execution depends on indexes,
cardinality, MySQL's optimizer, and the execution plan.
*/
