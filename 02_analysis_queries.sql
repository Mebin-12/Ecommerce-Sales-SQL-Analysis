--solve question answer
--1.HOW MANY TOTAL CUSTOMERS IN THE DATASET/

SELECT COUNT(DISTINCT customer_id) AS total_customers
FROM customers;
--ans:1200

--2.HOW MANY ORDERS WERE PLACED?

SELECT COUNT(DISTINCT order_id) AS total_orders
FROM orders;
--ans : 4000

--3.WHICH CITIES HAVE THE MOST CUSTOMERS?

SELECT city,COUNT(customer_id) AS total_customers
FROM customers
GROUP BY city
ORDER BY total_customers DESC;
--ANS: SHEFFIELD,NOTTINGHAM,BIRMINGHAM,BRISTOL,
--LEEDS,LONDON,LIVERPOOL,MANCHESTER

--4.WHAT ARE THE TOP 5 MOST PURCHASED PRODUCTS?

SELECT p.product_name,SUM(o.quantity) AS total_units_sold
FROM orders o
JOIN products p
ON o.product_id = p.product_id
GROUP BY p.product_id,p.product_name
ORDER BY total_units_sold DESC
LIMIT 5;

--ANS:
--"Monitor 55"	201
--"Wireless Mouse 60"	193
--"Bluetooth Speaker 18"	191
--"Water Bottle 71"	178
--"USB Cable 65"	178

--5.WHAT IS THE TOTAL REVENUE GENERATED?

SELECT ROUND(SUM(o.quantity * p.price),2) AS total_revenue
FROM orders o
JOIN products p
ON o.product_id = p.product_id;

--ans:1644817.71

--6.WHICH PRODUCT CATEGORY GENERATE THE MOST REVENUE?

SELECT p.category,ROUND(SUM(o.quantity * p.price),2) AS category_revenue
FROM orders o
JOIN products p
ON o.product_id = p.product_id
GROUP BY p.category
ORDER BY category_revenue DESC;

--ANS:"Home"	473002.14

--7.WHAT IS THE AVERAGE ORDER QUANTITY?

SELECT ROUND(AVG(quantity),2) AS avg_order_quantity
FROM orders;

--ans:2.97

--8.WHICH CITIES GENERATE THE MOST REVENUE?

SELECT c.city,ROUND(SUM(o.quantity * p.price),2) AS total_revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.city
ORDER BY total_revenue DESC;

--ANS:
--"Sheffield"	233607.88
---"Birmingham"	224892.95
--"Nottingham"	213151.66
--"Bristol"	202317.33
--"Liverpool"	197613.63
--"Leeds"	194316.01
--"London"	194041.93
--"Manchester"	184876.32

--9.WHO ARE THE TOP 10 HIGHEST SPENDING CUSTOMERS?

SELECT c.customer_id,ROUND(SUM(o.quantity * p.price),2) AS total_spent
FROM orders o
JOIN products p ON o.product_id = p.product_id
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_id
ORDER BY total_spent DESC
LIMIT 10;

--ANS:"C0299"	5124.21
--"C0094"	5078.51
--"C0588"	4874.30
--"C0826"	4685.22
--"C0334"	4515.14
--"C0291"	4508.31
--"C0765"	4505.37
--"C0157"	4459.55
--"C1167"	4425.53
--"C0674"	4356.89

--10.WHICH MONTH HAS THE HIGHEST SALES?

SELECT TO_CHAR(o.order_date,'yyyy-mm') AS sales_month,
ROUND(SUM(o.quantity * p.price),2) AS monthly_sales
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY sales_month
ORDER BY monthly_sales DESC
LIMIT 1;

--ANS:"2024-01"	127940.85

--11.WHAT IS THE AVERAGE SPENDING PRE CUSTOMER?

WITH customer_spending AS(
	SELECT 
	o.customer_id,SUM(o.quantity * p.price) AS total_spent
	FROM orders o
	JOIN products p ON o.product_id = p.product_id
	GROUP BY o.customer_id)
SELECT 
     ROUND(AVG(total_spent),2) AS avg_spending_per_customer
FROM customer_spending;	 
	
--ANS:1431.52

--12.WHICH PRODUCT CATEGORY SELLS THE MOST UNIT?

SELECT p.category,
SUM(o.quantity) AS total_units_sold
FROM orders o
JOIN products p
ON o.product_id = p.product_id
GROUP BY p.category
ORDER BY total_units_sold DESC;

--ANS:"Sports"	3250
---"Home"	3074
--"Clothing"	2101
--"Electronics"	1851
--"Beauty"	1623

--13.WHAT IS THE MOST COMMON PAYMENT METHOD?

SELECT payment_method,
COUNT(order_id) AS usage_count
FROM orders
GROUP BY payment_method
ORDER BY usage_count DESC;

--ANS:Cash 1362

--14.WHICH CUSTOMERS HAVE PLACED MORE THAN 3 ORDERS?

SELECT 
    c.customer_id,
    COUNT(o.order_id) AS total_orders
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_id
HAVING COUNT(o.order_id) > 3
ORDER BY total_orders DESC;

--15.CATEGORISE CUSTOMERS INTO VIP,REGULAR AND BASIC SEGMENTS
--BASED ON THEOR TOTAL SPENDING.

SELECT 
    c.customer_id,
    ROUND(SUM(o.quantity * p.price), 2) AS total_spent,
    CASE 
        WHEN SUM(o.quantity * p.price) > 5000 THEN 'VIP'
        WHEN SUM(o.quantity * p.price) BETWEEN 2000 AND 5000 THEN 'Regular'
        ELSE 'Basic'
    END AS customer_segment
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id
GROUP BY c.customer_id
ORDER BY total_spent DESC;

--16.WHAT ARE THE TOP 2 BEST SELLING PRODUCTS IN EACH PRODUCT CATEGORY?

WITH product_sales AS (
    SELECT 
        p.category,
        p.product_name,
        SUM(o.quantity) AS total_units_sold,
        DENSE_RANK() OVER (PARTITION BY p.category ORDER BY SUM(o.quantity) DESC) AS rank_num
    FROM orders o
    JOIN products p ON o.product_id = p.product_id
    GROUP BY p.category, p.product_name
)
SELECT 
    category, 
    product_name, 
    total_units_sold
FROM product_sales
WHERE rank_num <= 2;

--17.What is the month-over-month sales difference compared to the
--previous month?)

WITH monthly_revenue AS (
    SELECT 
        TO_CHAR(o.order_date, 'YYYY-MM') AS sales_month,
        SUM(o.quantity * p.price) AS current_sales
    FROM orders o
    JOIN products p ON o.product_id = p.product_id
    GROUP BY sales_month
)
SELECT 
    sales_month,
    ROUND(current_sales, 2) AS current_sales,
    ROUND(LAG(current_sales) OVER (ORDER BY sales_month), 2) AS previous_month_sales,
    ROUND(current_sales - LAG(current_sales) OVER (ORDER BY sales_month), 2) AS sales_difference
FROM monthly_revenue
ORDER BY sales_month;















