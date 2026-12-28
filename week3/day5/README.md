# Week 3 -- Day 5: Flipkart Sales Performance Analysis -- KPI Dashboard

## 1. Project Overview

This project focuses on analyzing a sample Flipkart retail sales dataset
and developing a single-page interactive **Flipkart Sales Performance
Dashboard** using Microsoft Power BI.

The objective is to monitor sales performance, measure profitability,
track order fulfilment, analyze cancellations and returns, evaluate
delivery performance, and identify product and category-level trends.

The dashboard converts sales data into useful business information
through KPI cards, charts, and interactive slicers.

**Project Type:** Data Analysis and Business Intelligence\
**Platform:** Microsoft Power BI\
**Data Source:** CSV\
**Dataset:** `Flipkart_Sales_Data.csv`

### Dashboard Preview

Save the final dashboard screenshot in the project folder using the
suggested path:

`Dashboard_Screenshots/Flipkart_Sales_Performance_Dashboard.png`

**Power BI Report:** `Flipkart_Sales_KPI_Dashboard.pbix`

> Add the actual Power BI Service report link here if the dashboard is
> published online. Do not add a placeholder URL as a working dashboard
> link.

## 2. Dataset Structure

The project uses a sample Flipkart sales dataset containing 20 columns.

### Dataset Fields

  Field                       Description
  --------------------------- ---------------------------------------
  `Order_ID`                  Unique order identifier
  `Order_Date`                Date when the order was placed
  `Delivery_Date`             Actual delivery date
  `Customer_ID`               Unique customer identifier
  `Customer_Age`              Customer age
  `Gender`                    Customer gender
  `City`                      Customer/order city
  `State`                     Customer/order state
  `Product_Name`              Name of the purchased product
  `Category`                  Product category
  `Quantity`                  Number of units ordered
  `Unit_Price_INR`            Product unit price in INR
  `Discount_Percent`          Discount percentage applied
  `Shipping_Charges_INR`      Shipping charges in INR
  `Total_Amount_INR`          Total order amount in INR
  `Payment_Method`            Payment method used
  `Sales_Channel`             Sales channel, such as App or Website
  `Order_Status`              Delivered, Cancelled or Returned
  `Estimated_Delivery_Days`   Estimated delivery duration
  `Profit_INR`                Profit amount in INR

### Data Preparation

1.  Imported `Flipkart_Sales_Data.csv` into Power BI.
2.  Reviewed column names and data types in Power Query.
3.  Checked date columns and numeric fields.
4.  Used `Order_ID` as the unique order identifier.
5.  Created DAX measures for sales, profit, order status, discounts and
    delivery metrics.
6.  Validated KPI calculations against the selected dashboard filter
    context.

## 3. KPI Framework

Ten retail KPIs were defined to evaluate business performance. The
targets below are illustrative project targets and are not official
Flipkart targets.

  ---------------------------------------------------------------------------------------
             No. KPI            Formula              Owner        Frequency   Target
  -------------- -------------- -------------------- ------------ ----------- -----------
               1 Total Sales    Sum of delivered     Sales        Daily /     ≥ ₹3,00,000
                                order                Manager      Monthly     per month
                                `Total_Amount_INR`                            

               2 Total Profit   Sum of delivered     Finance      Monthly     ≥ ₹60,000
                                order `Profit_INR`   Manager                  per month

               3 Profit Margin  (Total Profit ÷      Finance      Monthly     ≥ 20%
                 %              Total Sales) × 100   Manager                  

               4 Average Order  Total Sales ÷        Sales        Weekly      ≥ ₹15,000
                 Value          Delivered Orders     Manager                  

               5 Order          (Delivered Orders ÷  Operations   Daily       ≥ 85%
                 Completion     Total Orders) × 100  Manager                  
                 Rate                                                         

               6 Cancellation   (Cancelled Orders ÷  Operations   Daily       ≤ 5%
                 Rate           Total Orders) × 100  Manager                  

               7 Return Rate    (Returned Orders ÷   Customer     Weekly      ≤ 5%
                                Total Orders) × 100  Service                  
                                                     Manager                  

               8 Average        Average of           Marketing    Weekly      ≤ 15%
                 Discount %     `Discount_Percent`   Manager                  

               9 On-Time        (On-time Delivered   Logistics    Daily       ≥ 95%
                 Delivery Rate  Orders ÷ Delivered   Manager                  
                                Orders) × 100                                 

              10 Average        Average actual       Logistics    Weekly      ≤ 5 days
                 Delivery Time  delivery days for    Manager                  
                                delivered orders                              
  ---------------------------------------------------------------------------------------

