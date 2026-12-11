-- LeetCode 586: Customer Placing the Largest Number of Orders
-- Difficulty: Easy
-- Database: MySQL 8

-- Optimal / interview-friendly solution
SELECT customer_number
FROM Orders
GROUP BY customer_number
ORDER BY COUNT(*) DESC
LIMIT 1;

/*
LOGIC
1. Group orders by customer.
2. Count orders in each group.
3. Sort counts descending and return the first customer.

WHY THIS APPROACH
This is a concise aggregate-and-top-row solution. The problem guarantees a unique largest count.

IMPORTANT SQL CONCEPTS
GROUP BY; COUNT; ORDER BY; LIMIT.

TIME AND SPACE COMPLEXITY
O(n log n) due to sorting grouped results; O(number of customers) grouping space.

Complexity notes are estimates; actual execution depends on indexes,
cardinality, MySQL's optimizer, and the execution plan.
*/
