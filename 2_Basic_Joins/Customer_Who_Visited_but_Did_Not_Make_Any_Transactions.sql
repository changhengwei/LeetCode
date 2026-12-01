SELECT v.customer_id, COUNT(v.customer_id) AS count_no_trans
FROM Visits v
LEFT JOIN Transactions t
ON v.visit_id = t.visit_id
WHERE transaction_id IS NULL
GROUP BY v.customer_id

-- GROUP BY the column from left table (LEFT JOIN), which is/can repeated in right table
-- Usually the same column used in COUNT()