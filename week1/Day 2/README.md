 # Week 1 - Day 2: SQL JOIN Operations

## Project Overview

This project covers SQL JOIN operations using SQLite. It focuses on combining data from multiple related tables, retrieving matching records, identifying duplicate rows caused by JOINs, and writing readable SQL queries using table aliases.

**Learning Platform:** Cynaris Learning  
**Week:** 1  
**Day:** 2  
**Topic:** SQL JOIN Operations  
**Database:** SQLite  
**Tables:** `customer`, `orders`, `product`

## 1. Learning Objectives

- Understand SQL JOIN operations.
- Combine data from multiple tables.
- Apply INNER JOIN, LEFT JOIN, RIGHT JOIN, and FULL OUTER JOIN.
- Understand CROSS JOIN and SELF JOIN.
- Practice joining three tables.
- Identify and fix duplicate rows caused by JOINs.
- Use table aliases for readable queries.
- Understand primary keys and foreign keys.
- Retrieve unmatched records using Anti JOIN techniques.

## 2. Database Structure

### Table 1: customer

**Table Name:** `customer`

| Column Name | Data Type | Description |
|---|---|---|
| customer_id | VARCHAR | Unique customer ID |
| order_id | VARCHAR | Related order ID |
| customer_name | VARCHAR(100) | Customer name |
| email | VARCHAR(100) | Customer email |
| city | VARCHAR(50) | Customer city |
| signup_date | DATE | Customer registration date |

**Total Records:** 30 customers.

### Table 2: orders

**Table Name:** `orders`

| Column Name | Data Type | Description |
|---|---|---|
| order_id | VARCHAR | Unique order ID |
| customer_id | VARCHAR | Customer ID |
| product_id | VARCHAR | Product ID |
| order_date | DATE | Order date |
| category | VARCHAR(50) | Product category |
| unit_price_inr | DECIMAL | Unit price |
| quantity | INT | Ordered quantity |
| total_amount_inr | DECIMAL | Total order amount |
| order_status | VARCHAR(30) | Order status |

**Total Records:** 30 orders.

### Table 3: product

**Table Name:** `product`

| Column Name | Data Type | Description |
|---|---|---|
| product_id | VARCHAR | Unique product ID |
| order_id | VARCHAR | Related order ID |
| product_name | VARCHAR(100) | Product name |
| category | VARCHAR(50) | Product category |
| price_inr | DECIMAL | Product price |
| stock_quantity | INT | Available stock |
| supplier | VARCHAR(100) | Supplier name |
| rating | DECIMAL | Product rating |

**Total Records:** 30 products.

## 3. Table Relationships

- `customer.customer_id = orders.customer_id`
- `customer.order_id = orders.order_id`
- `orders.product_id = product.product_id`
- `orders.order_id = product.order_id`

These relationships are used to combine information from all three tables.

## 4. SQL Queries and Explanations

### Task 1: INNER JOIN

**Query 1: Join Customer and Orders**

```sql
SELECT
    c.customer_id,
    c.customer_name,
    o.order_id,
    o.total_amount_inr
FROM customer AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id;
```

Explanation: Returns only customers who have matching orders.

**Query 2: Join Orders and Product**

```sql
SELECT
    o.order_id,
    o.product_id,
    p.product_name,
    o.total_amount_inr
FROM orders AS o
INNER JOIN product AS p
    ON o.product_id = p.product_id;
```

Explanation: Retrieves order details along with product names.

**Query 3: Join All Three Tables**

```sql
SELECT
    c.customer_name,
    o.order_id,
    p.product_name,
    o.quantity,
    o.total_amount_inr
FROM customer AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id
INNER JOIN product AS p
    ON o.product_id = p.product_id;
```

Explanation: Combines customer, order, and product information into one result.

### Task 2: LEFT JOIN

**Query 4: Customer and Order Details**

```sql
SELECT
    c.customer_name,
    c.city,
    o.order_id,
    o.order_status
FROM customer AS c
LEFT JOIN orders AS o
    ON c.customer_id = o.customer_id;
```

Explanation: Returns all customers, including those without matching orders.

### Task 3: RIGHT JOIN

**Query 5: All Orders and Matching Customers**

```sql
SELECT
    c.customer_name,
    o.order_id,
    o.order_status
FROM customer AS c
RIGHT JOIN orders AS o
    ON c.customer_id = o.customer_id;
```

Explanation: Returns all orders and their matching customer details.

Note: SQLite 3.39.0 and later supports RIGHT JOIN.

### Task 4: FULL OUTER JOIN

**Query 6: All Customer and Order Records**

```sql
SELECT
    c.customer_name,
    o.order_id,
    o.total_amount_inr
FROM customer AS c
FULL OUTER JOIN orders AS o
    ON c.customer_id = o.customer_id;
```

Explanation: Returns matching and unmatched records from both tables.

Note: SQLite 3.39.0 and later supports FULL OUTER JOIN.

### Task 5: CROSS JOIN

**Query 7: All Possible Customer and Product Combinations**

```sql
SELECT
    c.customer_name,
    p.product_name,
    p.price_inr
FROM customer AS c
CROSS JOIN product AS p;
```

