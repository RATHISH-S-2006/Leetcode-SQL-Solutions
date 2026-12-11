-- LeetCode 595: Big Countries
-- Difficulty: Easy
-- Database: MySQL 8

-- Optimal / interview-friendly solution
SELECT name, population, area
FROM World
WHERE area >= 3000000
   OR population >= 25000000;

/*
LOGIC
1. Scan each country row.
2. Keep it when its area meets the threshold or its population meets the threshold.
3. Return the requested columns.

WHY THIS APPROACH
A direct predicate is sufficient; no grouping or joins are needed.

IMPORTANT SQL CONCEPTS
WHERE; comparison operators; OR.

TIME AND SPACE COMPLEXITY
O(n) scan; O(1) auxiliary space, excluding output.

Complexity notes are estimates; actual execution depends on indexes,
cardinality, MySQL's optimizer, and the execution plan.
*/
