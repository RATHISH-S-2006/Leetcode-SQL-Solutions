-- LeetCode 620: Not Boring Movies
-- Difficulty: Easy
-- Database: MySQL 8

-- Optimal / interview-friendly solution
SELECT *
FROM Cinema
WHERE id % 2 = 1
  AND description <> 'boring'
ORDER BY rating DESC;

/*
LOGIC
1. id % 2 = 1 selects odd ids.
2. Exclude rows whose description is boring.
3. Sort the remaining movies by rating descending.

WHY THIS APPROACH
Simple predicates filter rows before the final sort; this directly matches the conditions.

IMPORTANT SQL CONCEPTS
Modulo; WHERE; AND; ORDER BY.

TIME AND SPACE COMPLEXITY
O(n log n) when sorting qualifying rows; O(n) worst-case sort space.

Complexity notes are estimates; actual execution depends on indexes,
cardinality, MySQL's optimizer, and the execution plan.
*/
