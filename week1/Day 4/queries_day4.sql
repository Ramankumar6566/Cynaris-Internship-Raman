--1. Non-Correlated Subquery – Find Above-Average Sales


# Query 1. Non-Correlated Subquery

SELECT *
FROM sales
WHERE sales_amount > (
    SELECT AVG(sales_amount)
    FROM sales
);



# Query 2: Find Highest Sales


SELECT *
FROM sales
WHERE sales_amount = (
    SELECT MAX(sales_amount)
    FROM sales
);


# Query 3: Count Above-Average Sales

SELECT COUNT(*) AS above_average_count
FROM sales
WHERE sales_amount > (
    SELECT AVG(sales_amount)
    FROM sales
);



--Write a correlated subquery to find the top performer per region


# Query 1: Find Top Performer Per Region

SELECT *
FROM sales s1
WHERE sales_amount = (
    SELECT MAX(s2.sales_amount)
    FROM sales s2
    WHERE s2.region = s1.region
);


#Query 2: Show Only Salesperson, Region and Sales Amount

SELECT
    s1.salesperson,
    s1.region,
    s1.sales_amount
FROM sales s1
WHERE s1.sales_amount = (
    SELECT MAX(s2.sales_amount)
    FROM sales s2
    WHERE s2.region = s1.region
);


# Query 3: Find Top Performer Per Region Using ORDER BY

SELECT *
FROM sales s1
WHERE s1.sales_amount = (
    SELECT MAX(s2.sales_amount)
    FROM sales s2
    WHERE s2.region = s1.region
)
ORDER BY s1.region;


--Rewrite a nested subquery as a CTE using the WITH clause



# Query 1: Find Above-Average Sales Using CTE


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


# Query 2: Find Below-Average Sales Using CTE

WITH average_sales AS (
    SELECT AVG(sales_amount) AS avg_amount
    FROM sales
)
SELECT *
FROM sales
WHERE sales_amount < (
    SELECT avg_amount
    FROM average_sales
);


# Query 3: Find Highest Sales Using CTE

WITH highest_sales AS (
    SELECT MAX(sales_amount) AS max_amount
    FROM sales
)
SELECT *
FROM sales
WHERE sales_amount = (
    SELECT max_amount
    FROM highest_sales
);


--Chain 2 CTEs in a single query


# Query 1: Find Above-Average Sales by Region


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
    FROM sales s
    JOIN region_sales r
        ON s.region = r.region
    WHERE s.sales_amount > r.avg_sales
)
SELECT *
FROM above_average
ORDER BY region, sales_amount DESC;


# Query 2: Find Top Performer in Each Region Using 2 CTEs

WITH max_sales AS (
    SELECT
        region,
        MAX(sales_amount) AS highest_sales
    FROM sales
    GROUP BY region
),
top_performers AS (
    SELECT
        s.salesperson,
        s.region,
        s.sales_amount
    FROM sales s
    JOIN max_sales m
        ON s.region = m.region
        AND s.sales_amount = m.highest_sales
)
SELECT *
FROM top_performers
ORDER BY region;


# Query 3: Calculate Total Sales and Average Sales by Region

WITH total_sales AS (
    SELECT
        region,
        SUM(sales_amount) AS total_amount
    FROM sales
    GROUP BY region
),
average_sales AS (
    SELECT
        region,
        AVG(sales_amount) AS avg_amount
    FROM sales
    GROUP BY region
)
SELECT
    t.region,
    t.total_amount,
    a.avg_amount
FROM total_sales t
JOIN average_sales a
    ON t.region = a.region;


    