## 4. Leading and Lagging KPI Classification

### Leading Indicators

Leading indicators provide early signals that may influence future
business outcomes.

-   **Cancellation Rate:** A rising rate can warn of future lost sales
    and order fulfilment issues.
-   **Return Rate:** Increasing returns can indicate product quality or
    customer expectation problems.
-   **Average Discount %:** Discount decisions can influence future
    demand and profit margins.
-   **On-Time Delivery Rate:** Delivery performance can influence
    customer satisfaction and repeat purchases.
-   **Average Delivery Time:** Longer delivery times can create future
    customer dissatisfaction.

### Lagging Indicators

Lagging indicators measure results that have already occurred.

-   **Total Sales:** Measures revenue generated from delivered orders.
-   **Total Profit:** Measures profit already generated.
-   **Profit Margin %:** Measures realised profitability.
-   **Average Order Value:** Measures average sales value per delivered
    order.
-   **Order Completion Rate:** Measures the share of all orders
    successfully delivered.

## 5. Dashboard Design and KPI Scorecards

The report is titled **FLIPKART SALES PERFORMANCE ANALYSIS**.

The dashboard uses a single-page layout with KPI cards, slicers and
charts. A consistent title/header area and contrasting visual colours
help separate the key sections.

### KPI Cards

The dashboard includes the following ten KPI cards:

  KPI                     Dashboard Measure
  ----------------------- ---------------------------------------------
  Total Sales             Sum of delivered order sales
  Total Profit            Sum of delivered order profit
  Profit Margin %         Total Profit ÷ Total Sales
  Average Order Value     Total Sales ÷ Delivered Orders
  Delivered Orders        Distinct count of delivered orders
  Cancellation Rate %     Cancelled Orders ÷ Total Orders
  Return Rate %           Returned Orders ÷ Total Orders
  Average Discount %      Average discount percentage
  On-Time Delivery %      On-time Delivered Orders ÷ Delivered Orders
  Average Delivery Days   Average actual delivery duration

## 6. Dashboard Visualizations

The single-page dashboard includes the following charts.

### 6.1 Line Chart -- Monthly Sales Trend

  Setting      Field / Measure
  ------------ ----------------------
  X-axis       `Order_Date` (Month)
  Y-axis       Total Sales
  Chart Type   Line Chart

**Purpose:** Displays monthly sales movement and helps identify high-
and low-performing periods.

### 6.2 Column Chart -- Profit by Category

  Setting      Field / Measure
  ------------ ------------------------
  X-axis       `Category`
  Y-axis       Total Profit
  Chart Type   Clustered Column Chart

**Purpose:** Compares profitability across product categories.

### 6.3 Donut Chart -- Orders by Status

  Setting      Field / Measure
  ------------ ------------------------------
  Legend       `Order_Status`
  Values       Distinct Count of `Order_ID`
  Chart Type   Donut Chart

**Purpose:** Shows the distribution of Delivered, Cancelled and Returned
orders.

### 6.4 Bar Chart -- Sales by City

  Setting      Field / Measure
  ------------ -----------------
  Y-axis       `City`
  X-axis       Total Sales
  Chart Type   Bar Chart

**Purpose:** Compares sales performance across cities.

### 6.5 Bar Chart -- Top 10 Products by Sales

  Setting      Field / Measure
  ------------ ---------------------------
  Y-axis       `Product_Name`
  X-axis       Total Sales
  Filter       Top N = 10 by Total Sales
  Chart Type   Bar Chart

**Purpose:** Identifies the ten products generating the highest sales.

### 6.6 Bar Chart -- Top 5 Sales by Category

  Setting      Field / Measure
  ------------ --------------------------
  Y-axis       `Category`
  X-axis       Total Sales
  Filter       Top N = 5 by Total Sales
  Chart Type   Bar Chart

