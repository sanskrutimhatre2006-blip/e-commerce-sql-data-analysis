------------------PAYMENT & SHIPPING ANALYSIS---------------------------------------
--4.1 Most used payment method------------------------------------------------------
SELECT payment_method,COUNT(payment_method) AS total FROM customer_orders
GROUP BY payment_method
ORDER BY total DESC
LIMIT 1;

--4.2 Revenue by payment method-----------------------------------------------------
SELECT payment_method,SUM(order_amount) AS total 
FROM customer_orders
GROUP BY payment_method
ORDER BY total DESC;

--4.3 Most used shipping method--------------------------------------------------
SELECT shipping_method,COUNT(shipping_method) AS shipping
FROM customer_orders
GROUP BY shipping_method
ORDER BY shipping DESC
LIMIT 1;

--4.4 Impact of shipping method on order value------------------------------------
SELECT shipping_method,AVG(order_amount) AS avg_order_value
FROM customer_orders
GROUP BY shipping_method
ORDER BY avg_order_value DESC;

--4.5 Revenue by device type-----------------------------------------------------
SELECT device_type,SUM(order_amount) AS total_revenue
FROM customer_orders
GROUP BY device_type
ORDER BY total_revenue DESC;