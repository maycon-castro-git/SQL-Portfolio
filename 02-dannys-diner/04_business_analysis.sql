
-- What is the totol amount each customer spent at the restarant?


SELECT
    s.customer_id,
    SUM(m.price) AS total_spent
FROM sales AS s
INNER JOIN menu AS m
    ON s.product_id = m.product_id
GROUP BY s.customer_id
ORDER BY total_spent DESC;