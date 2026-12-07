-- Customer Summary View

CREATE OR REPLACE VIEW vw_customer_summary AS
SELECT
    s.customer_id,
    COUNT(*) AS total_items,
    COUNT(DISTINCT s.order_date) AS visit_days,
    SUM(m.price) AS total_spent,
    ROUND(AVG(m.price), 2) AS avg_item_value,
    ROUND(
        SUM(m.price)::NUMERIC /
        COUNT(DISTINCT s.order_date),
        2
    ) AS avg_daily_spending
FROM sales AS s
INNER JOIN menu AS m
    ON s.product_id = m.product_id
GROUP BY s.customer_id;

-- Select View

SELECT *
FROM vw_customer_summary
ORDER BY total_spent DESC;


-- Product Performance View

CREATE OR REPLACE VIEW vw_product_performance AS
SELECT
    m.product_id,
    m.product_name,
    m.price AS unit_price,
    COUNT(*) AS total_items_sold,
    SUM(m.price) AS total_revenue,
    ROUND(
        SUM(m.price) * 100.0 /
        SUM(SUM(m.price)) OVER (),
        2
    ) AS revenue_percentage
FROM sales AS s
INNER JOIN menu AS m
    ON s.product_id = m.product_id
GROUP BY
    m.product_id,
    m.product_name,
    m.price;


-- Select View

SELECT *
FROM vw_product_performance
ORDER BY total_revenue DESC;


-- Monthly Revenue View

CREATE OR REPLACE VIEW vw_monthly_revenue AS
WITH monthly_sales AS (
    SELECT
        DATE_TRUNC('month', s.order_date)::DATE
            AS revenue_month,
        COUNT(*) AS total_items_sold,
        COUNT(DISTINCT s.customer_id)
            AS unique_customers,
        SUM(m.price) AS monthly_revenue
    FROM sales AS s
    INNER JOIN menu AS m
        ON s.product_id = m.product_id
    GROUP BY DATE_TRUNC('month', s.order_date)
),
revenue_comparison AS (
    SELECT
        *,
        LAG(monthly_revenue) OVER (
            ORDER BY revenue_month
        ) AS previous_month_revenue
    FROM monthly_sales
)
SELECT
    *,
    monthly_revenue - previous_month_revenue
        AS revenue_difference,
    ROUND(
        (monthly_revenue - previous_month_revenue)
        * 100.0 /
        NULLIF(previous_month_revenue, 0),
        2
    ) AS growth_percentage
FROM revenue_comparison;


-- Select View

SELECT *
FROM vw_monthly_revenue
ORDER BY revenue_month;


-- Validation Views

SELECT
    table_schema,
    table_name
FROM information_schema.views
WHERE table_name IN (
    'vw_customer_summary',
    'vw_product_performance',
    'vw_monthly_revenue'
)
ORDER BY table_name;