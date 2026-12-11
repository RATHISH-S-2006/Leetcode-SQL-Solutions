-- LeetCode 184: Department Highest Salary
-- Difficulty: Medium
-- Database: MySQL 8

-- Optimal / interview-friendly solution
SELECT d.name AS Department,
       e.name AS Employee,
       e.salary AS Salary
FROM Employee AS e
JOIN Department AS d
  ON d.id = e.departmentId
JOIN (
    SELECT departmentId, MAX(salary) AS max_salary
    FROM Employee
    GROUP BY departmentId
) AS m
  ON m.departmentId = e.departmentId
 AND m.max_salary = e.salary;

/*
LOGIC
1. The derived table calculates the maximum salary for each department.
2. Join Employee to that result using departmentId and salary.
3. Join Department to display the department name.
4. Equality with the maximum preserves ties, so every highest-paid employee is returned.

WHY THIS APPROACH
The grouped maximum is computed per department, and joining back returns all employees tied at that maximum.

IMPORTANT SQL CONCEPTS
GROUP BY; MAX; derived table; multi-table JOIN; ties.

TIME AND SPACE COMPLEXITY
O(E log E) worst-case grouping/join work; indexes on departmentId and salary can improve execution. Intermediate space up to O(number of departments).

Complexity notes are estimates; actual execution depends on indexes,
cardinality, MySQL's optimizer, and the execution plan.
*/
