-- Create database called Chocolate_sales
CREATE DATABASE Chocolate_Sales;

--Create table called customers
CREATE TABLE customers (
	customer_id NVARCHAR(20) PRIMARY KEY,
	age INT NOT NULL,
	gender NVARCHAR (10) NOT NULL,
	loyalty_member BIT,
	join_date Date NOT NULL
);

--Create table called products
CREATE TABLE products (
	product_id NVARCHAR(20) PRIMARY KEY,
	product_name NVARCHAR(100) NOT NULL,
	brand NVARCHAR(50) NOT NULL,
	category NVARCHAR(50) NOT NULL,
	cocoa_percent INT NOT NULL,
	weight_g INT NOT NULL
);

--Create table called stores
CREATE TABLE stores (
	store_id NVARCHAR(20) PRIMARY KEY,
	store_name NVARCHAR(100) NOT NULL,
	city NVARCHAR(100) NOT NULL,
	country NVARCHAR(100) NOT NULL,
	store_type NVARCHAR(50) NOT NULL
);

--Create table called calendar
CREATE TABLE calendar (
	[date] DATE PRIMARY KEY,
	[year] INT NOT NULL,
	[month] INT NOT NULL,
	[day] INT NOT NULL,
	[week] INT NOT NULL,
	day_of_week INT NOT NULL
);

--Create table called sales
CREATE TABLE sales (
	order_id NVARCHAR(20) PRIMARY KEY,
	order_date DATE NOT NULL,
	product_id NVARCHAR(20) NOT NULL,
	store_id NVARCHAR(20) NOT NULL,
	customer_id NVARCHAR(20) NOT NULL,
	quantity INT NOT NULL,
	unit_price DECIMAL(10,2) NOT NULL,
	discount DECIMAL(5,2) NOT NULL,
	revenue DECIMAL(12,2) NOT NULL,
	cost DECIMAL(12,2) NOT NULL,
	profit DECIMAL(12,2) NOT NULL
);

--Querying and cleaning data

SELECT COUNT(*) AS ProductCount
FROM products;

SELECT DISTINCT s.product_id
FROM sales s
LEFT JOIN products p
    ON s.product_id = p.product_id
WHERE p.product_id IS NULL;

DELETE FROM sales
WHERE product_id = 'P0000'

DELETE FROM sales
WHERE product_id = 'P0201'

select*
from sales

--Creating relations between all tables

ALTER TABLE sales
ADD CONSTRAINT FK_Sales_Product
FOREIGN KEY (product_id)
REFERENCES products(product_id);

ALTER TABLE sales
ADD CONSTRAINT FK_Sales_Store
FOREIGN KEY (store_id)
REFERENCES stores(store_id);

ALTER TABLE sales
ADD CONSTRAINT FK_Sales_Customer
FOREIGN KEY (customer_id)
REFERENCES customers(customer_id);

ALTER TABLE sales
ADD CONSTRAINT FK_Sales_Calendar
FOREIGN KEY (order_date)
REFERENCES calendar([date]);

--Salesperson performance analysis

--Total revenue

SELECT
	SUM(revenue) AS Total_Revenue
FROM sales;

--Total profit

SELECT
	SUM(profit) AS Total_Profit
FROM sales;

--Total units sold

SELECT
	SUM(quantity) AS Total_Units_Sold
FROM sales;

--Average order value

SELECT
	AVG(revenue) AS Average_Order_Value
FROM sales;

--Best-selling products

SELECT
	p.product_name,
	SUM(s.quantity) AS Units_Sold,
	SUM(s.revenue) AS Revenue
FROM sales s
JOIN products p
	ON s.product_id = p.product_id
GROUP BY p.product_name
ORDER BY Units_Sold DESC;

--Top 5 most profitable products

SELECT TOP 5
	p.product_name,
	SUM(s.profit) AS Total_Profit
FROM sales s
JOIN products p
	ON s.product_id = p.product_id
GROUP BY p.product_name
ORDER BY Total_Profit DESC;

--Top 3 performing stores

SELECT TOP 3
	st.store_name,
	SUM(s.revenue) AS Revenue,
	SUM(s.profit) AS Profit
FROM sales s
JOIN stores st
	ON s.store_id = st.store_id
GROUP BY st.store_name
ORDER BY Profit DESC;

--Monthly sales performance

SELECT
	c.year,
	c.month,
	SUM(s.revenue) AS Revenue,
	SUM(s.profit) AS Profit
FROM sales s
JOIN calendar c
	ON s.order_date = c.date
GROUP BY
	c.year,
	c.month
ORDER BY
	c.year,
	c.month;

--Revenue by product category

SELECT
	p.category,
	SUM(s.revenue) AS Revenue,
	SUM(s.profit) AS Profit
FROM sales s
JOIN products p
	ON s.product_id = p.product_id
GROUP BY p.category
ORDER BY Revenue DESC;

--Profit margin

SELECT
	ROUND((SUM(profit)*100)/SUM(revenue),2) AS Profit_Margin
FROM sales;