/* ================= STEP 2: CREATE TABLES ================= */

/* Creating the Table customers */
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(50),
    region VARCHAR(30)
);

/* Imported the values from csv file using import */
SELECT * FROM customers;

/* Creating the Table products */
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    unit_price NUMERIC(10,2),
    cost_price NUMERIC(10,2)
);

/* Imported the values from csv file using import */
SELECT * FROM products;

/* Creating the Table orders */
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    order_date DATE,
    customer_id INT REFERENCES customers(customer_id),
    product_id INT REFERENCES products(product_id),
    quantity INT,
    discount NUMERIC(5,2)
);

/* Imported the values from csv file using import */
SELECT * FROM orders;


/* ================= STEP 4: DATA EXPLORATION (RETRIEVE) ================= */

/* 1. Display all orders */
SELECT * FROM orders;

/* 2. Find total number of orders */
SELECT COUNT(*) AS total_orders
FROM orders;

/* 3. Find total customers */
SELECT COUNT(*) AS total_customers
FROM customers;

/* 4. Find distinct product categories */
SELECT DISTINCT category
FROM products;

/* 5. Find products costing more than ₹10,000 */
SELECT *
FROM products
WHERE unit_price > 10000;


/* ================= STEP 5: DATA CLEANING ================= */

/* 1. Identify duplicate orders */
SELECT order_id, COUNT(*)
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1;

/* 2. Identify missing values */
SELECT *
FROM customers
WHERE customer_name IS NULL
   OR city IS NULL
   OR region IS NULL;

/* 3. Check invalid quantities */
SELECT *
FROM orders
WHERE quantity <= 0;

/* 4. Check negative prices */
SELECT *
FROM products
WHERE unit_price < 0
   OR cost_price < 0;


/* ================= STEP 6: CALCULATE REVENUE AND PROFIT ================= */

/* Create an analytical view */
DROP VIEW IF EXISTS sales_analysis;

CREATE VIEW sales_analysis AS
SELECT
    o.order_id,
    o.order_date,
    c.customer_id,
    c.customer_name,
    c.city,
    c.region,
    p.product_name,
    p.category,
    o.quantity,
    p.unit_price,
    p.cost_price,
    o.discount,
    o.quantity * p.unit_price * (1 - o.discount / 100) AS revenue,
    o.quantity * p.cost_price AS total_cost,
    (o.quantity * p.unit_price * (1 - o.discount / 100)) - (o.quantity * p.cost_price) AS profit
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
JOIN products p
    ON o.product_id = p.product_id;


/* ================= STEP 7: BUSINESS ANALYSIS SQL QUERIES ================= */

/* Query 1: Total revenue */
SELECT ROUND(SUM(revenue), 2) AS total_revenue
FROM sales_analysis;

/* Query 2: Total profit */
SELECT ROUND(SUM(profit), 2) AS total_profit
FROM sales_analysis;

/* Query 3: Category-wise sales */
SELECT category,
       SUM(revenue) AS total_sales
FROM sales_analysis
GROUP BY category
ORDER BY total_sales DESC;

/* Query 4: Region-wise revenue */
SELECT region,
       ROUND(SUM(revenue), 2) AS revenue
FROM sales_analysis
GROUP BY region
ORDER BY revenue DESC;

/* Query 5: Top 10 customers */
SELECT customer_id,
       customer_name,
       SUM(revenue) AS total_revenue
FROM sales_analysis
GROUP BY customer_id, customer_name
ORDER BY total_revenue DESC
LIMIT 10;

/* Query 6: Monthly sales */
SELECT
    TO_CHAR(order_date, 'YYYY-MM') AS month,
    SUM(revenue) AS monthly_sales
FROM sales_analysis
GROUP BY TO_CHAR(order_date, 'YYYY-MM')
ORDER BY month;

/* Query 7: Product performance */
SELECT
    product_name,
    SUM(quantity) AS units_sold,
    SUM(revenue) AS revenue,
    SUM(profit) AS profit
FROM sales_analysis
GROUP BY product_name
ORDER BY revenue DESC;

/* Query 8: Profit margin */
SELECT
    ROUND(
        SUM(profit) / NULLIF(SUM(revenue), 0) * 100,
        2
    ) AS profit_margin
FROM sales_analysis;

/* Query 9: Orders above average order value */
SELECT *
FROM sales_analysis
WHERE revenue > (
    SELECT AVG(revenue)
    FROM sales_analysis
);

/* Query 10: Rank products by revenue */
SELECT
    product_name,
    SUM(revenue) AS revenue,
    RANK() OVER (
        ORDER BY SUM(revenue) DESC
    ) AS product_rank
FROM sales_analysis
GROUP BY product_name;
