
# Case Study #1 - Danny's Diner

![PostgreSQL](https://img.shields.io/badge/PostgreSQL-4169E1?style=for-the-badge&logo=postgresql&logoColor=white)

## Project Status

In Progress

## Business Context

Danny's Diner is a restaurant that wants to better
understand its customers, their purchasing behavior,
and their participation in a loyalty program.

This project uses SQL to analyze restaurant sales
and generate actionable business insights.

## Business Objectives

- Analyze customer spending.
- Identify customer visit frequency.
- Discover customer product preferences.
- Identify the most purchased menu items.
- Evaluate customer loyalty behavior.

## Database Structure

The database consists of three tables:

### sales

| Column | Description |
|--------|-------------|
| customer_id | Customer identifier |
| order_date | Purchase date |
| product_id | Product identifier |

### menu

| Column | Description |
|--------|-------------|
| product_id | Product identifier |
| product_name | Product name |
| price | Product price |

### members

| Column | Description |
|--------|-------------|
| customer_id | Customer identifier |
| join_date | Loyalty program registration date |

## Entity Relationship Diagram

```mermaid
erDiagram
    MENU ||--o{ SALES : "product_id"
    MEMBERS o|--o{ SALES : "customer_id"

    SALES {
        varchar customer_id
        date order_date
        int product_id
    }

    MENU {
        int product_id
        varchar product_name
        int price
    }

    MEMBERS {
        varchar customer_id
        date join_date
    }
```

## Project Files

| File | Description |
|------|-------------|
| 01_create_tables.sql | Database table creation |
| 02_insert_data.sql | Sample data insertion |
| 03_exploratory_analysis.sql | Initial data exploration |
| 04_business_analysis.sql | Business questions and solutions |

## SQL Concepts

- SELECT
- INNER JOIN
- LEFT JOIN
- GROUP BY
- ORDER BY
- Aggregate Functions
- DISTINCT

## Business Questions

- [x] Question 01 - Total customer spending
- [ ] Question 02 - Customer visit frequency
- [ ] Question 03 - First item purchased by each customer
- [ ] Question 04 - Most purchased menu item
- [ ] Question 05 - Most popular item per customer
- [ ] Question 06 - First purchase after membership
- [ ] Question 07 - Purchase before membership
- [ ] Question 08 - Spending before membership
- [ ] Question 09 - Customer loyalty points
- [ ] Question 10 - First-week loyalty bonus points

## Business Insights

### Question 01 - Total customer spending

| Customer | Total Spent |
|----------|------------:|
| A | $76 |
| B | $74 |
| C | $36 |

Based on the original challenge dataset, Customer A
has the highest total spending, followed by Customers
B and C.

Additional insights will be documented as the project
progresses.

## Data Source

This project is based on Case Study #1 from the
8 Week SQL Challenge, created by Danny Ma.

[Original Case Study](https://8weeksqlchallenge.com/case-study-1/)

## Author

Maycon Castro


