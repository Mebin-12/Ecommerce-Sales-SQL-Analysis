--1.Create Customers Table (Parent Table)

CREATE TABLE customers(
customer_id VARCHAR(100) PRIMARY KEY,
gender VARCHAR(50),
age INT,
city VARCHAR(100),
signup_date DATE,
loyalty_member VARCHAR(50)
);

--2.Create Products Table (Parent Table)

CREATE TABLE products(
product_id VARCHAR(100) PRIMARY KEY,
product_name VARCHAR(100),
category VARCHAR(100),
price DECIMAL
);

--3.Create Orders Table (Child Table With Foreign Key)

CREATE TABLE orders(
order_id VARCHAR(100) PRIMARY KEY,
customer_id VARCHAR(100),
product_id VARCHAR(100),
order_date DATE,
quantity INT,
payment_method VARCHAR(100),
FOREIGN KEY(customer_id) REFERENCES customers(customer_id),
FOREIGN KEY(product_id) REFERENCES products(product_id)
);


SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM orders;

