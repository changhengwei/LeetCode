-- SELF JOIN 
-- JOIN ON the date instead of id, so each row from a will match join with previous date from b
-- id 1 didn't appear on JOIN table, since it doesn't have previous recordDate

SELECT a.id
FROM Weather a
JOIN Weather b
ON b.recordDate = a.recordDate - INTERVAL 1 DAY
AND a.temperature > b.temperature