# Week 1 - Day 3: SQL Aggregate Functions & Window Functions

## Project Overview

This project focuses on analyzing sales data using SQL aggregate functions, GROUP BY, HAVING, and window functions. It helps understand sales performance across different regions, product categories, and months.

**Learning Platform:** Cynaris Learning  
**Week:** 1  
**Day:** 3  
**Topic:** SQL Aggregate Functions, GROUP BY, HAVING & Window Functions  
**Database:** MySQL  
**Table Name:** `sales`

## 1. Learning Objectives

- Understand SQL aggregate functions.
- Calculate total sales using SUM().
- Count records using COUNT().
- Calculate average sales using AVG().
- Find maximum and minimum values using MAX() and MIN().
- Group sales data by region, category, and month.
- Filter aggregated results using HAVING.
- Understand SQL window functions.
- Calculate running totals using SUM() OVER().

## 2. Database Structure

**Table Name:** `sales`

| Column Name | Data Type | Description |
|---|---|---|
| Order_ID | VARCHAR(20) | Unique order ID |
| Order_Date | DATE | Order date |
| Region | VARCHAR(50) | Sales region |
| Category | VARCHAR(50) | Product category |
| Product | VARCHAR(100) | Product name |
| Quantity | INT | Number of items sold |
| Unit_Price | DECIMAL(10,2) | Price per item |
| Sales_Amount | DECIMAL(12,2) | Total sales amount |
| Month | VARCHAR(7) | Sales month |

**Total Records:** 40 sales records.

## 3. SQL Queries and Explanations

### Task 1: Aggregate Functions

**Query 1: Count Total Orders**

```sql
SELECT COUNT(*) AS Total_Orders
FROM sales;
```

Explanation: Counts the total number of orders.

**Query 2: Calculate Total Sales**

```sql
SELECT SUM(Sales_Amount) AS Total_Sales
FROM sales;
```

Explanation: Calculates the total sales amount.

**Query 3: Calculate Average Sales**

```sql
SELECT AVG(Sales_Amount) AS Average_Sales
FROM sales;
```

Explanation: Calculates the average sales amount.

**Query 4: Find Highest Sale**

```sql
SELECT MAX(Sales_Amount) AS Highest_Sale
FROM sales;
```

Explanation: Finds the highest sales amount.

**Query 5: Find Lowest Sale**

```sql
SELECT MIN(Sales_Amount) AS Lowest_Sale
FROM sales;
```

Explanation: Finds the lowest sales amount.

**Query 6: Count Unique Products**

```sql
SELECT COUNT(DISTINCT Product) AS Total_Products
FROM sales;
```

Explanation: Counts the number of unique products.

**Query 7: Calculate Total Quantity Sold**

```sql
SELECT SUM(Quantity) AS Total_Quantity
FROM sales;
```

Explanation: Calculates the total quantity of products sold.

**Query 8: Calculate Average Product Price**

```sql
SELECT AVG(Unit_Price) AS Average_Price
FROM sales;
```

Explanation: Calculates the average unit price of products.

### Task 2: GROUP BY

**Query 1: Group Sales by Region**

```sql
SELECT Region,
       SUM(Sales_Amount) AS Total_Sales
FROM sales
GROUP BY Region;
```

Explanation: Calculates total sales for each region.

**Query 2: Group Sales by Category**

```sql
SELECT Category,
       SUM(Sales_Amount) AS Total_Sales
FROM sales
GROUP BY Category;
```

Explanation: Calculates total sales for each product category.

**Query 3: Group Sales by Month**

```sql
SELECT Month,
       SUM(Sales_Amount) AS Total_Sales
FROM sales
GROUP BY Month
ORDER BY Month;
```

Explanation: Calculates monthly sales.

**Query 4: Group Sales by Region and Category**

```sql
SELECT Region,
       Category,
       SUM(Sales_Amount) AS Total_Sales
FROM sales
GROUP BY Region, Category;
```

Explanation: Analyzes category-wise sales in each region.

**Query 5: Group Sales by Region, Category and Month**

```sql
SELECT Region,
       Category,
       Month,
       SUM(Sales_Amount) AS Total_Sales
FROM sales
GROUP BY Region, Category, Month
ORDER BY Region, Category, Month;
```

Explanation: Analyzes sales based on region, category, and month together.

**Query 6: Count Orders by Region**

```sql
SELECT Region,
       COUNT(*) AS Total_Orders
FROM sales
GROUP BY Region;
```

Explanation: Counts total orders in each region.

**Query 7: Average Sales by Category**

```sql
SELECT Category,
       AVG(Sales_Amount) AS Average_Sales
FROM sales
GROUP BY Category;
```

Explanation: Calculates average sales for each category.

**Query 8: Total Quantity Sold by Month**

```sql
SELECT Month,
       SUM(Quantity) AS Total_Quantity
FROM sales
GROUP BY Month
ORDER BY Month;
```

Explanation: Calculates monthly product quantities sold.

### Task 3: HAVING Clause

**Query 1: Find Regions with Sales Above ₹50,000**

```sql
SELECT Region,
       SUM(Sales_Amount) AS Total_Sales
FROM sales
GROUP BY Region
HAVING SUM(Sales_Amount) > 50000;
```

