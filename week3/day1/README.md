# Week 3 - Day 1: Sales Dashboard Development using Power BI

## 1. Project Overview

This project focuses on developing an interactive Sales Dashboard using Microsoft Power BI. The main objective is to analyze business sales performance, track key performance indicators (KPIs), identify monthly sales trends, and understand customer-wise, category-wise, and state-wise sales and profitability.

The project uses two datasets: `Order_Details` and `Order_Info`. These datasets are connected through data modeling to create a unified sales analysis dashboard.

The dashboard contains three interactive pages:

- Sales Overview
- Drill-Down Analysis
- KPI Summary

The dashboard helps transform raw sales data into meaningful business insights through interactive visualizations, filters, and DAX calculations.

**Project Type:** Data Analysis and Business Intelligence

**Tool:** Microsoft Power BI Desktop

## 2. Dataset Structure – Order_Details & Order_Info

The project uses two datasets to perform sales analysis.

### 2.1 Order_Details

The `Order_Details` table contains product-level and transaction-related information.

**Key Information:**

- Order ID
- Product Details
- Category
- Quantity
- Sales Amount
- Profit

**Purpose:**

Used to analyze product performance, category-wise sales, quantity sold, revenue, and profitability.

### 2.2 Order_Info

The `Order_Info` table contains order and customer-related information.

**Key Information:**

- Order ID
- Order Date
- Customer Name
- Payment Mode
- State
- City

**Purpose:**

Used to analyze customer performance, order trends, geographical sales, and payment methods.

### Dataset Processing Steps

1. Imported both datasets into Power BI.
2. Reviewed the available columns.
3. Checked data types and data consistency.
4. Identified the common Order ID column.
5. Prepared the datasets for data modeling.
6. Used both tables to create interactive visualizations.

## 3. Data Model & Relationships

Data modeling was performed to connect the `Order_Details` and `Order_Info` tables.

### Relationship Setup

- Identified the common key between both tables.
- Created a relationship using Order ID.
- Checked relationship cardinality.
- Reviewed filter direction.
- Verified that related fields could be used together in reports.

### Benefits of Data Modeling

- Connects order and product information.
- Avoids unnecessary duplication of data.
- Supports customer-wise sales analysis.
- Enables category-wise and state-wise analysis.
- Helps DAX measures calculate results across related tables.

**Important:** The relationship type and cardinality should match the actual data structure and uniqueness of the Order ID in each table.

## 4. Page 1 – Sales Overview

The Sales Overview page provides a high-level view of overall business performance.

### Key Visualizations

- Total Sales
- Total Profit
- Total Orders
- Total Quantity
- Monthly Sales Trend
- Category-wise Sales
- State-wise Sales
- Customer Performance

### Analysis Performed

- Analyzed overall sales and profit.
- Compared monthly sales performance.
- Identified top-performing customers.
- Compared sales across product categories.
- Examined geographical sales distribution.

### Business Purpose

This page helps business stakeholders understand overall performance and identify important sales trends quickly.

## 5. Page 2 – Drill-Down Analysis

The Drill-Down Analysis page provides detailed insights into sales performance.

### Analysis Areas

- Category-wise sales analysis.
- Sub-category performance.
- Customer-wise sales analysis.
- State-wise sales performance.
- City-wise sales analysis.
- Monthly sales comparison.
- Profitability analysis.

### Interactive Features

- Drill-down functionality.
- Interactive slicers.
- Cross-filtering between visuals.
- Detailed category and geographical analysis.

### Business Purpose

This page helps users investigate sales performance at different levels and identify the reasons behind changes in sales and profitability.

## 6. Page 3 – KPI Summary

The KPI Summary page provides an overview of important business performance indicators.

### 6.1 Key Performance Indicators

| KPI | Dashboard Value |
|---|---:|
| Total Sales | 23K |
| Total Profit | 1,958 |
| Total Orders | 24 |
| Total Quantity | 290 |
| Average Order Value | 956.54 |
| Profit Margin | 0.09 |

### 6.2 Visualizations Created

| Visualization | Purpose |
|---|---|
| Total Sales Gauge | Displays overall sales |
| Total Profit Gauge | Displays total profit |
| Monthly Sales Trend | Tracks monthly sales performance |
| Customer-wise Sales | Compares customer contributions |
| Profit by Category | Analyzes category profitability |
| State-wise Sales & Profit | Compares geographical performance |
| Category-wise Monthly Sales | Compares monthly category performance |

### 6.3 Interactive Filters

- Order Date
- Month Name
- Payment Mode
- State
- City
- Category

These slicers allow users to filter the dashboard and analyze different business dimensions.

### 6.4 Key Business Insights

- Total sales are approximately 23K.
- Total profit is approximately 1,958.
- A total of 24 orders and 290 units are displayed.
- Madhav has the highest visible sales among the displayed customers.
- The profit-by-category chart shows different profit contributions across categories.
- The State filter is selected as Delhi in the supplied dashboard screenshot.

## 7. DAX Measures

DAX (Data Analysis Expressions) was used to calculate important business KPIs.

### 7.1 Total Sales

```dax
Total Sales =
SUM(Order_Details[Amount])
```

**Explanation:** Calculates the total sales amount.

### 7.2 Total Profit

```dax
Total Profit =
SUM(Order_Details[Profit])
```

**Explanation:** Calculates the total profit generated.

### 7.3 Total Quantity

```dax
Total Quantity =
SUM(Order_Details[Quantity])
```

**Explanation:** Calculates the total quantity of products sold.

### 7.4 Total Orders

