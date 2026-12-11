-- LeetCode 610: Triangle Judgement
-- Difficulty: Easy
-- Database: MySQL 8

-- Optimal / interview-friendly solution
SELECT x, y, z,
       CASE
           WHEN x + y > z
            AND x + z > y
            AND y + z > x
           THEN 'Yes'
           ELSE 'No'
       END AS triangle
FROM Triangle;

/*
LOGIC
1. Apply the triangle inequality: the sum of any two sides must be greater than the third.
2. Check all three inequalities.
3. Return Yes only when every condition is true.

WHY THIS APPROACH
Three constant-time comparisons per row are sufficient; no joins or aggregation are required.

IMPORTANT SQL CONCEPTS
CASE; boolean predicates; triangle inequality.

TIME AND SPACE COMPLEXITY
O(n) scan; O(1) auxiliary space, excluding output.

Complexity notes are estimates; actual execution depends on indexes,
cardinality, MySQL's optimizer, and the execution plan.
*/