Explanation: Generates every possible combination of customers and products.

### Task 6: SELF JOIN

**Query 8: Find Customers from the Same City**

```sql
SELECT
    c1.customer_name AS customer1,
    c2.customer_name AS customer2,
    c1.city
FROM customer AS c1
INNER JOIN customer AS c2
    ON c1.city = c2.city
    AND c1.customer_id < c2.customer_id;
```

Explanation: Joins the customer table with itself to find customers belonging to the same city.

### Task 7: ANTI JOIN

**Query 9: Find Customers Without Orders**

```sql
SELECT
    c.customer_id,
    c.customer_name
FROM customer AS c
LEFT JOIN orders AS o
    ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;
```

Explanation: Finds customers who do not have matching orders.

**Query 10: Find Orders Without Matching Customers**

```sql
SELECT
    o.order_id,
    o.customer_id
FROM orders AS o
LEFT JOIN customer AS c
    ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;
```

Explanation: Finds orders without matching customer records.

### Task 8: Duplicate Rows Caused by JOINs

**Query 11: Find Duplicate Customer IDs**

```sql
SELECT
    customer_id,
    COUNT(*) AS duplicate_count
FROM customer
GROUP BY customer_id
HAVING COUNT(*) > 1;
```

Explanation: Identifies customer IDs appearing more than once.

**Query 12: Find Duplicate Order IDs**

```sql
SELECT
    order_id,
    COUNT(*) AS duplicate_count
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1;
```

Explanation: Identifies duplicate order IDs.

**Query 13: Remove Duplicate Result Combinations Using DISTINCT**

```sql
SELECT DISTINCT
    c.customer_id,
    c.customer_name,
    c.city
FROM customer AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id;
```

Explanation: Returns unique customer information from the JOIN result.

Note: DISTINCT removes identical selected result combinations. It does not fix an incorrect JOIN condition.

### Task 9: GROUP BY with JOIN

**Query 14: Calculate Total Sales by Customer**

```sql
SELECT
    c.customer_name,
    SUM(o.total_amount_inr) AS total_sales
FROM customer AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;
```

Explanation: Calculates total sales for each customer.

### Task 10: ROW_NUMBER() with JOIN Preparation

**Query 15: Find Latest Order for Each Customer**

```sql
WITH ranked_orders AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY customer_id
            ORDER BY order_date DESC
        ) AS rn
    FROM orders
)
SELECT *
FROM ranked_orders
WHERE rn = 1;
```

Explanation: Uses ROW_NUMBER() to identify the latest order for each customer.

### Task 11: Table Aliases

**Query 16: Use Table Aliases for Readable Queries**

```sql
SELECT
    c.customer_name,
    o.order_id,
    p.product_name,
    o.total_amount_inr
FROM customer AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id
INNER JOIN product AS p
    ON o.product_id = p.product_id;
```

Explanation:
- c represents customer.
- o represents orders.
- p represents product.

Table aliases make SQL queries shorter, cleaner, and easier to understand.

## 5. Git and GitHub Workflow

### Step 1: Check Git Status

```bash
git status
```

### Step 2: Create Feature Branch

```bash
git checkout -b feature/week-1-day-2
```

### Step 3: Add Project Files

```bash
git add .
```

### Step 4: Commit Changes

```bash
git commit -m "feat: sql-joins week-1-day-2 complete"
```

### Step 5: Push to GitHub

```bash
git push origin feature/week-1-day-2
```

### Step 6: Create Pull Request

1. Open your GitHub repository.
2. Select Pull Requests.
3. Click New Pull Request.
4. Select the base branch: main.
5. Select the compare branch: feature/week-1-day-2.
6. Click Create Pull Request.
7. Add the PR title and description.

## 6. Pull Request Details

**PR Title:**

Week 1 Day 2 - SQL JOIN Operations: Customer, Orders & Product

**PR Description:**

### Overview

Completed Week 1 Day 2 SQL JOIN practical tasks using SQLite with three related datasets: Customer, Orders, and Product.

### Tasks Completed

- Practiced INNER JOIN, LEFT JOIN, RIGHT JOIN, and FULL OUTER JOIN.
- Applied CROSS JOIN and SELF JOIN.
- Joined three related tables.
- Practiced Anti JOIN techniques.
- Identified duplicate rows caused by JOINs.
- Applied DISTINCT, GROUP BY, and ROW_NUMBER().
- Used table aliases for readable SQL queries.
- Practiced Git and GitHub workflow.

### Deliverables

- customers.csv
- orders.csv
- products.csv
- joins_queries.sql
- README.md

### Learning Outcome

Learned how to combine data from multiple tables using SQL JOIN operations. Also understood how to identify duplicate rows, use table aliases, and retrieve meaningful information from related datasets.

**Status:** Ready for Review

## 7. Conclusion

This project helped me understand SQL JOIN operations and how to work with multiple related tables. I practiced combining customer, order, and product data, identifying duplicate rows, using SELF JOIN, and writing readable queries with table aliases.

I also improved my understanding of data relationships and practical SQL techniques used in Data Analyst roles.

**Week 1 Day 2: SQL JOIN Operations – Completed.**