```dax
Total Orders =
DISTINCTCOUNT(Order_Info[Order ID])
```

**Explanation:** Counts unique orders.

### 7.5 Average Order Value

```dax
Average Order Value =
DIVIDE([Total Sales], [Total Orders], 0)
```

**Explanation:** Calculates the average sales amount per order.

### 7.6 Profit Margin

```dax
Profit Margin =
DIVIDE([Total Profit], [Total Sales], 0)
```

**Explanation:** Calculates profit as a proportion of total sales.

*Note: These are example DAX measures based on the column names used in this documentation. Verify the actual table and column names in Power BI before using them.*

## 8. Date Columns

Date-related columns were used for time-based sales analysis.

### Important Date Fields

- Order Date
- Month Name
- Month Number
- Year
- Day

### Date Analysis

- Monthly sales trends.
- Month-wise sales comparison.
- Time-based performance analysis.
- Sales movement across different periods.

Date fields help users understand how business performance changes over time.

## 9. Tools & Technologies Used

| Tool / Technology | Purpose |
|---|---|
| Microsoft Power BI Desktop | Dashboard development |
| Power Query | Data cleaning and transformation |
| DAX | KPI calculations |
| Data Modeling | Connecting datasets |
| Excel / CSV | Source data |
| Git | Version control |
| GitHub | Project storage and submission |

## 10. Git and GitHub Workflow

Git and GitHub were used to manage project files, track changes, and submit the completed internship work.

### Step 1: Check Git Status

```bash
git status
```

**Explanation:** Checks modified, untracked, and staged files in the repository.

### Step 2: Create Feature Branch

```bash
git checkout -b feature/week-3-day-1
```

**Explanation:** Creates a new feature branch for Week 3 Day 1 tasks and switches to it.

### Step 3: Add Project Files

```bash
git add .
```

**Explanation:** Adds all new and modified project files to the staging area.

### Step 4: Commit Changes

```bash
git commit -m "feat: power-bi-sales-dashboard week-3-day-1 complete"
```

**Explanation:** Saves the staged changes with a meaningful commit message.

### Step 5: Push to GitHub

```bash
git push -u origin feature/week-3-day-1
```

**Explanation:** Pushes the feature branch and its commits to the remote GitHub repository.

### Step 6: Create Pull Request

1. Open your GitHub repository.
2. Select Pull Requests.
3. Click New Pull Request.
4. Select base branch: `main`.
5. Select compare branch: `feature/week-3-day-1`.
6. Click Create Pull Request.
7. Add the PR title and description.
8. Submit the Pull Request for review.

## 11. Pull Request Details

**PR Title:**

Week 3 Day 1 - Interactive Sales Dashboard Development using Power BI

**PR Description:**

### Overview

Completed Week 3 Day 1 tasks by developing an interactive Sales Dashboard using Microsoft Power BI with Order_Details and Order_Info datasets.

### Tasks Completed

- Imported Order_Details and Order_Info datasets.
- Reviewed and prepared the datasets.
- Created data relationships using Order ID.
- Developed a three-page interactive dashboard.
- Created the Sales Overview page.
- Created the Drill-Down Analysis page.
- Created the KPI Summary page.
- Added Total Sales, Total Profit, Total Orders, and Total Quantity KPIs.
- Created Average Order Value and Profit Margin measures.
- Used DAX for KPI calculations.
- Created monthly sales trend visualizations.
- Performed customer-wise sales analysis.
- Created category-wise profit analysis.
- Developed state-wise sales and profit visualizations.
- Added interactive slicers for date, month, payment mode, state, city, and category.
- Reviewed dashboard filters and visual interactions.
- Organized project documentation for GitHub submission.

### Deliverables

- `README.md`
- Power BI Dashboard (`.pbix`)
- `Order_Details` dataset
- `Order_Info` dataset
- Dashboard screenshots (if included)

### Learning Outcome

Learned how to develop interactive dashboards using Microsoft Power BI. Practiced data modeling, relationships, Power Query, DAX measures, KPI calculations, drill-down analysis, and interactive visualizations.

Also improved practical understanding of analyzing sales trends, customer performance, category profitability, and geographical sales distribution.

**Status:** Ready for Review

## 12. Project Folder Structure

```text
week3/
│
└── Day1/
    │
    ├── README.md
    │
    ├── Sales_Dashboard.pbix
    │
    ├── Order_Details.csv
    │
    ├── Order_Info.csv
    │
    └── Dashboard_Screenshots/
        ├── Sales_Overview.png
        ├── Drill_Down_Analysis.png
        └── KPI_Summary.png
```

*Folder and file names can be adjusted to match the actual GitHub repository.*

## 13. Conclusion

This project helped me understand practical Business Intelligence and dashboard development using Microsoft Power BI.

I learned how to import multiple datasets, prepare data using Power Query, establish relationships between tables, and create DAX measures for calculating important business KPIs.

I also developed three interactive dashboard pages covering Sales Overview, Drill-Down Analysis, and KPI Summary. Through different visualizations, I analyzed monthly sales trends, customer contributions, category-wise profitability, and state-wise sales performance.

Additionally, I learned how to use interactive slicers, drill-down functionality, and KPI cards to present business information effectively.

These activities improved my practical knowledge of data analysis, data modeling, DAX calculations, business intelligence, and dashboard development.

**Week 3 Day 1: Sales Dashboard Development using Power BI – Completed.**

---

## Author

**Raman Kumar**

**Project:** Sales Dashboard – Power BI

**Focus Area:** Data Analysis & Business Intelligence

**Technology:** Microsoft Power BI, Power Query, DAX, Git & GitHub