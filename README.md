# Week 3 - Day 4: Interactive Sales Dashboard Development using Looker Studio

## 1. Project Overview

This project focuses on building an interactive Meesho Sales Dashboard
using Google Looker Studio connected to a Google Sheets dataset. The
objective is to monitor sales performance, track key performance
indicators (KPIs), compare product-category sales, understand
order-status distribution, and review product-level performance.

The dashboard converts sales data into visual business information
through scorecards, charts, a data table, and interactive filters.

**Project Type:** Data Analysis and Business Intelligence\
**Platform:** Google Looker Studio\
**Data Source:** Google Sheets\
**Dataset:** `Meesho_sales_data`

### Dashboard Link

**Public Looker Studio Dashboard:** [Open Meesho Sales
Dashboard](PASTE_PUBLIC_LOOKER_STUDIO_LINK_HERE)

> Replace `PASTE_PUBLIC_LOOKER_STUDIO_LINK_HERE` with the actual public
> Looker Studio report URL after enabling link sharing.

## 2. Dataset Structure

The project uses a Meesho sales dataset stored in Google Sheets.

### Key Fields

  Field              Description
  ------------------ -------------------------
  City               Customer/order city
  State              Customer/order state
  Cost_Price         Product cost price
  Customer_ID        Customer identifier
  Customer_Name      Customer name
  Discount_Percent   Discount percentage
  Order_Date         Date of the order
  Order_ID           Unique order identifier
  Order_Status       Current order status
  Payment_Method     Payment method
  Product_Category   Product category
  Product_Name       Product name
  Profit             Profit amount
  Quantity           Quantity ordered
  Rating             Product/customer rating
  Sales              Sales amount
  Selling_Price      Product selling price

### Data Connection Steps

1.  Prepared the Meesho sales dataset in Google Sheets.
2.  Opened Google Looker Studio and created a new report.
3.  Selected the Google Sheets connector.
4.  Authorized access to the Google account.
5.  Selected the `Meesho_sales_data` spreadsheet and its worksheet.
6.  Connected the data source and reviewed the available fields and data
    types.

## 3. Dashboard Design & Theme

The report is titled **MEESHO SALES DASHBOARD**.

A custom visual theme was applied using a green title/header area and
pink chart/card backgrounds, with contrasting chart colours. The layout
groups filters, KPI scorecards, charts, and the product table for easy
reading.

## 4. KPI Scorecards

The dashboard includes four scorecards:

  KPI              Source Field   Aggregation
  ---------------- -------------- ----------------
  Total Sales      Sales          SUM
  Total Orders     Order_ID       COUNT DISTINCT
  Total Quantity   Quantity       SUM
  Total Profit     Profit         SUM

The displayed screenshot shows the following values for the currently
selected filter context:

  KPI                Displayed Value
  ---------------- -----------------
  Total Sales                2,516.4
  Total Orders                     1
  Total Quantity                   4
  Total Profit                 796.4

**Note:** These are the values visible in the supplied dashboard
screenshot, not necessarily totals for the full unfiltered dataset. The
report currently displays a selected State filter, so scorecards may
change when filters are changed.

## 5. Dashboard Visualizations

Five required chart types were created.

### 5.1 Scorecard

Displays the four headline KPIs: Total Sales, Total Orders, Total
Quantity, and Total Profit.

### 5.2 Bar Chart -- Category-wise Sales Performance

  Setting       Field
  ------------- ------------------
  Dimension     Product_Category
  Metric        Sales
  Aggregation   SUM

**Purpose:** Compares sales performance across product categories such
as Footwear, Clothing, Home & Kitchen, and Beauty.

### 5.3 Line Chart -- Monthly Sales Trend

  Setting            Field
  ------------------ ------------
  Date Dimension     Order_Date
  Metric             Sales
  Aggregation        SUM
  Date Granularity   Year Month

**Purpose:** Shows how sales change over time and supports trend
analysis.

### 5.4 Pie Chart -- Order Status Distribution

  Setting       Field
  ------------- ----------------
  Dimension     Order_Status
  Metric        Order_ID
  Aggregation   COUNT DISTINCT

**Purpose:** Shows the proportion of orders across statuses, such as
Shipped and Delivered.

### 5.5 Table -- Product Performance

  Column     Field / Aggregation
  ---------- ---------------------
  Product    Product_Name
  Category   Product_Category
  Quantity   SUM(Quantity)
  Sales      SUM(Sales)
  Profit     SUM(Profit)
  Rating     AVG(Rating)

**Purpose:** Provides product-level details for comparing quantity,
sales, profit, and rating.

## 6. Interactive Filters & Date Range

The dashboard includes drop-down filters for:

-   State
-   Product_Category
-   Payment_Method
-   Order_Status

These controls allow viewers to filter the dashboard by geography,
product category, payment method, and order status.

**Date range control:** Add a Looker Studio date range control using
`Order_Date` so viewers can select a reporting period. Confirm that the
date field is configured as a Date type and that the control affects the
relevant charts before marking this requirement complete.

## 7. Dashboard Screenshot

