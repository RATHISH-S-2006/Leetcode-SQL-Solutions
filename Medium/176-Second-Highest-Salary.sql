-- LeetCode 176: Second Highest Salary
-- Difficulty: Medium
-- Database: MySQL 8

-- Optimal / interview-friendly solution
SELECT (
    SELECT DISTINCT salary
    FROM Employee
    ORDER BY salary DESC
    LIMIT 1 OFFSET 1
) AS SecondHighestSalary;

/*
LOGIC
1. DISTINCT removes duplicate salary values.
2. Sort distinct salaries from highest to lowest.
3. OFFSET 1 skips the highest; LIMIT 1 returns the next distinct value.
4. If no second distinct salary exists, the scalar subquery returns NULL.

WHY THIS APPROACH
This directly expresses the requirement and handles duplicate top salaries. An index on salary can help the ordered lookup.

IMPORTANT SQL CONCEPTS
DISTINCT; ORDER BY; LIMIT/OFFSET; scalar subquery; NULL.

TIME AND SPACE COMPLEXITY
Typically O(n log n) for sorting/deduplication; index-dependent. O(n) worst-case temporary work.

Complexity notes are estimates; actual execution depends on indexes,
cardinality, MySQL's optimizer, and the execution plan.
*/
