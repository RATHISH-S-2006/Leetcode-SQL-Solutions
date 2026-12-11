-- LeetCode 1757: Recyclable and Low Fat Products
-- Difficulty: Easy | MySQL 8

SELECT product_id
FROM Products
WHERE low_fats = 'Y' AND recyclable = 'Y';

/*
STEP-BY-STEP LOGIC
Keep products for which both flags are Y.

WHY THIS APPROACH
A direct conjunction is the simplest set-based filter.

IMPORTANT SQL CONCEPTS
WHERE, AND, equality predicates.

TIME AND SPACE COMPLEXITY
O(n) scan; O(1) auxiliary space excluding output.
Actual performance depends on indexes, data distribution, MySQL version, and execution plan.
*/
