-- LeetCode 1050: Actors and Directors Who Cooperated at Least Three Times
-- Difficulty: Easy | MySQL 8

SELECT actor_id, director_id
FROM ActorDirector
GROUP BY actor_id, director_id
HAVING COUNT(*) >= 3;

/*
STEP-BY-STEP LOGIC
Group by actor-director pair, count collaborations and keep pairs with at least three rows.

WHY THIS APPROACH
One grouped aggregation directly finds qualifying pairs.

IMPORTANT SQL CONCEPTS
GROUP BY, HAVING, COUNT.

TIME AND SPACE COMPLEXITY
O(n log n) worst-case grouping; O(number of pairs) temporary space.
Actual performance depends on indexes, data distribution, MySQL version, and execution plan.
*/
