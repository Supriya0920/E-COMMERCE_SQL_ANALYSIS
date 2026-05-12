/*
Project Title: E-Commerce Company Case Study

Overview:
This project analyzes an e-commerce database to extract business insights.
The goal is to support decision-making in marketing, sales, and inventory.
Business Objectives:
1. Customer Insights
2. Product Analysis
3. Sales Optimization
4. Inventory Management
*/
/*
Datasets Used:
1. Customers:
   - customer_id
   - name
   - location
2. Products:
   - product_id
   - name
   - category
   - price
3. Orders:
   - order_id
   - order_date
   - customer_id
   - total_amount

4. OrderDetails:
   - order_id
   - product_id
   - quantity
   - price_per_unit
*/

-- Total number of customers
use e_commerce;
SELECT COUNT(*) AS total_customers FROM customers;

-- Customers distribution by location
SELECT location, COUNT(*) AS total_customers FROM customers GROUP BY location ORDER BY total_customers DESC;

-- Top 5 customers based on total spending
SELECT c.customer_id, c.name, SUM(o.total_amount) AS total_spent FROM customers c JOIN orders o ON c.customer_id = o.customer_id GROUP BY c.customer_id, c.name 
ORDER BY total_spent DESC LIMIT 5;

-- Count of products
SELECT COUNT(*) AS total_products FROM products;

-- Number of products per category
SELECT category, COUNT(*) AS total_products FROM products GROUP BY category;

-- Top 5 best-selling products
SELECT p.name, SUM(od.quantity) AS total_quantity_sold FROM orderdetails od JOIN products p ON od.product_id = p.product_id GROUP BY p.name
ORDER BY total_quantity_sold DESC LIMIT 5;

-- Total revenue generated
SELECT SUM(total_amount) AS total_revenue FROM orders;

-- Monthly sales analysis
SELECT MONTH(order_date) AS month,SUM(total_amount) AS monthly_sales FROM orders GROUP BY MONTH(order_date) ORDER BY month;

-- Average value per order
SELECT AVG(total_amount) AS avg_order_value FROM orders;

-- Total demand for each product
SELECT p.name, SUM(od.quantity) AS total_demand FROM orderdetails od JOIN products p ON od.product_id = p.product_id GROUP BY p.name
ORDER BY total_demand DESC;

-- Products with low sales
SELECT p.name, SUM(od.quantity) AS total_sold FROM orderdetails od JOIN products p ON od.product_id = p.product_id GROUP BY p.name
HAVING total_sold < 10;

-- Segment customers based on spending
SELECT c.customer_id, c.name,SUM(o.total_amount) AS total_spent,
       CASE
           WHEN SUM(o.total_amount) >= 500 THEN 'High'
           WHEN SUM(o.total_amount) BETWEEN 200 AND 499 THEN 'Medium'
           ELSE 'Low'
       END AS segment FROM customers c JOIN orders o ON c.customer_id = o.customer_id GROUP BY c.customer_id, c.name;
       
-- Customers with more than 1 order
SELECT customer_id, COUNT(order_id) AS total_orders FROM orders GROUP BY customer_id HAVING total_orders > 1;

/*
Conclusion:
1. Identified top customers contributing most revenue.
2. Found best-selling products and high-demand categories.
3. Analyzed monthly sales trends for business planning.
4. Segmented customers for targeted marketing.
5. Highlighted low-performing products for inventory control.
*/