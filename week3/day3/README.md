# Week 3 – Day 3: Excel for Analysis
## Myntra Fashion Sales Analysis using Excel, PivotTables & Power Query

### 1. Project Overview

This project focuses on performing business data analysis using Microsoft Excel, PivotTables, Power Query, PivotCharts, and Conditional Formatting.

The objective is to analyze Myntra-style fashion e-commerce sales data, identify business trends, evaluate product and regional performance, calculate profitability, and create an interactive reporting dashboard.

This project uses a synthetic practice dataset designed for learning and analytical purposes. It is not official Myntra company data.

### 2. Project Objectives

- Analyze fashion sales performance using Excel.
- Summarize revenue by region, product category, and quarter.
- Calculate Profit Margin % and Revenue Growth %.
- Import and transform multiple CSV files using Power Query.
- Merge sales, customer, and product datasets.
- Build PivotCharts with interactive slicers.
- Apply Conditional Formatting to highlight important KPIs.
- Develop an Excel dashboard for business reporting.

### 3. Dataset Description

The project uses three CSV datasets.

| Dataset | Records | Description |
|---|---:|---|
| Myntra_Sales_Data.csv | 500 | Sales and order information |
| Myntra_Customers.csv | 180 | Customer demographics |
| Myntra_Products.csv | 12 | Product and pricing details |

**Sales Dataset Columns:**

- Order_ID
- Order_Date
- Customer_ID
- Gender
- Age
- City
- State
- Product_ID
- Product_Name
- Category
- Brand
- Size
- Color
- Quantity
- Unit_Price
- Discount_Pct
- Gross_Sales
- Revenue
- Unit_Cost
- Total_Cost
- Profit
- Payment_Method
- Order_Status
- Rating
- Quarter
- Year

### 4. Power Query – Data Import & Transformation

Power Query was used to prepare multiple CSV datasets for analysis.

**Import Operations:**
- Imported Myntra_Sales_Data.csv.
- Imported Myntra_Customers.csv.
- Imported Myntra_Products.csv.

**Data Transformation:**
- Corrected column data types.
- Removed duplicate Order_ID records.
- Checked missing and blank values.
- Applied Trim and Clean to text columns.
- Standardized date and numeric formats.
- Renamed queries for better organization.

**Data Merging:**

1. Merged Sales with Customers using Customer_ID.
2. Merged the resulting query with Products using Product_ID.
3. Used Left Outer Join to retain all sales records.
4. Expanded the required customer and product columns.
5. Loaded the final merged dataset into Excel.

**Final Query Name:** `Myntra_Complete_Data`

### 5. PivotTable Analysis

Created PivotTables to summarize business performance.

**PivotTable 1 – Revenue by Region**
- Rows: State, City
- Values: Sum of Revenue, Sum of Profit
- Purpose: Identify high-performing geographical regions.

**PivotTable 2 – Revenue by Product**
- Rows: Category, Product_Name
- Values: Sum of Revenue, Sum of Profit, Sum of Quantity
- Purpose: Identify top-performing products and categories.

**PivotTable 3 – Quarterly Revenue**
- Rows: Year, Quarter
- Values: Sum of Revenue, Sum of Profit
- Purpose: Compare quarterly sales performance.

### 6. Calculated Fields & Business Metrics

**Profit Margin %**

Formula:

`=Profit/Revenue`

Calculates the percentage of revenue retained as profit.

**Revenue Growth %**

Formula:

`=(Current Period Revenue - Previous Period Revenue)/Previous Period Revenue`

Measures revenue growth or decline compared with the previous period.

**Additional KPIs:**

- Total Revenue
- Total Profit
- Delivered Orders
- Units Sold
- Average Order Value
- Profit Margin %
- Return Rate %
- Cancellation Rate %

### 7. PivotCharts & Interactive Slicers

Created interactive charts to visualize sales performance.

**Charts:**
- Revenue by Region – Column Chart
- Revenue by Category – Bar Chart
- Quarterly Revenue – Column Chart
- Monthly Revenue Trend – Line Chart
- Profit Analysis – Bar Chart

