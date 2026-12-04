CREATE DATABASE sales_db;

USE sales_db;
SELECT * FROM sales
LIMIT 10;

# Monthly sale:


# sale by gender
select gender,sum(total_sale) as sale
from sales
group by gender;

# Profits:
select sum(total_sale) as revenue,
sum(cost) as total_cost,
sum(total_sale) as profit
from sales; 


# Average quantity sold:
SELECT AVG(quantity) AS average_quantity
FROM sales;

# revenue by gender:
select gender,SUM(total_sale) as total_revenue
from sales
group by gender;

# revenue by category:
select category,SUM(total_sale) as total_revenue
from sales
group by category;

# Which category is giving you highest profits:
select category,sum(total_sale - cost) as total_profit
from sales
group by category
order by total_profit DESC
limit 1;

# Average spending by the gender.
select gender,AVG(total_sale) as average_spending
from sales
group by gender;

-- Monthly analysis of year ,month,monthname by revenue

SELECT year(sale_date) as Year,
month(sale_date) as Month,
# monthname(sale_date) as Month_Name,
sum(total_sale) as revenue
FROM sales
group by Year, Month
order by Year, Month;

-- sales by weekday:
SELECT ;

-- Customer analysis:


-- 1. Total orders:
SELECT COUNT(*) AS total_orders
FROM sales;

-- 2. Top 10 costumers :
SELECT customer_id,sum(total_sale) as total_revenue
FROM sales
GROUP BY customer_id
ORDER BY total_revenue DESC
LIMIT 10;

-- 3. Repeat Customer
SELECT
    COUNT(*) AS repeat_customers
FROM (
    SELECT customer_id
    FROM sales
    GROUP BY customer_id
    HAVING COUNT(*) > 1
) AS repeat_buyers;

-- 4. Number of repeat costumer
SELECT COUNT(*) AS repeat_costumers
FROM(
	SELECT customer_id
    FROM sales
    GROUP BY customer_id
    HAVING COUNT(*) > 1
) AS repeat_buyers;

-- 5. Total orders per costumer
SELECT
    customer_id,
    COUNT(*) AS total_orders
FROM sales
GROUP BY customer_id
ORDER BY total_orders DESC;

-- How many order fail into low, medium, and high-value categorial?
SELECT 
	CASE
       WHEN total_sale < 500 THEN 'Low'
       WHEN total_sale BETWEEN 500 AND 1000 THEN 'Medium'
       ELSE 'High'
	END AS order_category,
    COUNT(*) AS total_orders
FROM sales
GROUP BY order_category;


-- Which customers have spend more than average customer spending
