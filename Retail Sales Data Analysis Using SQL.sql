CREATE DATABASE retail_sales_db;
USE retail_sales_db;

SELECT * FROM retail_sales;

-- Step 3 — SQL Data Analysis Queries 

-- A. Sales Insights
-- 1. Total Revenue


SELECT SUM(`Total Amount`) AS total_revenue FROM retail_sales;

-- 2. Monthly Revenue Trend

SELECT DATE_FORMAT(`Date`, '%Y-%m') AS month,
       SUM(`Total Amount`) AS monthly_revenue
FROM retail_sales
GROUP BY month
ORDER BY month;

-- 3. Top 5 Product Categories by Sales


SELECT `Product Category`, SUM(`Total Amount`) AS total_sales
FROM retail_sales
GROUP BY `Product Category`
ORDER BY total_sales DESC
LIMIT 5;

-- B. Customer Insights

-- 4. Top 5 Customers by Spending

SELECT `Customer ID`, SUM(`Total Amount`) AS total_spent
FROM retail_sales
GROUP BY `Customer ID`
ORDER BY total_spent DESC
LIMIT 5;

-- 5. Gender-wise Sales Contribution


SELECT `Gender`, SUM(`Total Amount`) AS total_sales
FROM retail_sales
GROUP BY `Gender`
ORDER BY total_sales DESC;


-- C. Product & Revenue Insights

 -- 6. Average Order Value (AOV)

SELECT ROUND(SUM(`Total Amount`) / COUNT(DISTINCT `Transaction ID`), 2) AS avg_order_value
FROM retail_sales;


-- 7. Highest Revenue Day

SELECT `Date`, SUM(`Total Amount`) AS daily_revenue
FROM retail_sales
GROUP BY `Date`
ORDER BY daily_revenue DESC
LIMIT 1;


-- Step 4 — Advanced Insights

-- 8. Best-Selling Product Category per Month


SELECT DATE_FORMAT(`Date`, '%Y-%m') AS month,
       `Product Category`,
       SUM(`Quantity`) AS total_sold
FROM retail_sales
GROUP BY month, `Product Category`
ORDER BY month, total_sold DESC;

-- 9. Customer Retention Analysis

SELECT `Customer ID`, COUNT(`transaction ID`) AS purchase_count
FROM retail_sales
GROUP BY `Customer ID`
HAVING purchase_count > 1
ORDER BY purchase_count DESC;


SELECT SUM(`Total Amount`) AS total_revenue FROM retail_sales;
SELECT DATE_FORMAT(`date`, '%Y-%m') AS month, SUM(`Total Amount`) AS monthly_revenue FROM retail_sales GROUP BY month ORDER BY month;
SELECT `Product Category`, SUM(`Total Amount`) AS total_sales FROM retail_sales GROUP BY `Product Category` ORDER BY total_sales DESC;



