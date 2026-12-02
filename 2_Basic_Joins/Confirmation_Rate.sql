# Write your MySQL query statement below

/*
CASE WHEN [condition]: Check all the rows for that column (c.action) and return 
    THEN 1: return 1 (for c.action = 'confirmed')
    ELSE 0: return 0 (for c.action = 'timeout' or IS NULL)

AVG(): Go through each row, execute CASE WHEN, Sum the values returned, 
    and finally divides it with total rows 
*/

SELECT s.user_id, ROUND(AVG(CASE WHEN c.action = 'confirmed' THEN 1 ELSE 0 END), 2) AS confirmation_rate
FROM Signups s
LEFT JOIN Confirmations c
ON s.user_id = c.user_id

GROUP BY s.user_id