-- LeetCode 182: Duplicate Emails
-- Difficulty: Easy
-- Database: MySQL 8

-- Optimal / interview-friendly solution
SELECT email
FROM Person
GROUP BY email
HAVING COUNT(*) > 1;

/*
LOGIC
1. GROUP BY forms one group for each email.
2. COUNT(*) counts rows in each group.
3. HAVING keeps only groups containing more than one row.

WHY THIS APPROACH
Aggregation finds duplicates in one grouped pass; HAVING is the correct filter for aggregate results.

IMPORTANT SQL CONCEPTS
GROUP BY; COUNT; HAVING.

TIME AND SPACE COMPLEXITY
O(n log n) for grouping/sorting, or near O(n) with hash aggregation; temporary space up to O(n).

Complexity notes are estimates; actual execution depends on indexes,
cardinality, MySQL's optimizer, and the execution plan.
*/
