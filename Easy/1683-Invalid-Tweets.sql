-- LeetCode 1683: Invalid Tweets
-- Difficulty: Easy | MySQL 8

SELECT tweet_id
FROM Tweets
WHERE CHAR_LENGTH(content) > 15;

/*
STEP-BY-STEP LOGIC
CHAR_LENGTH counts characters; return ids whose content exceeds 15 characters.

WHY THIS APPROACH
CHAR_LENGTH measures characters, unlike LENGTH which measures bytes for multibyte text.

IMPORTANT SQL CONCEPTS
CHAR_LENGTH, WHERE, string function.

TIME AND SPACE COMPLEXITY
O(total content length) to inspect text; O(1) auxiliary space per row.
Actual performance depends on indexes, data distribution, MySQL version, and execution plan.
*/
