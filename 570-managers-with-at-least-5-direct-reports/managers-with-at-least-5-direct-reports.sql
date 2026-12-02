# Write your MySQL query statement below

/*
HAVING: to filter aggregated groups, used after GROUP BY
WHERE: to filter individual rows, used before GROUP BY
*/

SELECT a.name 
FROM Employee a
JOIN Employee b
ON a.id = b.managerId
GROUP BY a.id
HAVING COUNT(a.id) >= 5