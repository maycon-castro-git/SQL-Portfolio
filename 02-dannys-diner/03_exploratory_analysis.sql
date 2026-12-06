SELECT
    product_id,
    product_name,
    price
FROM menu
ORDER BY price DESC;


SELECT
    COUNT(*) AS total_products,
    MIN(price) AS min_price,
    MAX(price) AS max_price,
    ROUND(AVG(price), 2) AS avg_price
FROM menu;


SELECT DISTINCT customer_id
FROM sales
ORDER BY customer_id;


SELECT
    COUNT(DISTINCT customer_id) AS total_customers
FROM sales;


SELECT
    MIN(order_date) AS first_sale,
    MAX(order_date) AS last_sale,
    COUNT(*) AS total_sales
FROM sales;


SELECT
    customer_id,
    COUNT(*) AS total_purchases
FROM sales
GROUP BY customer_id
ORDER BY total_purchases DESC;


