-- LeetCode 607: Sales Person
-- Difficulty: Easy
-- Database: MySQL 8

-- Optimal / interview-friendly solution
SELECT s.name
FROM SalesPerson AS s
WHERE NOT EXISTS (
    SELECT 1
    FROM Orders AS o
    JOIN Company AS c
      ON c.com_id = o.com_id
    WHERE o.sales_id = s.sales_id
      AND c.name = 'RED'
);

/*
LOGIC
1. For each salesperson, search for an order associated with company RED.
2. The subquery joins Orders to Company to identify RED orders.
3. NOT EXISTS returns salespeople for whom no such order exists.

WHY THIS APPROACH
The anti-join excludes anyone with even one qualifying RED order and naturally includes salespeople with no orders.

IMPORTANT SQL CONCEPTS
NOT EXISTS; correlated subquery; JOIN; anti-join.

TIME AND SPACE COMPLEXITY
O(S + O + C) expected with indexes on sales_id and com_id; otherwise plan-dependent.

Complexity notes are estimates; actual execution depends on indexes,
cardinality, MySQL's optimizer, and the execution plan.
*/
