-- LeetCode 1581: Customer Who Visited but Did Not Make Any Transactions
-- Difficulty: Easy | MySQL 8

SELECT v.customer_id, COUNT(*) AS count_no_trans
FROM Visits v LEFT JOIN Transactions t ON t.visit_id = v.visit_id
WHERE t.transaction_id IS NULL
GROUP BY v.customer_id;

/*
STEP-BY-STEP LOGIC
Left join transactions to visits, keep visits without a transaction, then count those visits per customer.

WHY THIS APPROACH
LEFT JOIN plus IS NULL identifies visits with no transaction.

IMPORTANT SQL CONCEPTS
LEFT JOIN, IS NULL, GROUP BY, COUNT.

TIME AND SPACE COMPLEXITY
O(V + T) expected with index on Transactions.visit_id; grouping uses space for customer groups.
Actual performance depends on indexes, data distribution, MySQL version, and execution plan.
*/
