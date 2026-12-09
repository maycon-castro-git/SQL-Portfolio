-- Total Revenue

SELECT
    SUM(m.price) AS total_revenue
FROM sales AS s
INNER JOIN menu AS m
    ON s.product_id = m.product_id;

-- Revenue by Product 

SELECT
    m.product_name,
    COUNT(*) AS total_items_sold,
    m.price AS unit_price,
    SUM(m.price) AS total_revenue
FROM sales AS s
INNER JOIN menu AS m
    ON s.product_id = m.product_id
GROUP BY
    m.product_name,
    m.price
ORDER BY total_revenue DESC;


-- Revenue Contribution by Product 

SELECT
    m.product_name,
    SUM(m.price) AS product_revenue,
    ROUND(
        SUM(m.price) * 100.0 /
        NULLIF(SUM(SUM(m.price)) OVER (), 0),
        2
    ) AS revenue_percentage 
FROM sales AS s
INNER JOIN menu AS m
    ON s.product_id = m.product_id
GROUP BY m.product_name
ORDER BY revenue_percentage DESC;

-- Average Customer Spending

SELECT
    s.customer_id,
    COUNT(*) AS total_items,
    COUNT(DISTINCT s.order_date) AS total_visit_days,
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
GROUP BY s.customer_id
ORDER BY avg_daily_spending DESC;


-- Monthly Revenue

SELECT
    DATE_TRUNC('month', s.order_date)::DATE AS revenue_month,
    COUNT(*) AS total_items_sold,
    COUNT(DISTINCT s.customer_id) AS unique_customers,
    SUM(m.price) AS monthly_revenue
FROM sales AS s
INNER JOIN menu AS m
    ON s.product_id = m.product_id
GROUP BY DATE_TRUNC('month', s.order_date)
ORDER BY revenue_month;


-- Monthly Revenue Growth (MoM)

WITH monthly_sales AS (
    SELECT
        DATE_TRUNC('month', s.order_date)::DATE AS revenue_month,
        SUM(m.price) AS monthly_revenue
    FROM sales AS s
    INNER JOIN menu AS m
        ON s.product_id = m.product_id
    GROUP BY DATE_TRUNC('month', s.order_date)
),
revenue_comparison AS (
    SELECT
        revenue_month,
        monthly_revenue,
        LAG(monthly_revenue) OVER (
            ORDER BY revenue_month
        ) AS previous_month_revenue
    FROM monthly_sales
)
SELECT
    revenue_month,
    monthly_revenue,
    previous_month_revenue,
    monthly_revenue - previous_month_revenue AS revenue_difference,
    ROUND(
        (monthly_revenue - previous_month_revenue) * 100.0 /
        NULLIF(previous_month_revenue, 0),
        2
    ) AS growth_percentage
FROM revenue_comparison
ORDER BY revenue_month;


-- Membership Impact

WITH membership_sales AS (
    SELECT
        s.customer_id,
        s.order_date,
        m.price,
        CASE
            WHEN s.order_date >= mb.join_date
                THEN 'After Membership'
            ELSE 'Before Membership'
        END AS membership_period
    FROM sales AS s
    INNER JOIN menu AS m
        ON s.product_id = m.product_id
    INNER JOIN members AS mb
        ON s.customer_id = mb.customer_id
)
SELECT
    customer_id,
    membership_period,
    COUNT(*) AS total_items,
    COUNT(DISTINCT order_date) AS visit_days,
    SUM(price) AS total_spent,
    ROUND(
        SUM(price)::NUMERIC /
        COUNT(DISTINCT order_date),
        2
    ) AS avg_daily_spending
FROM membership_sales
GROUP BY
    customer_id,
    membership_period
ORDER BY
    customer_id,
    CASE
        WHEN membership_period = 'Before Membership'
            THEN 1
        ELSE 2
    END;


-- Average Days Between Visits

WITH customer_visits AS (
    SELECT DISTINCT
        customer_id,
        order_date
    FROM sales
),
visit_history AS (
    SELECT
        customer_id,
        order_date,
        LAG(order_date) OVER (
            PARTITION BY customer_id
            ORDER BY order_date
        ) AS previous_visit
    FROM customer_visits
)
SELECT
    customer_id,
    order_date,
    previous_visit,
    order_date - previous_visit AS days_between_visits
FROM visit_history
ORDER BY
    customer_id,
    order_date;


-- Customer Visit Intervals

WITH customer_visits AS (
    SELECT DISTINCT
        customer_id,
        order_date
    FROM sales
),
visit_history AS (
    SELECT
        customer_id,
        order_date,
        LAG(order_date) OVER (
            PARTITION BY customer_id
            ORDER BY order_date
        ) AS previous_visit
    FROM customer_visits
)
SELECT
    customer_id,
    order_date,
    previous_visit,
    order_date - previous_visit AS days_between_visits
FROM visit_history
ORDER BY
    customer_id,
    order_date;


-- Average Days Between Visits

WITH customer_visits AS (
    SELECT DISTINCT
        customer_id,
        order_date
    FROM sales
),
visit_intervals AS (
    SELECT
        customer_id,
        order_date - LAG(order_date) OVER (
            PARTITION BY customer_id
            ORDER BY order_date
        ) AS days_between_visits
    FROM customer_visits
)
SELECT
    customer_id,
    COUNT(days_between_visits) AS total_intervals,
    ROUND(AVG(days_between_visits), 2) AS avg_days_between_visits,
    MIN(days_between_visits) AS min_days,
    MAX(days_between_visits) AS max_days
FROM visit_intervals
GROUP BY customer_id
ORDER BY avg_days_between_visits;


-- Customer Revenue Ranking

WITH customer_revenue AS (
    SELECT
        s.customer_id,
        COUNT(*) AS total_items,
        COUNT(DISTINCT s.order_date) AS visit_days,
        SUM(m.price) AS total_spent
    FROM sales AS s
    INNER JOIN menu AS m
        ON s.product_id = m.product_id
    GROUP BY s.customer_id
)
SELECT
    customer_id,
    total_items,
    visit_days,
    total_spent,
    DENSE_RANK() OVER (
        ORDER BY total_spent DESC
    ) AS customer_rank,
    ROUND(
        total_spent * 100.0 /
        SUM(total_spent) OVER (),
        2
    ) AS revenue_percentage
FROM customer_revenue
ORDER BY
    customer_rank,
    customer_id;