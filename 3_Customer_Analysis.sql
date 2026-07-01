---------------------------CUSTOMER ANALYSIS----------------------------------------------------
SELECT * FROM customer_orders;

--2.1 Top customer by revenue------------------------------------------------------------------
SELECT customer_id,SUM(order_amount) AS total
FROM customer_orders
GROUP BY customer_id
ORDER BY total DESC
LIMIT 1;

--2.2 Top customer by number of orders---------------------------------------------------------
SELECT customer_id,COUNT(order_id) AS a FROM customer_orders
GROUP BY customer_id
ORDER BY a DESC
LIMIT 1;

--2.3 Repeat purchase behavior of customer---------------------------------------------------
SELECT customer_id,COUNT(order_id)
FROM customer_orders
GROUP BY customer_id
HAVING COUNT(order_id)>1;

--2.4 Average order per customer-------------------------------------------------------------
SELECT customer_id,AVG(order_amount) FROM customer_orders
GROUP BY customer_id;

--2.5 customer segmentation------------------------------------------------------------------
WITH one_table AS (SELECT customer_id,SUM(order_amount) AS total FROM customer_orders
GROUP BY customer_id),
two_table AS(SELECT *,
CASE
WHEN total > 1000 THEN 'High'
WHEN total BETWEEN 500 AND 1000 THEN 'Medium'
ELSE 'Low'
END status
FROM one_table)
SELECT * FROM two_table;

--2.6 Revenue by membership status-----------------------------------------------
SELECT membership_status,SUM(order_amount) AS total_revenue
FROM customer_orders
GROUP BY membership_status
ORDER BY total_revenue DESC;