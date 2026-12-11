-- LeetCode 1075: Project Employees I
-- Difficulty: Easy | MySQL 8

SELECT p.project_id,
       ROUND(AVG(e.experience_years), 2) AS average_years
FROM Project p JOIN Employee e ON e.employee_id = p.employee_id
GROUP BY p.project_id;

/*
STEP-BY-STEP LOGIC
Join assignments to employee experience, group by project and calculate the rounded average.

WHY THIS APPROACH
One join and grouped AVG computes the required project-level metric.

IMPORTANT SQL CONCEPTS
JOIN, GROUP BY, AVG, ROUND.

TIME AND SPACE COMPLEXITY
O(P) expected with indexed Employee.employee_id; grouping may require sorting and temporary space.
Actual performance depends on indexes, data distribution, MySQL version, and execution plan.
*/
