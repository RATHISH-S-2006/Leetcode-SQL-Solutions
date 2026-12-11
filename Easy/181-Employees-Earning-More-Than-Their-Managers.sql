-- LeetCode 181: Employees Earning More Than Their Managers
-- Difficulty: Easy
-- Database: MySQL 8

-- Optimal / interview-friendly solution
SELECT e.name AS Employee
FROM Employee AS e
JOIN Employee AS m
  ON e.managerId = m.id
WHERE e.salary > m.salary;

/*
LOGIC
1. Alias Employee twice: e represents the employee and m represents their manager.
2. Match each employee's managerId with the manager's id.
3. Keep rows where the employee salary exceeds the manager salary.

WHY THIS APPROACH
A self-join compares each employee directly with the corresponding manager without extra scans or procedural logic.

IMPORTANT SQL CONCEPTS
Self JOIN; table aliases; comparison predicate.

TIME AND SPACE COMPLEXITY
O(n) expected with an index on id; otherwise join cost depends on the execution plan. O(n) worst-case join work.

Complexity notes are estimates; actual execution depends on indexes,
cardinality, MySQL's optimizer, and the execution plan.
*/
