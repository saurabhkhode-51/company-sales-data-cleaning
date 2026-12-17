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
