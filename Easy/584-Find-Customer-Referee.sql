-- LeetCode 584: Find Customer Referee
-- Difficulty: Easy
-- Database: MySQL 8

-- Optimal / interview-friendly solution
SELECT name
FROM Customer
WHERE referee_id <> 2
   OR referee_id IS NULL;

/*
LOGIC
1. Select customers whose referee is not 2.
2. Include NULL referee_id values explicitly because comparisons with NULL evaluate to UNKNOWN.

WHY THIS APPROACH
The explicit IS NULL condition is necessary; <> 2 alone excludes NULL values.

IMPORTANT SQL CONCEPTS
WHERE; comparison; three-valued NULL logic.

TIME AND SPACE COMPLEXITY
O(n) table scan; O(1) auxiliary space, excluding output.

Complexity notes are estimates; actual execution depends on indexes,
cardinality, MySQL's optimizer, and the execution plan.
*/
