-- Online Retail Sales and Customer Analysis (Google BigQuery)
-- Data: Online Retail II (UCI), sheet "Year 2010-2011", uploaded as table retail_project.retail

-- 1. Clean data: remove cancellation rows and zero or negative values
--    (safe to run again)
CREATE OR REPLACE VIEW retail_project.sales AS
SELECT invoice, stock_code, description, quantity, invoice_date, price,
       NULLIF(customer_id, '') AS customer_id, country,
       quantity * price AS revenue
FROM retail_project.retail
WHERE invoice NOT LIKE 'C%'
  AND quantity > 0 AND price > 0;

-- 2. Data checks
SELECT COUNT(*), MIN(invoice_date), MAX(invoice_date) FROM retail_project.retail;
SELECT COUNT(*), SUM(revenue) FROM retail_project.sales;

-- 3. Monthly gross sales (December 2011 is a partial month)
SELECT FORMAT_TIMESTAMP('%Y-%m', invoice_date) AS month,
       ROUND(SUM(revenue), 2) AS total
FROM retail_project.sales
GROUP BY month
ORDER BY month;

-- 4. Top 10 products
SELECT stock_code, description, ROUND(SUM(revenue), 2) AS total
FROM retail_project.sales
GROUP BY stock_code, description
ORDER BY total DESC
LIMIT 10;

-- 5. Top 10 countries
SELECT country, ROUND(SUM(revenue), 2) AS total
FROM retail_project.sales
GROUP BY country
ORDER BY total DESC
LIMIT 10;

-- 6. Share of gross sales from the top 10 identified customers
WITH top10 AS (
  SELECT customer_id, SUM(revenue) AS total
  FROM retail_project.sales
  WHERE customer_id IS NOT NULL
  GROUP BY customer_id
  ORDER BY total DESC
  LIMIT 10
)
SELECT ROUND(100.0 * SUM(total) / (SELECT SUM(revenue) FROM retail_project.sales), 1) AS share_pct
FROM top10;

-- 7. Customers with no order in the 90 days before the last date in the data
SELECT customer_id, MAX(invoice_date) AS last_order,
       ROUND(SUM(revenue), 2) AS total
FROM retail_project.sales
WHERE customer_id IS NOT NULL
GROUP BY customer_id
HAVING MAX(invoice_date) < TIMESTAMP_SUB((SELECT MAX(invoice_date) FROM retail_project.sales), INTERVAL 90 DAY)
ORDER BY total DESC;

-- 8. Inactive customers: count and past gross sales
SELECT COUNT(*) AS customers, ROUND(SUM(total), 2) AS past_revenue
FROM (
  SELECT customer_id, SUM(revenue) AS total
  FROM retail_project.sales
  WHERE customer_id IS NOT NULL
  GROUP BY customer_id
  HAVING MAX(invoice_date) < TIMESTAMP_SUB((SELECT MAX(invoice_date) FROM retail_project.sales), INTERVAL 90 DAY)
);
