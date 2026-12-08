-- query   1. COUNT() – Count Total Orders

SELECT COUNT(*) AS Total_Orders
FROM sales;


-- query   2. SUM() – Calculate Total Sales

SELECT SUM(Sales_Amount) AS Total_Sales
FROM sales;


-- query   3. AVG() – Calculate Average Sales

SELECT AVG(Sales_Amount) AS Average_Sales
FROM sales;


-- query   4. MAX() – Find Highest Sale

SELECT MAX(Sales_Amount) AS Highest_Sale
FROM sales;


-- query   5. MIN() – Find Lowest Sale

SELECT MIN(Sales_Amount) AS Lowest_Sale
FROM sales;


-- query   6. COUNT() – Count Total Products Sold (Order Records)

SELECT COUNT(DISTINCT Product) AS Total_Products
FROM sales;


-- query   7. SELECT SUM(Quantity) AS Total_Quantity Sold


SELECT SUM(Quantity) AS Total_Quantity
FROM sales;


-- query   8. AVG() – Calculate Average Product Price

SELECT AVG(Unit_Price) AS Average_Price
FROM sales;






-- query   1. Group Sales by Region

SELECT
    Region,
    SUM(Sales_Amount) AS Total_Sales
FROM sales
GROUP BY Region;


--2. Group Sales by Category

SELECT
    Category,
    SUM(Sales_Amount) AS Total_Sales
FROM sales
GROUP BY Category;


--- 3. Group Sales by Month

SELECT
    Month,
    SUM(Sales_Amount) AS Total_Sales
FROM sales
GROUP BY Month
ORDER BY Month;



-- query 1. Find regions where total sales are above ₹50,000

SELECT
    Region,
    SUM(Sales_Amount) AS Total_Sales
FROM sales
GROUP BY Region
HAVING SUM(Sales_Amount) > 50000;


--- query 2. Find categories where total sales are above ₹1,00,000

SELECT
    Category,
    SUM(Sales_Amount) AS Total_Sales
FROM sales
GROUP BY Category
HAVING SUM(Sales_Amount) > 100000;


--- query 3. Find months where total sales are above ₹50,000

SELECT
    Month,
    SUM(Sales_Amount) AS Total_Sales
FROM sales
GROUP BY Month
HAVING SUM(Sales_Amount) > 50000
ORDER BY Month;


--- query 4. Find regions having more than 5 orders

SELECT
    Region,
    COUNT(*) AS Total_Orders
FROM sales
GROUP BY Region
HAVING COUNT(*) > 5;


--- query 5. Find categories having average sales above ₹10,000


SELECT
    Category,
    AVG(Sales_Amount) AS Average_Sales
FROM sales
GROUP BY Category
HAVING AVG(Sales_Amount) > 10000;







--- query 1. SUM() OVER() – Running Total



SELECT
    Order_ID,
    Order_Date,
    Region,
    Sales_Amount,
    SUM(Sales_Amount) OVER(
        ORDER BY Order_Date, Order_ID
    ) AS Running_Total
FROM sales;























