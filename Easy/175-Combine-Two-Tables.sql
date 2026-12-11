-- LeetCode 175: Combine Two Tables
-- Difficulty: Easy
-- Database: MySQL 8

-- Optimal / interview-friendly solution
SELECT p.firstName, p.lastName, a.city, a.state
FROM Person AS p
LEFT JOIN Address AS a
  ON a.personId = p.personId;

/*
LOGIC
1. Start from Person because every person must remain in the result.
2. LEFT JOIN Address on personId so people without an address are retained.
3. Select only the requested columns; unmatched address columns become NULL.

WHY THIS APPROACH
LEFT JOIN preserves all rows from the left table. An inner join would incorrectly drop people without addresses.

IMPORTANT SQL CONCEPTS
LEFT JOIN; join keys; NULL extension.

TIME AND SPACE COMPLEXITY
O(P + A) expected with indexed join keys; O(P) result space (excluding output storage).

Complexity notes are estimates; actual execution depends on indexes,
cardinality, MySQL's optimizer, and the execution plan.
*/
