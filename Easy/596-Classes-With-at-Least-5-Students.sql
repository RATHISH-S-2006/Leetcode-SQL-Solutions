-- LeetCode 596: Classes With at Least 5 Students
-- Difficulty: Easy
-- Database: MySQL 8

-- Optimal / interview-friendly solution
SELECT class
FROM Courses
GROUP BY class
HAVING COUNT(DISTINCT student) >= 5;

/*
LOGIC
1. Group records by class.
2. Count distinct students in each class.
3. HAVING keeps classes with at least five different students.

WHY THIS APPROACH
COUNT(DISTINCT) follows the requirement even if duplicate enrollment rows exist.

IMPORTANT SQL CONCEPTS
GROUP BY; HAVING; COUNT(DISTINCT).

TIME AND SPACE COMPLEXITY
O(n log n) worst-case grouping; temporary space up to O(n).

Complexity notes are estimates; actual execution depends on indexes,
cardinality, MySQL's optimizer, and the execution plan.
*/
