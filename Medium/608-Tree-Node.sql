-- LeetCode 608: Tree Node
-- Difficulty: Medium | MySQL 8

SELECT id,
       CASE
           WHEN p_id IS NULL THEN 'Root'
           WHEN id IN (SELECT p_id FROM Tree) THEN 'Inner'
           ELSE 'Leaf'
       END AS type
FROM Tree;

/*
STEP-BY-STEP LOGIC
A NULL parent identifies the root. A node appearing as a p_id has a child and is Inner. Remaining nodes are Leaf.

WHY THIS APPROACH
The CASE expression checks the three node categories directly.

IMPORTANT SQL CONCEPTS
CASE, IS NULL, IN subquery.

TIME AND SPACE COMPLEXITY
O(n) scan plus membership lookup; indexing p_id may help. Temporary space depends on execution.
Actual performance depends on indexes, data distribution, MySQL version, and execution plan.
*/
