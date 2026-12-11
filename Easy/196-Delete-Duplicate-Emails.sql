-- LeetCode 196: Delete Duplicate Emails
-- Difficulty: Easy
-- Database: MySQL 8

-- Optimal / interview-friendly solution
DELETE p1
FROM Person AS p1
JOIN Person AS p2
  ON p1.email = p2.email
 AND p1.id > p2.id;

/*
LOGIC
1. Match rows that share the same email.
2. For each duplicate pair, identify the row with the larger id.
3. Delete that larger-id row; the smallest id for each email remains.

WHY THIS APPROACH
A self-join delete removes duplicates in one statement and deterministically retains the row with the smallest id.

IMPORTANT SQL CONCEPTS
DELETE with JOIN; self-join; duplicate elimination.

TIME AND SPACE COMPLEXITY
Join work depends on indexes; typically O(n log n) with suitable indexes. Space depends on join execution; index email and id where appropriate.

Complexity notes are estimates; actual execution depends on indexes,
cardinality, MySQL's optimizer, and the execution plan.
*/
