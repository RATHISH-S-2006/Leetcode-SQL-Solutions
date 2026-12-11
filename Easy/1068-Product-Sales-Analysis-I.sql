-- LeetCode 1068: Product Sales Analysis I
-- Difficulty: Easy | MySQL 8

SELECT p.product_name, s.year, s.price
FROM Sales s JOIN Product p ON p.product_id = s.product_id;

/*
STEP-BY-STEP LOGIC
Join each sales row to its product record to retrieve product name, year and price.

WHY THIS APPROACH
An equijoin on product_id retrieves the descriptive attribute while preserving sales rows.

IMPORTANT SQL CONCEPTS
INNER JOIN, primary/foreign key relationship.

TIME AND SPACE COMPLEXITY
O(S) expected with indexed Product.product_id; otherwise plan-dependent.
Actual performance depends on indexes, data distribution, MySQL version, and execution plan.
*/
