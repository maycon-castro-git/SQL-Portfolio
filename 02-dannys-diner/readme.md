
<p align="center">
  <img src="./img/dannys-diner.jpg" alt="Danny's Diner" width="100%">
</p>

# Case Study #1 — Danny's Diner

![PostgreSQL](https://img.shields.io/badge/PostgreSQL-4169E1?style=for-the-badge&logo=postgresql&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-025E8C?style=for-the-badge&logo=database&logoColor=white)
![Git](https://img.shields.io/badge/Git-F05032?style=for-the-badge&logo=git&logoColor=white)
![VS Code](https://img.shields.io/badge/VS_Code-007ACC?style=for-the-badge&logo=visualstudiocode&logoColor=white)
![Status](https://img.shields.io/badge/Status-Completed-success?style=for-the-badge)

## Project Overview

This project is based on Case Study #1 from the
8 Week SQL Challenge, created by Danny Ma.

The main objective is to apply SQL techniques to
analyze restaurant sales, understand customer behavior,
evaluate product performance, and generate meaningful
business insights.

Beyond the original challenge, this project includes
exploratory data analysis, advanced analytical queries,
financial indicators, customer behavior analysis,
and reusable SQL views.

---

## Business Context

Danny's Diner is a restaurant that wants to better
understand its customers, purchasing patterns,
and participation in a loyalty program.

By analyzing transactional data, the business can
identify opportunities to improve customer retention,
evaluate menu performance, and support data-driven
decision-making.

---

## Business Objectives

- Analyze customer spending patterns.
- Identify customer visit frequency.
- Discover customer product preferences.
- Identify the most purchased menu items.
- Evaluate customer loyalty points.
- Analyze revenue distribution by product.
- Monitor monthly revenue and growth.
- Compare customer behavior before and after membership.
- Analyze customer visit intervals.
- Build reusable analytical views for future BI integration.

---

## Technologies and Tools

| Technology | Purpose |
|------------|---------|
| PostgreSQL | Relational database management |
| SQL | Data querying and analysis |
| pgAdmin | Database administration and query execution |
| Visual Studio Code | SQL development and documentation |
| Git | Version control |
| GitHub | Project hosting and portfolio |

---

## Database Structure

The database consists of three tables.

### Sales

Contains customer purchase transactions.

| Column | Data Type | Description |
|--------|-----------|-------------|
| customer_id | VARCHAR | Customer identifier |
| order_date | DATE | Purchase date |
| product_id | INTEGER | Product identifier |

### Menu

Contains menu items and their prices.

| Column | Data Type | Description |
|--------|-----------|-------------|
| product_id | INTEGER | Product identifier |
| product_name | VARCHAR | Product name |
| price | INTEGER | Product unit price |

### Members

Contains customer loyalty program registration dates.

| Column | Data Type | Description |
|--------|-----------|-------------|
| customer_id | VARCHAR | Customer identifier |
| join_date | DATE | Membership registration date |

---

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

Customers may purchase products without being
registered in the loyalty program.

---

## Repository Structure

```text
02-dannys-diner/
│
├── 01_create_tables.sql
├── 02_insert_data.sql
├── 03_exploratory_analysis.sql
├── 04_business_analysis.sql
├── 05_bonus_analysis.sql
├── 06_advanced_analysis.sql
├── 07_views.sql
└── readme.md
```

| File | Description |
|------|-------------|
| [01_create_tables.sql](01_create_tables.sql) | Database table creation |
| [02_insert_data.sql](02_insert_data.sql) | Dataset insertion |
| [03_exploratory_analysis.sql](03_exploratory_analysis.sql) | Initial data exploration |
| [04_business_analysis.sql](04_business_analysis.sql) | Core business questions |
| [05_bonus_analysis.sql](05_bonus_analysis.sql) | Data consolidation and membership ranking |
| [06_advanced_analysis.sql](06_advanced_analysis.sql) | Financial and customer behavior analysis |
| [07_views.sql](07_views.sql) | Reusable analytical views |

---

## SQL Skills Demonstrated

### Fundamentals

- SELECT
- WHERE
- ORDER BY
- GROUP BY
- DISTINCT
- LIMIT
- Aggregate Functions

### Intermediate SQL

- INNER JOIN
- LEFT JOIN
- CASE WHEN
- Conditional Aggregation
- Date Functions
- Type Casting
- NULLIF

### Advanced SQL

- Common Table Expressions (CTEs)
- Window Functions
- RANK()
- DENSE_RANK()
- LAG()
- PARTITION BY
- Revenue Contribution Analysis
- Month-over-Month Growth
- SQL Views

---

## Exploratory Data Analysis

The exploratory analysis provides an initial
understanding of the dataset.

The following information was analyzed:

- Available menu products.
- Minimum, maximum, and average product prices.
- Unique customers.
- Total number of sales records.
- First and last recorded purchase dates.
- Purchase frequency by customer.

### Dataset Overview

| Metric | Value |
|--------|------:|
| Customers | 3 |
| Menu Products | 3 |
| Loyalty Members | 2 |
| Sales Records | 15 |
| First Recorded Sale | 2021-01-01 |
| Last Recorded Sale | 2021-02-01 |

---

## Business Analysis

The project focuses on five core business questions.

| Business Question | Status |
|-------------------|--------|
| Total customer spending | Completed |
| Customer visit frequency | Completed |
| Most purchased product | Completed |
| Most popular item per customer | Completed |
| Customer loyalty points | Completed |

The selected questions represent a focused adaptation
of the original case study, complemented by additional
advanced business analysis.

---

## Key Performance Indicators

| KPI | Result |
|-----|-------:|
| Total Revenue | $186.00 |
| Total Customers | 3 |
| Total Items Sold | 15 |
| Total Menu Products | 3 |
| Average Item Value | $12.40 |
| Average Revenue per Customer | $62.00 |
| Customer Visit Days | 12 |
| Average Revenue per Customer Visit Day | $15.50 |
| Loyalty Members | 2 |
| Membership Rate | 66.67% |

---

## Business Insights

### 1. Customer Spending

| Customer | Total Items | Visit Days | Total Spent | Avg. Daily Spending |
|----------|------------:|-----------:|------------:|--------------------:|
| A | 6 | 4 | $76 | $19.00 |
| B | 6 | 6 | $74 | $12.33 |
| C | 3 | 2 | $36 | $18.00 |

**Insights:**

- Customer A generated the highest total revenue.
- Customer B visited the restaurant most frequently.
- Customer A recorded the highest average spending
  per visit day.
- Customer C visited less frequently but recorded
  higher average daily spending than Customer B.

These indicators demonstrate that visit frequency
and average daily spending provide different
perspectives on customer value.

---

### 2. Product Performance

| Product | Units Sold | Revenue | Revenue Share |
|---------|-----------:|--------:|--------------:|
| Ramen | 8 | $96.00 | 51.61% |
| Curry | 4 | $60.00 | 32.26% |
| Sushi | 3 | $30.00 | 16.13% |

**Revenue Distribution**

```text
Ramen  ██████████████████████████  51.61%
Curry  ████████████████            32.26%
Sushi  ████████                    16.13%
```

**Insights:**

- Ramen was the most purchased menu item.
- Ramen generated more than half of total revenue.
- Curry had the highest unit price.
- Sushi generated the lowest total revenue.

Product performance analysis can support menu
planning, inventory management, and future
promotional decisions.

---

### 3. Customer Product Preferences

| Customer | Favorite Product | Units Purchased |
|----------|------------------|----------------:|
| A | Ramen | 3 |
| B | Curry | 2 |
| B | Ramen | 2 |
| B | Sushi | 2 |
| C | Ramen | 3 |

**Insights:**

- Ramen was the preferred product for Customers A and C.
- Customer B had an equal preference across all
  three menu items.

The analysis preserves ties using ranking functions,
avoiding arbitrary selection when multiple products
have the same purchase frequency.

---

### 4. Customer Loyalty Points

The loyalty points calculation follows two rules:

- Every $1 spent generates 10 points.
- Sushi purchases generate double points.

| Customer | Total Points |
|----------|-------------:|
| B | 940 |
| A | 860 |
| C | 360 |

**Insights:**

- Customer B accumulated the highest calculated
  loyalty score.
- Customer A generated the highest revenue but
  did not achieve the highest loyalty score.
- Product-specific multipliers can influence
  customer reward rankings.

The calculation includes all customers, regardless
of membership status, according to the selected
business question.

---

### 5. Monthly Revenue

| Month | Items Sold | Unique Customers | Revenue | MoM Growth |
|-------|-----------:|-----------------:|--------:|-----------:|
| January 2021 | 14 | 3 | $174.00 | N/A |
| February 2021 | 1 | 1 | $12.00 | -93.10% |

The Month-over-Month calculation was implemented
using the LAG() window function.

**Important:** February contains only one recorded
sales day. Therefore, the observed revenue difference
should not be interpreted as a confirmed decline
in overall business performance.

---

### 6. Customer Revenue Ranking

| Rank | Customer | Revenue | Revenue Share |
|-----:|----------|--------:|--------------:|
| 1 | A | $76.00 | 40.86% |
| 2 | B | $74.00 | 39.78% |
| 3 | C | $36.00 | 19.35% |

Customers A and B together generated approximately
80.65% of the observed total revenue.

Customer revenue ranking was implemented using
DENSE_RANK() and window-based percentage calculations.

---

## Bonus Analysis

The bonus analysis combines transactional data,
menu information, and loyalty membership records
into a consolidated analytical dataset.

### Join All The Things

Creates a unified view of customer purchases,
including product names, prices, and membership
status at the time of purchase.

### Rank All The Things

Applies ranking functions to customer purchases
after joining the loyalty program.

Purchases made before membership are excluded
from the membership ranking.

---

## Advanced Analysis

To extend the original SQL challenge, additional
business-oriented analyses were developed.

| Analysis | SQL Technique |
|----------|---------------|
| Total Revenue | Aggregate Functions |
| Revenue by Product | JOIN and GROUP BY |
| Revenue Contribution | Window Functions |
| Average Customer Spending | AVG and DISTINCT |
| Monthly Revenue | DATE_TRUNC |
| Monthly Revenue Growth | CTE and LAG |
| Membership Behavior | CASE WHEN and CTE |
| Customer Visit Intervals | LAG and PARTITION BY |
| Average Days Between Visits | AVG, MIN and MAX |
| Customer Revenue Ranking | DENSE_RANK |

These analyses demonstrate how SQL can transform
transactional data into business-oriented indicators.

---

## Analytical Views

Three SQL views were created to provide reusable
datasets for reporting and future Business
Intelligence integration.

| View | Purpose |
|------|---------|
| vw_customer_summary | Customer spending and visit indicators |
| vw_product_performance | Product sales and revenue contribution |
| vw_monthly_revenue | Monthly revenue and growth indicators |

### Analytical Architecture

```mermaid
flowchart TD
    A[Sales Table] --> D[SQL Analytical Layer]
    B[Menu Table] --> D

    D --> E[Customer Summary View]
    D --> F[Product Performance View]
    D --> G[Monthly Revenue View]

    E -.-> H[Future BI Dashboard]
    F -.-> H
    G -.-> H
```

### Customer Summary View

Provides:

- Customer identification.
- Total items purchased.
- Number of visit days.
- Total spending.
- Average item value.
- Average daily spending.

```sql
SELECT *
FROM vw_customer_summary
ORDER BY total_spent DESC;
```

### Product Performance View

Provides:

- Product identification.
- Product name.
- Unit price.
- Total items sold.
- Total revenue.
- Revenue contribution percentage.

```sql
SELECT *
FROM vw_product_performance
ORDER BY total_revenue DESC;
```

### Monthly Revenue View

Provides:

- Monthly reference date.
- Total items sold.
- Unique customers.
- Monthly revenue.
- Previous month revenue.
- Revenue difference.
- Month-over-Month growth percentage.

```sql
SELECT *
FROM vw_monthly_revenue
ORDER BY revenue_month;
```

The views centralize analytical logic and allow
business indicators to be queried without rewriting
the underlying SQL statements.

---

## How to Run

### Prerequisites

- PostgreSQL
- pgAdmin or another PostgreSQL client
- Git (optional)

### 1. Clone the Repository

```bash
git clone https://github.com/maycon-castro-git/SQL-Portfolio.git
```

### 2. Create the Database

```sql
CREATE DATABASE dannys_diner;
```

Connect to the newly created database before
executing the remaining scripts.

### 3. Execute the SQL Files

Run the files in the following order:

```text
01_create_tables.sql
02_insert_data.sql
03_exploratory_analysis.sql
04_business_analysis.sql
05_bonus_analysis.sql
06_advanced_analysis.sql
07_views.sql
```

### 4. Query the Analytical Views

```sql
SELECT * FROM vw_customer_summary;

SELECT * FROM vw_product_performance;

SELECT * FROM vw_monthly_revenue;
```

---

## Data Limitations

- The dataset contains only three customers.
- The observation period is limited.
- Purchases contain dates but no transaction IDs
  or purchase timestamps.
- Visit frequency represents distinct purchase dates,
  rather than individually identified visits.
- Product prices are assumed to remain constant
  throughout the observation period.
- The results are descriptive and should not be
  generalized to a larger customer population.

---

## Future Improvements

- Connect PostgreSQL to Power BI.
- Develop an interactive Business Intelligence dashboard.
- Expand the dataset for more representative analysis.
- Implement customer segmentation using RFM.
- Analyze customer retention over longer periods.
- Introduce database indexing and performance analysis.
- Develop automated data validation routines.

---

## Project Status

**Completed — SQL Analysis**

- [x] Database modeling
- [x] Dataset insertion
- [x] Exploratory data analysis
- [x] Core business analysis
- [x] Bonus analysis
- [x] Advanced SQL analysis
- [x] Analytical views
- [x] Project documentation
- [ ] Power BI dashboard — Future enhancement

---

## Data Source

This project is inspired by Case Study #1 from
the 8 Week SQL Challenge, created by Danny Ma.

- [Original Case Study](https://8weeksqlchallenge.com/case-study-1/)
- [8 Week SQL Challenge](https://8weeksqlchallenge.com/)
- [Additional Reference](https://github.com/FL-Marine/8-Week-SQL-Challenge/tree/main/Case%20Study%20%23%201%20-%20Danny%27s%20Diner)

The project includes independent SQL implementations
and additional analytical queries developed for
portfolio and educational purposes.

---

## Author

**Maycon Castro**

SQL | PostgreSQL | Data Analytics |
Business Intelligence

[GitHub Profile](https://github.com/maycon-castro-git)
