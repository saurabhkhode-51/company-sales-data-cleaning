-- Project 2: The 7 business questions in SQL (SQLite)
-- Dataset: company_sales.db, table sales (397 cleaned orders, Jan-Jun 2026)
-- Revenue formula used everywhere: quantity * unit_price * (1 - discount_pct/100)

-- Q1. Highest revenue product?  Answer: Laptop Pro 14, 21180537.66
SELECT product, ROUND(SUM(quantity * unit_price * (1 - discount_pct/100)), 2) AS revenue
FROM sales GROUP BY product ORDER BY revenue DESC LIMIT 1;

-- Q2. Best region?  Answer: North, 14598797.89
SELECT region, ROUND(SUM(quantity * unit_price * (1 - discount_pct/100)), 2) AS revenue
FROM sales GROUP BY region ORDER BY revenue DESC LIMIT 1;

-- Q3. Best salesperson?  Answer: Rahul Verma, 14598797.89
SELECT salesperson, ROUND(SUM(quantity * unit_price * (1 - discount_pct/100)), 2) AS revenue
FROM sales GROUP BY salesperson ORDER BY revenue DESC LIMIT 1;

-- Q4. Best month?  Answer: June (06), 12133378.57
SELECT strftime('%m', order_date) AS month,
       ROUND(SUM(quantity * unit_price * (1 - discount_pct/100)), 2) AS revenue
FROM sales GROUP BY month ORDER BY revenue DESC LIMIT 1;

-- Q5. Highest profit product?  Answer: Laptop Pro 14, 3462411.66
SELECT product,
       ROUND(SUM(quantity * unit_price * (1 - discount_pct/100) - quantity * unit_cost), 2) AS profit
FROM sales GROUP BY product ORDER BY profit DESC LIMIT 1;

-- Q6. Total discount given?  Answer: 4181208.8
SELECT ROUND(SUM(quantity * unit_price * discount_pct/100), 2) AS total_discount FROM sales;

-- Q7. Best channel?  Answer: Distributor, 17967718.49
SELECT channel, ROUND(SUM(quantity * unit_price * (1 - discount_pct/100)), 2) AS revenue
FROM sales GROUP BY channel ORDER BY revenue DESC LIMIT 1;

-- Extra 10 business queries

-- E1. Top 3 customers by revenue (Metro Computers 6554306.05 on top)
SELECT customer, ROUND(SUM(quantity * unit_price * (1 - discount_pct/100)), 2) AS revenue
FROM sales GROUP BY customer ORDER BY revenue DESC LIMIT 3;

-- E2. Orders per category (Audio 108 on top)
SELECT category, COUNT(*) AS orders FROM sales GROUP BY category ORDER BY orders DESC;

-- E3. Loss-making orders (2)
SELECT COUNT(*) AS loss_orders FROM sales
WHERE quantity * unit_price * (1 - discount_pct/100) - quantity * unit_cost < 0;

-- E4. Top city by revenue (Patna 9705164.28)
SELECT city, ROUND(SUM(quantity * unit_price * (1 - discount_pct/100)), 2) AS revenue
FROM sales GROUP BY city ORDER BY revenue DESC LIMIT 1;

-- E5. Average discount % (7.82)
SELECT ROUND(AVG(discount_pct), 2) AS avg_discount FROM sales;

-- E6. Most sold product by quantity (Wireless Earbuds 416)
SELECT product, SUM(quantity) AS total_qty FROM sales
GROUP BY product ORDER BY total_qty DESC LIMIT 1;

-- E7. Average order value per region (North 145987.98 on top)
SELECT region, ROUND(AVG(quantity * unit_price * (1 - discount_pct/100)), 2) AS avg_order
FROM sales GROUP BY region ORDER BY avg_order DESC;

-- E8. Total distinct customers (12)
SELECT COUNT(DISTINCT customer) AS total_customers FROM sales;

-- E9. Orders per channel (Online 137 on top)
SELECT channel, COUNT(*) AS orders FROM sales GROUP BY channel ORDER BY orders DESC;

-- E10. Highest profit salesperson (Vikram Singh 2480612.01)
SELECT salesperson,
       ROUND(SUM(quantity * unit_price * (1 - discount_pct/100) - quantity * unit_cost), 2) AS profit
FROM sales GROUP BY salesperson ORDER BY profit DESC LIMIT 1;