Save an image of the final Looker Studio report in the project folder
using this suggested path:

`Dashboard_Screenshots/Meesho_Sales_Dashboard.png`

The supplied dashboard PDF can also be retained as a project preview:

`Dashboard_Screenshots/Meesho_Dashboard.pdf`

The screenshot shows the dashboard title, filter controls, four KPI
cards, category-wise bar chart, sales trend line chart, order-status pie
chart, and product performance table.

## 8. Key Observations

Based on the supplied dashboard screenshot and its currently selected
filter context:

-   The displayed Total Sales value is 2,516.4.
-   The displayed Total Profit value is 796.4.
-   The displayed Total Orders value is 1.
-   The displayed Total Quantity value is 4.
-   The order-status pie chart shows Shipped and Delivered with equal
    displayed shares.
-   The category bar chart compares sales across the visible product
    categories.
-   The product table displays a Saree in the Clothing category, with
    quantity 4, sales 2,516.4, profit 796.4, and rating 4.7.

These are observations from the visible report state. They should not be
treated as full-dataset business conclusions until the filters are
cleared and the complete dataset is checked.

## 9. Tools & Technologies Used

  Tool / Technology      Purpose
  ---------------------- --------------------------------------
  Google Sheets          Dataset storage and live data source
  Google Looker Studio   Dashboard creation and visualization
  Scorecards             KPI reporting
  Bar Chart              Category-wise sales comparison
  Line Chart             Sales trend analysis
  Pie Chart              Order-status distribution
  Table                  Product-level performance details
  Git                    Version control
  GitHub                 Project documentation and submission

## 10. Git and GitHub Workflow

Git and GitHub are used to track changes and submit the completed
internship work.

### Step 1: Check Git Status

``` bash
git status
```

### Step 2: Create the Feature Branch

``` bash
git checkout -b feature/week-3-day-4
```

If the branch already exists, switch to it instead:

``` bash
git checkout feature/week-3-day-4
```

### Step 3: Add Project Files

``` bash
git add .
```

### Step 4: Commit Changes

``` bash
git commit -m "feat: looker-studio week-3-day-4 complete"
```

### Step 5: Push to GitHub

``` bash
git push -u origin feature/week-3-day-4
```

### Step 6: Create a Pull Request

1.  Open the GitHub repository.
2.  Select **Pull Requests**.
3.  Click **New Pull Request**.
4.  Select `main` as the base branch.
5.  Select `feature/week-3-day-4` as the compare branch.
6.  Create the pull request with the title and description below.

## 11. Pull Request Details

**PR Title:**

Week 3 Day 4 - Interactive Meesho Sales Dashboard using Looker Studio

**PR Description:**

### Overview

Completed the Week 3 Day 4 Looker Studio dashboard task by connecting a
Meesho sales dataset from Google Sheets and building an interactive
sales performance report.

### Tasks Completed

-   Connected Google Sheets as the Looker Studio data source.
-   Reviewed the available dataset fields and data types.
-   Created KPI scorecards for Total Sales, Total Orders, Total
    Quantity, and Total Profit.
-   Created a category-wise sales bar chart.
-   Created a sales trend time-series chart using Order_Date.
-   Created an order-status pie chart.
-   Created a product performance table.
-   Added interactive filters for State, Product_Category,
    Payment_Method, and Order_Status.
-   Applied a custom dashboard theme using green and pink styling.
-   Prepared dashboard documentation and screenshot deliverables.

### Deliverables

-   `README.md`
-   Public Looker Studio dashboard link
-   Dashboard screenshot
-   Meesho dashboard PDF preview, if included in the repository

### Learning Outcome

Learned how to connect Google Sheets to Looker Studio, configure
scorecards and chart types, create interactive filters, and design a
business dashboard for sales analysis.

**Status:** Ready for Review after the public dashboard link and date
range control have been verified.

## 12. Suggested Project Folder Structure

``` text
week3/
└── Day4/
    ├── README.md
    └── Dashboard_Screenshots/
        ├── Meesho_Sales_Dashboard.png
        └── Meesho_Dashboard.pdf
```

Adjust the folder and screenshot names to match the files committed to
the repository.

## 13. Conclusion

This project provided practical experience in building an interactive
business intelligence dashboard using Google Looker Studio. The Meesho
sales dataset was connected through Google Sheets and used to create KPI
scorecards, a category-wise bar chart, a sales trend line chart, an
order-status pie chart, and a product performance table.

Interactive filters support analysis by state, product category, payment
method, and order status. The dashboard presents important sales and
profitability metrics in a visual format that can help stakeholders
monitor performance and explore the data.

The project also strengthened practical skills in data visualization,
KPI reporting, dashboard layout, Google Sheets connectivity, and
Git/GitHub documentation.

**Week 3 Day 4: Looker Studio Dashboard Development -- Completed
(subject to final link and date-range verification).**

------------------------------------------------------------------------

## Author

**Raman Kumar**

**Project:** Meesho Sales Dashboard -- Looker Studio\
**Focus Area:** Data Analysis & Business Intelligence\
**Technology:** Google Sheets, Google Looker Studio, Git & GitHub