**Purpose:** Highlights the five leading product categories by sales.

## 7. Interactive Filters and Slicers

The dashboard includes six interactive slicers:

-   `Order_Date`
-   `City`
-   `Category`
-   `Gender`
-   `Payment_Method`
-   `Sales_Channel`

These slicers allow viewers to explore performance by date, geography,
product category, customer gender, payment method and sales channel.

**Important:** KPI values and chart results change according to the
selected filter context. Clear all slicers before capturing or reporting
overall dataset results. If a filtered screenshot is used, mention the
selected filter.

## 8. Dashboard Screenshot and Observations

The supplied final dashboard screenshot shows **Bengaluru selected** in
the City slicer. The values below therefore describe the
Bengaluru-filtered view, not the full dataset.

### Displayed KPI Values

  KPI                       Displayed Value
  ----------------------- -----------------
  Total Sales                      ₹223.75K
  Total Profit                      ₹41.64K
  Profit Margin %                    18.61%
  Average Order Value               ₹18.65K
  Delivered Orders                       12
  Cancellation Rate %                11.11%
  Return Rate %                      22.22%
  Average Discount %                 11.94%
  On-Time Delivery %                   100%
  Average Delivery Days                4.25

### Order Status Distribution

The Orders by Status chart shows 18 orders in the current filter
context:

  Order Status     Orders      Share
  -------------- -------- ----------
  Delivered            12     66.67%
  Returned              4     22.22%
  Cancelled             2     11.11%
  **Total**        **18**   **100%**

### Key Observations

-   Total Sales are ₹223.75K and Total Profit is ₹41.64K in the
    displayed Bengaluru view.
-   Profit Margin is 18.61%, slightly below the illustrative 20% target.
-   Return Rate is 22.22%, above the illustrative 5% target.
-   Cancellation Rate is 11.11%, also above the illustrative 5% target.
-   On-Time Delivery is 100% and Average Delivery Days are 4.25 in the
    displayed records.
-   Average Discount is 11.94%, within the illustrative 15% ceiling.
-   Electronics is the leading category in the displayed category sales
    chart.
-   Laptop is the leading product in the displayed Top 10 Products by
    Sales chart.

These observations describe the screenshot's current filter state. Clear
the City slicer and validate the full dataset before making overall
business conclusions.

## 9. KPI Narrative -- Trends, Anomalies and Recommendations

### Business Trends

The Bengaluru-filtered dashboard reports ₹223.75K in sales and ₹41.64K
in profit, with an 18.61% profit margin. The average order value is
₹18.65K. The order-status chart shows 12 delivered orders out of 18
total orders in the selected view.

Delivery performance appears positive in the displayed records, with a
100% on-time delivery rate and an average delivery time of 4.25 days.
The average discount is 11.94%, which is within the illustrative target
ceiling of 15%.

### Anomalies Identified

1.  **High Return Rate:** 22.22% of orders are returned, above the
    illustrative 5% target.
2.  **High Cancellation Rate:** 11.11% of orders are cancelled, above
    the illustrative 5% target.
3.  **Profit Margin Gap:** The 18.61% profit margin is below the
    illustrative 20% target.
4.  **Small Filtered Sample:** The order-status chart contains 18
    orders, so percentages may change significantly when more records
    are included.
5.  **Category Concentration:** Electronics leads the displayed category
    sales chart. Category concentration should be checked using the
    unfiltered dataset.

### Business Recommendations

-   Investigate return reasons, product quality and differences between
    product listings and customer expectations.
-   Review cancellation causes such as stock availability, payment
    failures and order confirmation.
-   Analyze product-level profit margins, shipping charges and discount
    strategies.
-   Maintain delivery performance and validate it using actual delivery
    records.
-   Compare cities, categories, payment methods and sales channels using
    the interactive slicers.
-   Review the complete unfiltered dataset before presenting overall
    business results.

## 10. Tools and Technologies Used

  Tool / Technology    Purpose
  -------------------- --------------------------------------
  Microsoft Power BI   Dashboard development and reporting
  Power Query          Data import and preparation
  DAX                  KPI calculations and measures
  Microsoft Excel      Dataset review and validation
  CSV                  Dataset storage and input
  Git                  Version control
  GitHub               Project documentation and submission

