-------------------------------REVENUE ANALYSIS-------------------------------------------------
SELECT * FROM customer_orders;

--1.1 Monthly revenue trend in chronological order---------------------------------------------
SELECT EXTRACT(MONTH FROM order_date) AS monthy,SUM(order_amount)
FROM customer_orders
GROUP BY monthy
ORDER BY monthy ASC;

--1.2 Top 3 revenue months--------------------------------------------------------------------
SELECT EXTRACT(MONTH FROM order_date) AS monthy,
SUM(order_amount) AS revenue FROM customer_orders
GROUP BY monthy
ORDER BY revenue DESC
LIMIT 3;

--1.3 Bottom 3 revenue month-----------------------------------------------------------------
SELECT EXTRACT(MONTH FROM order_date) AS monthy,
SUM(order_amount) AS revenue FROM customer_orders
GROUP BY monthy
ORDER BY revenue ASC
LIMIT 3;

--1.4 Revenue contribution percentage by category---------------------------------------------
WITH one_temp AS(
SELECT 
product_category,
SUM(order_amount) AS category_revenue 
FROM customer_orders
GROUP BY product_category
),
two_temp AS(
SELECT 
	SUM(category_revenue) AS total_revenue
FROM one_temp
),
third_temp AS(
SELECT o.product_category,
       o.category_revenue,
 	   t.total_revenue,
	   (o.category_revenue*100 / t.total_revenue) AS contribution_percent
	   FROM one_temp o
	   CROSS JOIN two_temp t
	   )
SELECT * FROM third_temp;

--1.5 Revenue contribution percentage by payment method---------------------------------------
WITH first_table AS(
SELECT payment_method,
SUM(order_amount) AS payment_method_revenue
FROM customer_orders
GROUP BY payment_method
),
second_table AS(
SELECT SUM(order_amount) AS total_revenue FROM customer_orders
),
third_table AS(
SELECT f.payment_method,
       f.payment_method_revenue,
	   s.total_revenue,
	   (f.payment_method_revenue*100 / s.total_revenue) AS contribution_percent
	   FROM first_table f
	   CROSS JOIN second_table s)
SELECT * FROM third_table;

--1.6 Average revenue per customer-----------------------------------------------------------
SELECT customer_id,AVG(order_amount) FROM customer_orders
GROUP BY customer_id;


