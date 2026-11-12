/*
    +-------------+---------+
    | Column Name | Type    |
    +-------------+---------+
    | id          | int     |
    | name        | varchar |
    | referee_id  | int     |
    +-------------+---------+
    In SQL, id is the primary key column for this table.
    Each row of this table indicates the id of a customer, their name, and the id of the customer who referred them.
*/

-- Select the names of all customers who were not referred by the customer with id = 2
-- or who were not referred by any customer.
SELECT name
FROM Customer
WHERE referee_id != 2 OR referee_id IS NULL;