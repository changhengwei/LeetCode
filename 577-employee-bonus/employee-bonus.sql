# Write your MySQL query statement below

-- Only LEFT JOIN...WHERE works, as WHERE will remove rows from Left table that did not satisfy the conditions
-- LEFT JOIN...AND can't remove left table rows (will put NULL for column whose value was filtered out)
-- JOIN do not keep the employee that don't have bonus (bonus IS NULL)

SELECT e.name, b.bonus
FROM Employee e
LEFT JOIN Bonus b
ON e.empId = b.empId
WHERE (
    b.bonus < 1000
    OR 
    b.bonus IS NULL
)