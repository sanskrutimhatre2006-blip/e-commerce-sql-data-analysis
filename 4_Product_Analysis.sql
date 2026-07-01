----------------------------------PRODUCT ANALYSIS---------------------------------------------
SELECT * FROM customer_orders;

--3.1 Best performing category by revenue------------------------------------------------------
SELECT product_category,SUM(order_amount) AS total FROM customer_orders
GROUP BY product_category
ORDER BY total DESC
LIMIT 1;

--3.2 Best performing category by orders-------------------------------------------------------
SELECT product_category,COUNT(order_id) AS total FROM customer_orders
GROUP BY product_category
ORDER BY total DESC
LIMIT 1;

--3.3 Category with highest average order value----------------------------------------------
 SELECT product_category,AVG(order_amount) AS a FROM customer_orders
 GROUP BY product_category
 ORDER BY a DESC
 LIMIT 1;

--3.4 product/category contribution to totalsales--------------------------------------------
WITH one_table AS(
SELECT product_category,
SUM(order_amount) AS total_sales
FROM customer_orders
GROUP BY product_category),
two_table AS(
SELECT SUM(total_sales) AS overall_sales
FROM one_table
)
SELECT
o.product_category,
o.total_sales,
(o.total_sales * 100.0 / t.overall_sales) AS contribution_percentage
FROM one_table o
CROSS JOIN two_table t;  

----------------------------------------------------------------------------------