## 11. Git and GitHub Workflow

Git and GitHub are used to track project changes and submit the
completed work.

### Step 1: Check Git Status

``` bash
git status
```

### Step 2: Create or Switch to the Feature Branch

``` bash
git checkout -b feature/flipkart-kpi-dashboard
```

If the branch already exists:

``` bash
git checkout feature/flipkart-kpi-dashboard
```

### Step 3: Add Project Files

``` bash
git add .
```

### Step 4: Commit Changes

``` bash
git commit -m "feat: flipkart sales KPI dashboard complete"
```

### Step 5: Push to GitHub

``` bash
git push -u origin feature/flipkart-kpi-dashboard
```

### Step 6: Create a Pull Request

1.  Open the GitHub repository.
2.  Select **Pull Requests**.
3.  Click **New Pull Request**.
4.  Select `main` as the base branch.
5.  Select `feature/flipkart-kpi-dashboard` as the compare branch.
6.  Review the changed files and create the pull request.

## 12. Pull Request Details

**PR Title:**

Flipkart Sales Performance Analysis -- KPI Dashboard using Power BI

**PR Description:**

### Overview

Completed the Flipkart Sales Performance Analysis project by preparing a
retail KPI framework and developing a single-page interactive Power BI
dashboard.

### Tasks Completed

-   Imported and reviewed the Flipkart sales CSV dataset.
-   Defined ten retail KPIs with formulas, owners, frequencies and
    illustrative targets.
-   Classified KPIs into leading and lagging indicators.
-   Created KPI cards for sales, profit, margin, AOV, delivered orders,
    cancellation rate, return rate, discounts and delivery performance.
-   Created a monthly sales trend line chart.
-   Created a profit-by-category chart.
-   Created an orders-by-status donut chart.
-   Created a sales-by-city bar chart.
-   Created Top 10 Products by Sales and Top 5 Sales by Category charts.
-   Added slicers for Order Date, City, Category, Gender, Payment Method
    and Sales Channel.
-   Prepared KPI narrative, business insights and recommendations.
-   Documented the project in README and KPI framework files.

### Deliverables

-   `README.md`
-   `Flipkart_Sales_Data.csv`
-   `Flipkart_Sales_KPI_Dashboard.pbix`
-   `kpi_framework.md`
-   `Flipkart_Sales_Performance_Report.pdf`
-   Dashboard screenshot

### Learning Outcomes

Learned how to define retail KPIs, distinguish leading and lagging
indicators, create DAX measures, build interactive Power BI dashboards,
analyze business trends and document data-driven recommendations.

**Status:** Ready for review after confirming that the listed
deliverables are included in the repository.

## 13. Suggested Project Folder Structure

``` text
Flipkart-Sales-KPI-Dashboard/
│
├── data/
│   └── Flipkart_Sales_Data.csv
│
├── dashboard/
│   └── Flipkart_Sales_KPI_Dashboard.pbix
│
├── Dashboard_Screenshots/
│   └── Flipkart_Sales_Performance_Dashboard.png
│
├── documentation/
│   ├── kpi_framework.md
│   └── Flipkart_Sales_Performance_Report.pdf
│
└── README.md
```

Adjust folder and file names to match the actual files committed to the
repository.

## 14. Conclusion

This project provided practical experience in retail sales analysis, KPI
development and business intelligence reporting using Microsoft Power
BI. The dashboard combines ten KPI cards, sales and profitability
charts, order-status analysis, product rankings and interactive slicers.

The analysis highlights the importance of monitoring profitability,
cancellations, returns and delivery performance together. The KPI
framework and dashboard can help stakeholders identify performance gaps
and explore sales data from multiple business perspectives.

**Week 3 -- Flipkart Sales KPI Dashboard: Completed for portfolio
demonstration.**

------------------------------------------------------------------------

## Author

**Raman Kumar**

**Project:** Flipkart Sales Performance Analysis -- KPI Dashboard\
**Focus Area:** Data Analysis and Business Intelligence\
**Technologies:** Microsoft Power BI, Power Query, DAX, Excel, CSV, Git
and GitHub
