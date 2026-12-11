-- LeetCode 577: Employee Bonus
-- Difficulty: Easy
-- Database: MySQL 8

-- Optimal / interview-friendly solution
SELECT e.name, b.bonus
FROM Employee AS e
LEFT JOIN Bonus AS b
  ON b.empId = e.empId
WHERE b.bonus < 1000
   OR b.bonus IS NULL;

/*
LOGIC
1. LEFT JOIN keeps employees even when no bonus row exists.
2. Keep employees whose bonus is below 1000.
3. Also keep NULL bonus values, which represent employees without a bonus record.

WHY THIS APPROACH
The LEFT JOIN plus explicit NULL check captures both low-bonus employees and employees with no bonus.

IMPORTANT SQL CONCEPTS
LEFT JOIN; NULL; OR predicate.

TIME AND SPACE COMPLEXITY
O(E + B) expected with indexed empId; result space depends on qualifying employees.

Complexity notes are estimates; actual execution depends on indexes,
cardinality, MySQL's optimizer, and the execution plan.
*/