**Interactive Slicers:**
- City
- State
- Category
- Brand
- Gender
- Quarter

Slicers allow users to filter dashboard reports dynamically.

### 8. Conditional Formatting

Applied Conditional Formatting to highlight important business metrics.

- Green: Positive performance.
- Yellow: Moderate performance.
- Red: Low performance or negative growth.

Used conditional formatting for:
- Revenue
- Profit
- Profit Margin %
- Revenue Growth %
- Return Rate %
- Cancellation Rate %

### 9. Excel Dashboard

Developed a sales dashboard to present important business insights.

**Dashboard KPIs:**

- Total Revenue
- Total Profit
- Total Orders
- Total Quantity Sold
- Average Order Value
- Profit Margin %
- Revenue Growth %

The dashboard combines KPI summaries, charts, and interactive filters for easier business reporting.

### 10. Business Insights

The analysis can help answer the following business questions:

1. Which city generates the highest revenue?
2. Which product category contributes the most to sales?
3. Which brand generates the highest profit?
4. How does revenue change across quarters?
5. Which products have higher profit margins?
6. What percentage of orders are returned or cancelled?
7. Which payment method is most frequently used?
8. Which customer segments contribute more to revenue?

### 11. Data Quality & Business Rules

- Order_ID is used as the unique sales record identifier.
- Returned and Cancelled orders have zero recognized Revenue and Profit.
- Only Delivered orders contribute to recognized sales and profit.
- Profit = Revenue - Total Cost.
- Profit Margin % = Total Profit / Total Revenue.
- Average Order Value = Delivered Revenue / Delivered Orders.
- Return Rate and Cancellation Rate are calculated using all sales records.

### 12. Tools & Technologies

| Tool | Purpose |
|---|---|
| Microsoft Excel | Data analysis and reporting |
| Excel PivotTables | Business data summarization |
| Power Query | Data import and transformation |
| PivotCharts | Data visualization |
| Slicers | Interactive filtering |
| Conditional Formatting | KPI highlighting |
| Git & GitHub | Version control and project submission |

### 13. Project Folder Structure

```text
Week 3 - Day 3/
│
├── Raw_Data/
│   ├── Myntra_Sales_Data.csv
│   ├── Myntra_Customers.csv
│   └── Myntra_Products.csv
│
├── analysis_workbook.xlsx
│
└── README.md
```

### 14. GitHub Commands

**Create Feature Branch:**

```bash
git checkout -b feature/week-3-day-3
```

**Stage and Commit:**

```bash
git add .
git commit -m "feat: excel-analysis week-3-day-3 complete"
```

**Push to GitHub:**

```bash
git push origin feature/week-3-day-3
```

Create a Pull Request and include the workbook and project deliverables in the PR description.

### 15. Conclusion

This project demonstrates practical Excel skills required for a Data Analyst role.

By using PivotTables, Power Query, Calculated Fields, PivotCharts, Slicers, and Conditional Formatting, raw fashion sales data can be transformed into meaningful business reports.

The project provides hands-on experience in data preparation, business analysis, KPI calculation, and automated reporting.

**Project Status:** Week 3 – Day 3 | Excel for Analysis
:::GitHub PR Description
README और workbook upload करने के बाद यह PR description इस्तेमाल कर सकते हैं:
:::writing{variant="standard" id="63822"}
## Week 3 – Day 3: Excel for Analysis – Myntra Fashion Sales

### Work Completed
- Created a Myntra Fashion Sales practice dataset with 500 sales records.
- Prepared separate Sales, Customers, and Products CSV files.
- Performed data import and transformation using Power Query.
- Merged multiple datasets using Customer_ID and Product_ID.
- Created PivotTables for regional, product, and quarterly analysis.
- Added Profit Margin % and Revenue Growth % calculations.
- Prepared KPI summaries and Excel dashboard charts.
- Documented the complete project workflow in README.md.