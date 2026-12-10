# Week 1 - Day 4: SQL Subqueries and CTEs – Sales Analysis

## Project Overview

This project focuses on analyzing sales data using SQL Subqueries and Common Table Expressions (CTEs). It helps identify above-average sales, find the top salesperson in each region, rewrite nested queries using CTEs, and combine multiple CTEs in a single query.

**Learning Platform:** Cynaris Learning  
**Week:** 1  
**Day:** 4  
**Topic:** SQL Subqueries and Common Table Expressions (CTEs)  
**Database:** SQLite  
**Table Name:** `sales`

## 1. Learning Objectives

- Understand SQL subqueries and how they work.
- Understand the difference between non-correlated and correlated subqueries.
- Find sales records above the overall average sales amount.
- Identify the highest individual sale in each region.
- Rewrite a nested subquery using a CTE and the `WITH` clause.
- Create and use multiple CTEs in one query.
- Use `AVG()` and `MAX()` with subqueries.
- Combine CTE results with `JOIN`.
- Improve SQL query readability and organization.

## 2. Dataset and Database Structure

**Dataset File:** `sales_data_100_rows.csv`  
**Table Name:** `sales`  
**Database:** SQLite  
**Total Records:** 100 sales records.

| Column Name | Data Type | Description |
|---|---|---|
| sale_id | INTEGER | Unique ID for each sale |
| salesperson | TEXT | Name of the salesperson |
| region | TEXT | Sales region |
| sales_amount | REAL | Sales amount for the record |
| sale_date | TEXT | Date of the sale |

## 3. Database Setup

1. Open DB Browser for SQLite.
2. Create or open your SQLite database.
3. Import `sales_data_100_rows.csv` into the database.
4. Set the table name to `sales`.
5. Check that all 100 records are imported correctly.
6. Run the SQL queries in the SQL Editor.

> All queries in this README are compatible with SQLite.

## 4. SQL Queries and Explanations

### Task 1: Non-Correlated Subquery – Find Above-Average Sales

**Objective:** Find all sales records where the sales amount is greater than the average sales amount across the entire table.

**Query:**

```sql
SELECT *
FROM sales
WHERE sales_amount > (
    SELECT AVG(sales_amount)
    FROM sales
);
```

**Explanation:** The inner query calculates the average sales amount for the complete table. It runs independently and does not refer to any column from the outer query. The outer query returns records with sales amounts greater than that average.

### Task 2: Correlated Subquery – Find the Top Performer Per Region

**Objective:** Find the salesperson or salespeople with the highest individual sale in each region.

**Query:**

```sql
SELECT
    s1.salesperson,
    s1.region,
    s1.sales_amount,
    s1.sale_date
FROM sales AS s1
WHERE s1.sales_amount = (
    SELECT MAX(s2.sales_amount)
    FROM sales AS s2
    WHERE s2.region = s1.region
)
ORDER BY s1.region;
```

**Explanation:** The inner query finds the maximum sales amount for the region of the current outer row. The condition `s2.region = s1.region` connects the inner query to the outer query, making it a correlated subquery. If multiple sales records share the highest amount in a region, all tied records are returned.

### Task 3: Rewrite a Nested Subquery as a CTE Using the WITH Clause

**Objective:** Use a CTE to calculate average sales, then return records above that average.

**Query:**

```sql
WITH average_sales AS (
    SELECT AVG(sales_amount) AS avg_amount
    FROM sales
)
SELECT *
FROM sales
WHERE sales_amount > (
    SELECT avg_amount
    FROM average_sales
);
```

**Explanation:** The `WITH` clause creates a named temporary result set called `average_sales`. The main query uses the average calculated by the CTE to filter the sales records. This makes the query easier to read and maintain.

### Task 4: Chain Two CTEs in a Single Query

**Objective:** First calculate average sales for each region. Then use the first CTE to find sales records above their own region's average.

**Query:**

```sql
WITH region_sales AS (
    SELECT
        region,
        AVG(sales_amount) AS avg_sales
    FROM sales
    GROUP BY region
),
above_average AS (
    SELECT
        s.salesperson,
        s.region,
        s.sales_amount,
        r.avg_sales
    FROM sales AS s
    JOIN region_sales AS r
        ON s.region = r.region
    WHERE s.sales_amount > r.avg_sales
)
SELECT *
FROM above_average
ORDER BY region, sales_amount DESC;
```

**Explanation:**

- The first CTE, `region_sales`, calculates the average sales amount for each region.
- The second CTE, `above_average`, joins the sales table with the first CTE.
- It filters records where an individual sale is greater than the average for that region.
- The final `SELECT` displays the results in region and descending sales order.

## 5. Key SQL Concepts

| SQL Concept | Purpose |
|---|---|
| Subquery | A query written inside another SQL statement |
| Non-correlated Subquery | A subquery that runs independently of the outer query |
| Correlated Subquery | A subquery that refers to a column from the outer query |
| `WITH` | Starts a Common Table Expression |
| CTE | A named temporary result set used within a query |
| `AVG()` | Calculates the average value |
| `MAX()` | Returns the maximum value |
| `WHERE` | Filters rows based on a condition |
| `GROUP BY` | Groups rows with matching values |
| `JOIN` | Combines matching rows from tables or query results |
| `ORDER BY` | Sorts the query result |

## 6. Git and GitHub Workflow

**Step 1: Check Git Status**

```bash
git status
```

**Step 2: Create Feature Branch**

```bash
git checkout -b feature/week-1-day-4
```

**Step 3: Add Project Files**

```bash
git add .
```

**Step 4: Commit Changes**

```bash
git commit -m "feat: sql-subqueries-and-ctes-sales-analysis"
```

**Step 5: Push to GitHub**

```bash
git push -u origin feature/week-1-day-4
```

**Step 6: Create Pull Request**

1. Open your GitHub repository.
2. Select **Pull Requests**.
3. Click **New Pull Request**.
4. Select base branch: `main`.
5. Select compare branch: `feature/week-1-day-4`.
6. Click **Create Pull Request**.
7. Add the PR title and description.

## 7. Pull Request Details

**PR Title:**

Week 1 Day 4 - SQL Subqueries and CTEs – Sales Analysis

**PR Description:**

### Overview

Completed Week 1 Day 4 SQL practical tasks using a 100-record sales dataset in SQLite.

### Tasks Completed

- Imported and used the `sales` table.
- Practiced a non-correlated subquery to find above-average sales.
- Practiced a correlated subquery to find the top sale in each region.
- Rewrote a nested subquery using a CTE and the `WITH` clause.
- Created and chained two CTEs in one SQL query.
- Used `AVG()`, `MAX()`, `WHERE`, `GROUP BY`, and `JOIN`.
- Organized SQL queries and project documentation.

### Deliverables

- `sales_data_100_rows.csv`
- `queries_day4.sql`
- `README.md`

### Learning Outcome

Learned how to use non-correlated and correlated subqueries, write CTEs, and chain multiple CTEs to analyze sales data. Improved SQL query-writing, problem-solving, and data analysis skills.

**Status:** Ready for Review

## 8. Conclusion

This project helped me understand how SQL subqueries and Common Table Expressions work. I practiced comparing sales with the overall average, identifying the top sale in each region, converting nested queries into CTEs, and combining two CTEs in one query. These techniques make SQL queries more organized, readable, and useful for data analysis.

**Week 1 Day 4: SQL Subqueries and CTEs – Completed.**