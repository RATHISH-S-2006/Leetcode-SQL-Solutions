-- LeetCode 1148: Article Views I
-- Difficulty: Easy | MySQL 8

SELECT DISTINCT author_id AS id
FROM Views
WHERE author_id = viewer_id
ORDER BY id;

/*
STEP-BY-STEP LOGIC
Keep self-views, remove duplicate author ids and sort ascending.

WHY THIS APPROACH
Filtering and deduplicating the requested ids directly matches the output.

IMPORTANT SQL CONCEPTS
WHERE, DISTINCT, ORDER BY, alias.

TIME AND SPACE COMPLEXITY
O(n log n) worst-case for deduplication and sorting; indexes may help.
Actual performance depends on indexes, data distribution, MySQL version, and execution plan.
*/
