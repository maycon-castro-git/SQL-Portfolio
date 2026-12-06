-- Join All The Things

SELECT
    s.customer_id,
    s.order_date,
    m.product_name,
    m.price,
    CASE
        WHEN s.order_date >= mb.join_date THEN 'Y'
        ELSE 'N'
    END AS member
FROM sales AS s
INNER JOIN menu AS m
    ON s.product_id = m.product_id
LEFT JOIN members AS mb
    ON s.customer_id = mb.customer_id
ORDER BY
    s.customer_id,
    s.order_date,
    m.product_name;


-- Rank All The Things

WITH consolidated_sales AS (
    SELECT
        s.customer_id,
        s.order_date,
        m.product_name,
        m.price,
        CASE
            WHEN s.order_date >= mb.join_date THEN 'Y'
            ELSE 'N'
        END AS member
    FROM sales AS s
    INNER JOIN menu AS m
        ON s.product_id = m.product_id
    LEFT JOIN members AS mb
        ON s.customer_id = mb.customer_id
)
SELECT
    customer_id,
    order_date,
    product_name,
    price,
    member,
    CASE
        WHEN member = 'N' THEN NULL
        ELSE RANK() OVER (
            PARTITION BY customer_id, member
            ORDER BY order_date
        )
    END AS ranking
FROM consolidated_sales
ORDER BY
    customer_id,
    order_date,
    product_name;