--1. INNER JOIN (Customer + Order)
SELECT
    c.customer_id,
    c.customer_name,
    o.order_id,
    o.total_amount_inr
FROM customer c
INNER JOIN orders o
    ON c.customer_id = o.customer_id;


--2. LEFT JOIN (Customer + Order)

SELECT
    c.customer_name,
    c.city,
    o.order_id,
    o.total_amount_inr
FROM customer c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id;


--3. RIGHT JOIN (Customer + Order)

SELECT
    c.customer_name,
    o.order_id,
    o.order_status
FROM customer c
RIGHT JOIN orders o
    ON c.customer_id = o.customer_id;


--4. FULL OUTER JOIN (Customer + Order)

SELECT
    c.customer_name,
    o.order_id,
    o.total_amount_inr
FROM customer c
FULL OUTER JOIN orders o
    ON c.customer_id = o.customer_id;


--5. CROSS JOIN (Customer + Order)

SELECT
    c.customer_name,
    p.product_name,
    p.price_inr
FROM customer c
CROSS JOIN product p;


--6. SELF JOIN
SELECT
    c1.customer_name AS customer1,
    c2.customer_name AS customer2,
    c1.city
FROM customer c1
JOIN customer c2
    ON c1.city = c2.city
   AND c1.customer_id < c2.customer_id;


  -- How to fix duplicate rows

  # Method 1: DISTINCT

  SELECT DISTINCT
    c.customer_id,
    c.customer_name,
    c.city
FROM customer c
JOIN orders o
    ON c.customer_id = o.customer_id;


  # Method 2: GROUP BY
  SELECT
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS total_orders
FROM customer c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.customer_name;


--SQL SELF JOIN – Find Customers from the Same City

# Query: Find customers who belong to the same city.

SELECT
    c1.customer_id AS customer1_id,
    c1.customer_name AS customer1_name,
    c2.customer_id AS customer2_id,
    c2.customer_name AS customer2_name,
    c1.city
FROM customer c1
INNER JOIN customer c2
    ON c1.city = c2.city
    AND c1.customer_id < c2.customer_id;


   -- SQL – Use Table Aliases for Readable Queries

 #  1. Without table aliases

 SELECT
    customer.customer_name,
    orders.order_id,
    orders.total_amount_inr
FROM customer
INNER JOIN orders
    ON customer.customer_id = orders.customer_id;

    