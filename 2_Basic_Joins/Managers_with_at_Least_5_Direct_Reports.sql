/*
HAVING: to filter aggregated groups, used after GROUP BY
WHERE: to filter individual rows, used before GROUP BY

- Used id in GROUP BY and HAVING to avoid duplicate names, as name is not unique
*/

SELECT a.name 
FROM Employee a
JOIN Employee b
ON a.id = b.managerId
GROUP BY a.id
HAVING COUNT(a.id) >= 5