Explanation: Displays regions where total sales exceed ₹50,000.

**Query 2: Find Categories with Sales Above ₹1,00,000**

```sql
SELECT Category,
       SUM(Sales_Amount) AS Total_Sales
FROM sales
GROUP BY Category
HAVING SUM(Sales_Amount) > 100000;
```

Explanation: Finds categories with total sales above ₹1,00,000.

**Query 3: Find Months with Sales Above ₹50,000**

```sql
SELECT Month,
       SUM(Sales_Amount) AS Total_Sales
FROM sales
GROUP BY Month
HAVING SUM(Sales_Amount) > 50000;
```

Explanation: Displays months where total sales exceed ₹50,000.

**Query 4: Find Regions with More Than 5 Orders**

```sql
SELECT Region,
       COUNT(*) AS Total_Orders
FROM sales
GROUP BY Region
HAVING COUNT(*) > 5;
```

Explanation: Finds regions having more than 5 orders.

**Query 5: Find Categories with Average Sales Above ₹10,000**

```sql
SELECT Category,
       AVG(Sales_Amount) AS Average_Sales
FROM sales
GROUP BY Category
HAVING AVG(Sales_Amount) > 10000;
```

Explanation: Finds categories with average sales above ₹10,000.

**Query 6: Find Regions with Highest Sale Above ₹50,000**

```sql
SELECT Region,
       MAX(Sales_Amount) AS Highest_Sale
FROM sales
GROUP BY Region
HAVING MAX(Sales_Amount) > 50000;
```

Explanation: Finds regions where the highest individual sale exceeds ₹50,000.

**Query 7: Find Regions with Minimum Sale Above ₹5,000**

```sql
SELECT Region,
       MIN(Sales_Amount) AS Lowest_Sale
FROM sales
GROUP BY Region
HAVING MIN(Sales_Amount) > 5000;
```

Explanation: Finds regions where the minimum individual sale exceeds ₹5,000.

**Query 8: Find Region and Category Combinations with Sales Above ₹30,000**

```sql
SELECT Region,
       Category,
       SUM(Sales_Amount) AS Total_Sales
FROM sales
GROUP BY Region, Category
HAVING SUM(Sales_Amount) > 30000;
```

Explanation: Finds region and category combinations with total sales above ₹30,000.

### Task 4: Window Functions – SUM() OVER()

**Query 1: Calculate Running Total of Sales**

```sql
SELECT
    Order_ID,
    Order_Date,
    Region,
    Sales_Amount,
    SUM(Sales_Amount) OVER(
        ORDER BY Order_Date, Order_ID
    ) AS Running_Total
FROM sales;
```

Explanation: Calculates cumulative sales for each order without grouping the records.

**Query 2: Calculate Region-wise Running Total**

```sql
SELECT
    Order_ID,
    Region,
    Sales_Amount,
    SUM(Sales_Amount) OVER(
        PARTITION BY Region
        ORDER BY Order_Date, Order_ID
    ) AS Region_Running_Total
FROM sales;
```

Explanation: Calculates cumulative sales separately for each region.

## 4. Key SQL Concepts

| SQL Concept | Purpose |
|---|---|
| COUNT() | Counts records |
| SUM() | Calculates total |
| AVG() | Calculates average |
| MAX() | Finds maximum value |
| MIN() | Finds minimum value |
| GROUP BY | Groups similar records |
| HAVING | Filters grouped results |
| OVER() | Defines a window for calculations |
| PARTITION BY | Divides data into groups |
| ORDER BY | Sorts records |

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
git commit -m "feat: sql-aggregate-groupby-having-window-functions"
```

### Step 5: Push to GitHub

```bash
git push origin feature/week-1-day-3
```

### Step 6: Create Pull Request

1. Open your GitHub repository.
2. Select Pull Requests.
3. Click New Pull Request.
4. Select base branch: main.
5. Select compare branch: feature/week-1-day-3.
6. Click Create Pull Request.
7. Add PR title and description.

## 6. Pull Request Details

**PR Title:**

Week 1 Day 3 - SQL Aggregate Functions, GROUP BY, HAVING and Window Functions

**PR Description:**

### Overview

Completed Week 1 Day 2 SQL practical tasks using a sales dataset.

### Tasks Completed

- Created and used the sales table.
- Practiced 8 aggregate queries.
- Applied GROUP BY on region, category, and month.
- Practiced 8 HAVING queries.
- Used SUM() OVER() window functions.
- Calculated running totals and region-wise running totals.
- Organized SQL queries and project documentation.

### Deliverables

- sales_aggregate_window_dataset.csv
- queries_day2.sql
- README.md

### Learning Outcome

Learned how to analyze sales data using aggregate functions, GROUP BY, HAVING, and window functions. Improved SQL data analysis and reporting skills.

**Status:** Ready for Review

## 7. Conclusion

This project helped me understand SQL aggregate functions, data grouping, filtering aggregated results, and window functions. I also learned how to calculate running totals and analyze sales performance across different regions, categories, and months.

**Week 1 Day 3: SQL Aggregate Functions & Window Functions – Completed.**