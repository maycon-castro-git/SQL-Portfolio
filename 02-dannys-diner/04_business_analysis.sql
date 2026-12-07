-- Total Customer Spending

SELECT
    s.customer_id,
    SUM(m.price) AS total_spent
FROM sales AS s
INNER JOIN menu AS m
    ON s.product_id = m.product_id
GROUP BY s.customer_id
ORDER BY total_spent DESC;


-- Customer Visit Frequency

SELECT
    customer_id,
    COUNT(DISTINCT order_date) AS visit_days
FROM sales
GROUP BY customer_id
ORDER BY visit_days DESC;


-- Most Purchased Product

SELECT
    m.product_name,
    COUNT(*) AS total_purchases
FROM sales AS s
INNER JOIN menu AS m
    ON s.product_id = m.product_id
GROUP BY m.product_name
ORDER BY total_purchases DESC
LIMIT 1;


-- Most Popular Item per Customer

WITH product_ranking AS (
    SELECT
        s.customer_id,
        m.product_name,
        COUNT(*) AS total_purchases,
        DENSE_RANK() OVER (
            PARTITION BY s.customer_id
            ORDER BY COUNT(*) DESC
        ) AS product_rank
    FROM sales AS s
    INNER JOIN menu AS m
        ON s.product_id = m.product_id
    GROUP BY
        s.customer_id,
        m.product_name
)
SELECT
    customer_id,
    product_name,
    total_purchases
FROM product_ranking
WHERE product_rank = 1
ORDER BY customer_id, product_name;


-- Customer Loyalty Points

SELECT
    s.customer_id,
    SUM(
        CASE
            WHEN m.product_name = 'sushi'
                THEN m.price * 20
            ELSE m.price * 10
        END
    ) AS total_points
FROM sales AS s
INNER JOIN menu AS m
    ON s.product_id = m.product_id
GROUP BY s.customer_id
ORDER BY total_points DESC;