E-Commerce Sales & Customer Behavior Analysis (SQL Project)
📌 Project Overview
This project analyzes retail e-commerce data across three relational tables (Customers, Products, and Orders) using PostgreSQL (pgAdmin 4). The primary objective is to uncover actionable business insights regarding revenue trends, top-performing product categories, customer segmentation, and month-over-month sales growth.
________________________________________
🗄️ Database Schema & Architecture
The database is structured using a normalized relational model with Primary and Foreign Key constraints to ensure data integrity:
•	customers (Dimension Table): Stores unique customer profiles (customer_id [PK], customer_name, city, etc.).
•	products (Dimension Table): Contains product catalog details (product_id [PK], product_name, category, price).
•	orders (Fact Table): Records transactional data (order_id [PK], customer_id [FK], product_id [FK], order_date, quantity, payment_method).
________________________________________
🛠️ SQL Skills & Concepts Demonstrated
•	Database Design (DDL): Schema creation, data type optimization, and establishing PRIMARY KEY & FOREIGN KEY relationships.
•	Multi-Table Joins: Combining dimensional and transactional data using INNER JOIN.
•	Data Aggregation & Filtering: Using SUM(), COUNT(), AVG(), GROUP BY, HAVING, and DISTINCT.
•	Conditional Logic: Customer tier segmentation (VIP, Regular, Basic) using CASE WHEN.
•	Advanced SQL (CTEs & Window Functions): Utilizing WITH clauses, DENSE_RANK() for category-level product ranking, and LAG() for month-over-month (MoM) revenue comparison.
________________________________________
📊 Key Business Questions Answered
1.	Customer & Order Metrics: Total customer base, order volume, repeat customer identification (HAVING > 3), and city-wise customer distribution.
2.	Revenue & Product Performance: Total revenue generated, top 5 best-selling products, and category-wise revenue breakdown.
3.	Customer Segmentation: Categorizing buyers into VIP, Regular, and Basic segments based on lifetime spending, and calculating average spending per customer.
4.	Time-Series Analysis: Identifying peak sales months and tracking month-over-month revenue growth.
________________________________________
🚀 How to Run This Project
1.	Open pgAdmin 4 and create a new database named ecommerce_analysis.
2.	Run the 01_schema.sql script to create the customers, products, and orders tables in sequence.
3.	Import the respective .csv datasets into the parent tables (customers, products) first, followed by the child table (orders).
4.	Execute 02_analysis_queries.sql to view all 17 analytical insights.



