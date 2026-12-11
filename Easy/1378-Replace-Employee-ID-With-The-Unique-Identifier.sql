-- LeetCode 1378: Replace Employee ID With The Unique Identifier
-- Difficulty: Easy | MySQL 8

SELECT u.unique_id, e.name
FROM Employees e LEFT JOIN EmployeeUNI u ON u.id = e.id;

/*
STEP-BY-STEP LOGIC
Start from all employees and left join the optional identifier mapping. Missing mappings produce NULL.

WHY THIS APPROACH
LEFT JOIN preserves employees without a matching EmployeeUNI row.

IMPORTANT SQL CONCEPTS
LEFT JOIN, key matching, NULL.

TIME AND SPACE COMPLEXITY
O(E + U) expected with indexed ids; plan-dependent.
Actual performance depends on indexes, data distribution, MySQL version, and execution plan.
*/
