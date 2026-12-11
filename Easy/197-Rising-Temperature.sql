-- LeetCode 197: Rising Temperature
-- Difficulty: Easy
-- Database: MySQL 8

-- Optimal / interview-friendly solution
SELECT w1.id
FROM Weather AS w1
JOIN Weather AS w2
  ON w1.recordDate = DATE_ADD(w2.recordDate, INTERVAL 1 DAY)
WHERE w1.temperature > w2.temperature;

/*
LOGIC
1. Treat w1 as the current day's record and w2 as the previous day's record.
2. Match dates exactly one day apart.
3. Return the current record id only when its temperature is higher.

WHY THIS APPROACH
The date join ensures consecutive calendar days; it avoids relying on row order or adjacent ids.

IMPORTANT SQL CONCEPTS
Self JOIN; DATE_ADD; date comparison.

TIME AND SPACE COMPLEXITY
O(n log n) with an index on recordDate; potentially O(n²) without an efficient join/index. Output space depends on matches.

Complexity notes are estimates; actual execution depends on indexes,
cardinality, MySQL's optimizer, and the execution plan.
*/
