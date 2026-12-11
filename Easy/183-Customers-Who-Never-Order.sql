-- LeetCode 183: Customers Who Never Order
-- Difficulty: Easy
-- Database: MySQL 8

-- Optimal / interview-friendly solution
SELECT c.name AS Customers
FROM Customers AS c
WHERE NOT EXISTS (
    SELECT 1
    FROM Orders AS o
    WHERE o.customerId = c.id
);

/*
LOGIC
1. Examine each customer.
2. The correlated subquery looks for an order belonging to that customer.
3. NOT EXISTS keeps the customer only when no matching order exists.

WHY THIS APPROACH
NOT EXISTS expresses an anti-join and avoids the NULL pitfalls that can occur with NOT IN.

IMPORTANT SQL CONCEPTS
Correlated subquery; NOT EXISTS; anti-join.

TIME AND SPACE COMPLEXITY
O(C + O) expected with an index on Orders.customerId; without it, repeated scans may be more expensive.

Complexity notes are estimates; actual execution depends on indexes,
cardinality, MySQL's optimizer, and the execution plan.
*/
