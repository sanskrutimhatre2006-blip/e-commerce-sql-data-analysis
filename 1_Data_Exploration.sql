---------------------------------DATA EXPLORATION----------------------------------------------

--0.1 Total Number of rows in Dataset----------------------------------------------------------
SELECT COUNT(*) AS total_orders FROM customer_orders;

--0.2 Date range of orders(first and last order date)------------------------------------------
SELECT MIN(order_date) AS first_date,
MAX(order_date) AS last_date FROM customer_orders;

--0.3 Number of unique customers---------------------------------------------------------------
SELECT COUNT(DISTINCT customer_id) FROM customer_orders;

--0.4 Number of unique products/categories-----------------------------------------------------
SELECT COUNT( DISTINCT product_category)FROM customer_orders;

--0.5 check duplicate order IDs--------------------------------------------------------------
SELECT order_id,COUNT(*)
FROM customer_orders
GROUP BY order_id
HAVING COUNT(*)>1;

--0.6 Check missing/null values in key columns------------------------------------------------
SELECT order_id,customer_id,order_id,product_id,unit_price,order_amount
FROM customer_orders
WHERE order_id IS NULL;

--0.7 Detect unusual values in order_amount--------------------------------------------------
SELECT order_amount FROM customer_orders
WHERE order_amount<=0;

--0.8 Total revenue of dataset---------------------------------------------------------------
SELECT SUM(order_amount) AS total_revenue FROM customer_orders;

--0.9 Average order value-------------------------------------------------------------------
SELECT AVG(order_amount) AS avg_order_value FROM customer_orders;

--0.10 Minimum and Maximum Order value---------------------------------------------------------
SELECT MIN(order_amount) AS Minimum_value,MAX(order_amount) AS Maximum_value
FROM customer_orders;

--0.11 Repeat vs one-time buyers--------------------------------------------------------------
SELECT buyer_type,COUNT(*) AS total_customers
FROM (SELECT customer_id,
           CASE
               WHEN COUNT(*) = 1 THEN 'One-time Buyer'
               ELSE 'Repeat Buyer'
           END AS buyer_type
    FROM customer_orders
    GROUP BY customer_id
) AS buyers
GROUP BY buyer_type;



