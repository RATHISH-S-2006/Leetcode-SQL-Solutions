-- LeetCode 511: Game Play Analysis I
-- Difficulty: Easy
-- Database: MySQL 8

-- Optimal / interview-friendly solution
SELECT player_id, MIN(event_date) AS first_login
FROM Activity
GROUP BY player_id;

/*
LOGIC
1. Group activity rows by player.
2. MIN(event_date) finds that player's earliest login date.
3. Return one row per player.

WHY THIS APPROACH
MIN is a direct aggregate for the earliest date and requires no self-join or sorting of the full result.

IMPORTANT SQL CONCEPTS
GROUP BY; MIN; aggregation.

TIME AND SPACE COMPLEXITY
O(n) scan; O(number of players) grouping space.

Complexity notes are estimates; actual execution depends on indexes,
cardinality, MySQL's optimizer, and the execution plan.
*/
