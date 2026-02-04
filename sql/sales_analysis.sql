/*
Sales Performance Analysis - SQL

Assumption:
- The dataset has been loaded into a relational database table named `sales_data`.
- Each row represents a single sales transaction.
- Columns include order_date, region, category, sub_category,
  segment, sales, profit, discount, and quantity.

Purpose:
- To validate and replicate key analytical logic used in Python
  using SQL queries.
*/

-- --------------------------------------------------
-- 1. View sample records
-- --------------------------------------------------
SELECT *
FROM sales_data
LIMIT 10;


-- --------------------------------------------------
-- 2. Total sales and profit by region
-- --------------------------------------------------
SELECT
    region,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM sales_data
GROUP BY region
ORDER BY total_sales DESC;


-- --------------------------------------------------
-- 3. Sales and profit by product category
-- --------------------------------------------------
SELECT
    category,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM sales_data
GROUP BY category
ORDER BY total_sales DESC;


-- --------------------------------------------------
-- 4. Identify loss-making categories
-- --------------------------------------------------
SELECT
    category,
    SUM(profit) AS total_profit
FROM sales_data
GROUP BY category
HAVING SUM(profit) < 0
ORDER BY total_profit;


-- --------------------------------------------------
-- 5. Average profit by discount level
-- --------------------------------------------------
SELECT
    discount,
    AVG(profit) AS avg_profit
FROM sales_data
GROUP BY discount
ORDER BY discount;


-- --------------------------------------------------
-- 6. Monthly sales trend
-- --------------------------------------------------
SELECT
    EXTRACT(YEAR FROM order_date) AS order_year,
    EXTRACT(MONTH FROM order_date) AS order_month,
    SUM(sales) AS total_sales
FROM sales_data
GROUP BY order_year, order_month
ORDER BY order_year, order_month;


-- --------------------------------------------------
-- 7. Sales and profit by customer segment
-- --------------------------------------------------
SELECT
    segment,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM sales_data
GROUP BY segment
ORDER BY total_sales DESC;


-- --------------------------------------------------
-- 8. Top 10 profitable sub-categories
-- --------------------------------------------------
SELECT
    sub_category,
    SUM(profit) AS total_profit
FROM sales_data
GROUP BY sub_category
ORDER BY total_profit DESC
LIMIT 10;


-- --------------------------------------------------
-- 9. Bottom 10 loss-making sub-categories
-- --------------------------------------------------
SELECT
    sub_category,
    SUM(profit) AS total_profit
FROM sales_data
GROUP BY sub_category
ORDER BY total_profit
LIMIT 10;