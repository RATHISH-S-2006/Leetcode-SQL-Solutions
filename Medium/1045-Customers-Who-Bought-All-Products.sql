-- LeetCode 1045: Customers Who Bought All Products
-- Difficulty: Medium | MySQL 8

SELECT customer_id
FROM Customer
GROUP BY customer_id
HAVING COUNT(DISTINCT product_key) = (SELECT COUNT(*) FROM Product);

/*
STEP-BY-STEP LOGIC
Count total products. Group purchases by customer, count distinct products and retain customers whose count equals the total.

WHY THIS APPROACH
Distinct counting prevents repeat purchases from inflating the count; the Product table defines the full required set.

IMPORTANT SQL CONCEPTS
GROUP BY, HAVING, COUNT(DISTINCT), scalar subquery.

TIME AND SPACE COMPLEXITY
O(n log n) worst-case grouping plus O(p) product count; temporary space up to O(n).
Actual performance depends on indexes, data distribution, MySQL version, and execution plan.
*/
