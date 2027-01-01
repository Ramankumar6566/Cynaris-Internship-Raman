# Week 4 - Day 5: Data Analysis Capstone Project

## Project Overview

This project focuses on performing an end-to-end data analysis of Superstore sales data using Python, Pandas, NumPy, Matplotlib, Seaborn, and Microsoft Power BI.

The project covers data cleaning, exploratory data analysis (EDA), data visualization, statistical analysis, dashboard development, and business recommendations.

The Sample Superstore dataset is used to analyze sales performance, profitability, customer segments, product categories, regional performance, and shipping methods.

**Learning Platform:** Cynaris Learning  
**Week:** 4  
**Day:** 5  
**Topic:** Data Analysis Capstone Project  
**Project Name:** Superstore Sales Analysis  
**Dataset:** Sample Superstore Dataset  
**Dataset File:** `Sample - Superstore.csv`

## 1. Learning Objectives

- Understand the complete data analysis workflow.
- Select and understand a business dataset.
- Perform data cleaning and preprocessing.
- Identify and handle missing values and duplicate records.
- Perform exploratory data analysis (EDA).
- Analyze sales, profit, quantity, and discount.
- Create meaningful data visualizations.
- Perform statistical analysis using Python.
- Identify trends and patterns in business data.
- Build an interactive Power BI dashboard.
- Create KPI cards and business charts.
- Write an executive summary.
- Provide actionable business recommendations.
- Learn Git and GitHub workflow.

## 2. Project Information

**Project Name:** Superstore Sales Analysis

**Dataset Name:** `Sample - Superstore.csv`

**Programming Language:** Python

**Dashboard Tool:** Microsoft Power BI

**Libraries Used:**

| Library | Purpose |
|---|---|
| Pandas | Data loading, cleaning, and analysis |
| NumPy | Numerical calculations |
| Matplotlib | Data visualization |
| Seaborn | Statistical visualization |
| SciPy | Statistical analysis |
| Jupyter Notebook | Interactive analysis |
| Power BI | Interactive dashboard development |

**Dataset Columns:**

- Row ID
- Order ID
- Order Date
- Ship Date
- Ship Mode
- Customer ID
- Customer Name
- Segment
- Country
- City
- State
- Postal Code
- Region
- Product ID
- Category
- Sub-Category
- Product Name
- Sales
- Quantity
- Discount
- Profit

**Dataset Information:**

- Total Records: 9,994
- Total Columns: 21
- Dataset Type: Retail / Superstore Sales Data
- Format: CSV

## 3. Data Analysis and Explanations

### Task 1: Dataset Selection and Understanding

Selected the Sample Superstore dataset for end-to-end business data analysis.

**Business Objective:**

Analyze sales and profitability to identify business performance, customer purchasing patterns, regional trends, and opportunities for improvement.

**Business Questions:**

1. What is the total sales and profit performance?
2. Which product categories generate the highest sales?
3. Which regions generate the highest profit?
4. Which customer segments contribute the most sales?
5. How do sales change over time?
6. Which sub-categories are more profitable?
7. How do shipping methods contribute to sales?

**Dataset Loading:**

```python
import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
import seaborn as sns

df = pd.read_csv("Sample - Superstore.csv")

print(df.head())
print(df.shape)
print(df.info())
```

**Explanation:**

- `pandas`: Loads and processes the dataset.
- `numpy`: Supports numerical calculations.
- `matplotlib`: Creates visualizations.
- `seaborn`: Creates statistical charts.
- `pd.read_csv()`: Loads the CSV dataset.
- `df.shape`: Returns rows and columns.
- `df.info()`: Displays dataset structure and data types.

### Task 2: Data Cleaning and Preprocessing

Performed data cleaning to prepare the dataset for analysis.

**Operation 1: Check Missing Values**

```python
print("Missing Values:")
print(df.isnull().sum())
```

**Operation 2: Check Duplicate Records**

```python
print("Duplicate Records:", df.duplicated().sum())
```

**Operation 3: Remove Duplicate Records**

```python
df = df.drop_duplicates()
```

**Operation 4: Convert Date Columns**

```python
df["Order Date"] = pd.to_datetime(df["Order Date"])
df["Ship Date"] = pd.to_datetime(df["Ship Date"])
```

**Operation 5: Check Data Types**

```python
print(df.dtypes)
```

**Operation 6: Check Statistical Summary**

```python
print(df.describe())
```

**Explanation:**

- `isnull().sum()`: Checks missing values.
- `duplicated().sum()`: Identifies duplicate records.
- `drop_duplicates()`: Removes duplicate records.
- `pd.to_datetime()`: Converts date columns into datetime format.
- `dtypes`: Displays data types.
- `describe()`: Displays descriptive statistics.

**Business Interpretation:**

Data cleaning improves data quality and helps ensure reliable analysis and reporting.

### Task 3: Exploratory Data Analysis (EDA)

Performed exploratory data analysis to understand sales and profitability patterns.

**Operation 1: Total Sales**

```python
total_sales = df["Sales"].sum()

print("Total Sales:", total_sales)
```

**Operation 2: Total Profit**

```python
total_profit = df["Profit"].sum()

print("Total Profit:", total_profit)
```

**Operation 3: Total Quantity**

```python
total_quantity = df["Quantity"].sum()

print("Total Quantity:", total_quantity)
```

**Operation 4: Sales by Category**

```python
category_sales = df.groupby(
    "Category"
)["Sales"].sum().sort_values(ascending=False)

print(category_sales)
```

**Operation 5: Profit by Region**

```python
region_profit = df.groupby(
    "Region"
)["Profit"].sum().sort_values(ascending=False)

print(region_profit)
```

**Operation 6: Sales by Customer Segment**

```python
segment_sales = df.groupby(
    "Segment"
)["Sales"].sum().sort_values(ascending=False)

print(segment_sales)
```

**Operation 7: Monthly Sales Analysis**

```python
df["Month"] = df["Order Date"].dt.to_period("M")

monthly_sales = df.groupby(
    "Month"
)["Sales"].sum()

print(monthly_sales)
```

**Operation 8: Profit by Sub-Category**

```python
subcategory_profit = df.groupby(
    "Sub-Category"
)["Profit"].sum().sort_values(ascending=False)

print(subcategory_profit)
```

**Business Interpretation:**

EDA helps identify:

- High-performing product categories.
- Profitable and loss-making regions.
- Customer segment contribution.
- Monthly sales trends.
- Profitable and less profitable sub-categories.

### Task 4: Data Visualization

Created visualizations to understand business performance and communicate findings.

**Operation 1: Sales by Category**

```python
plt.figure(figsize=(10, 6))

category_sales.plot(kind="bar")

plt.title("Sales by Category")
plt.xlabel("Category")
plt.ylabel("Total Sales")
plt.xticks(rotation=0)

plt.tight_layout()
plt.savefig("Visualizations/sales_by_category.png", dpi=300)
plt.show()
```

**Operation 2: Profit by Region**

```python
plt.figure(figsize=(10, 6))

region_profit.plot(kind="bar")

plt.title("Profit by Region")
plt.xlabel("Region")
plt.ylabel("Total Profit")
plt.xticks(rotation=0)

plt.tight_layout()
plt.savefig("Visualizations/profit_by_region.png", dpi=300)
plt.show()
```

**Operation 3: Sales by Customer Segment**

```python
plt.figure(figsize=(8, 8))

segment_sales.plot(
    kind="pie",
    autopct="%1.1f%%"
)

plt.title("Sales by Customer Segment")
plt.ylabel("")

plt.tight_layout()
plt.savefig("Visualizations/sales_by_segment.png", dpi=300)
plt.show()
```

**Operation 4: Monthly Sales Trend**

```python
plt.figure(figsize=(14, 6))

monthly_sales.index = monthly_sales.index.astype(str)

monthly_sales.plot(kind="line", marker="o")

plt.title("Monthly Sales Trend")
plt.xlabel("Month")
plt.ylabel("Sales")

plt.xticks(rotation=45)
plt.tight_layout()

plt.savefig("Visualizations/monthly_sales_trend.png", dpi=300)
plt.show()
```

**Operation 5: Profit by Sub-Category**

```python
plt.figure(figsize=(12, 6))

subcategory_profit.plot(kind="bar")

plt.title("Profit by Sub-Category")
plt.xlabel("Sub-Category")
plt.ylabel("Profit")

plt.xticks(rotation=45)
plt.tight_layout()

plt.savefig("Visualizations/profit_by_subcategory.png", dpi=300)
plt.show()
```

**Business Interpretation:**

Visualizations help identify business trends, compare category performance, and understand profitability across different business segments.

### Task 5: Statistical Analysis

Performed statistical analysis on numerical columns to understand data distribution and business performance.

**Numerical Columns:**

- Sales
- Quantity
- Discount
- Profit

**Operation 1: Mean**

```python
print(df[["Sales", "Quantity", "Discount", "Profit"]].mean())
```

**Operation 2: Median**

```python
print(df[["Sales", "Quantity", "Discount", "Profit"]].median())
```

**Operation 3: Mode**

```python
print(df[["Sales", "Quantity", "Discount", "Profit"]].mode().iloc[0])
```

**Operation 4: Variance**

```python
print(df[["Sales", "Quantity", "Discount", "Profit"]].var())
```

**Operation 5: Standard Deviation**

```python
print(df[["Sales", "Quantity", "Discount", "Profit"]].std())
```

**Operation 6: Correlation Analysis**

```python
correlation = df[
    ["Sales", "Quantity", "Discount", "Profit"]
].corr()

print(correlation)

plt.figure(figsize=(8, 6))

sns.heatmap(
    correlation,
    annot=True,
    cmap="coolwarm"
)

plt.title("Correlation Heatmap")
plt.tight_layout()

plt.savefig("Visualizations/correlation_heatmap.png", dpi=300)
plt.show()
```

**Operation 7: Percentiles**

```python
print(df[["Sales", "Quantity", "Discount", "Profit"]].quantile(
    [0.25, 0.50, 0.75, 0.90]
))
```

**Explanation:**

- `mean()`: Calculates average values.
- `median()`: Calculates the middle value.
- `mode()`: Identifies the most frequent value.
- `var()`: Calculates variance.
- `std()`: Calculates standard deviation.
- `corr()`: Calculates correlation between numerical columns.
- `quantile()`: Calculates percentile values.
- `sns.heatmap()`: Visualizes correlation.

**Business Interpretation:**

Statistical analysis helps understand data distribution, variability, relationships between numerical variables, and potential business patterns.

### Task 6: Build an Interactive Power BI Dashboard

Developed an interactive Superstore Sales Dashboard using Microsoft Power BI.

**Dashboard File:** `superstore_dashboard.pbix`

**Dashboard Components:**

**KPI Cards:**

1. Total Sales
2. Total Profit
3. Total Orders
4. Total Quantity
5. Profit Margin %

**DAX Measures:**

```dax
Total Sales =
SUM(Superstore[Sales])
```

```dax
Total Profit =
SUM(Superstore[Profit])
```

```dax
Total Orders =
DISTINCTCOUNT(Superstore[Order ID])
```

```dax
Total Quantity =
SUM(Superstore[Quantity])
```

```dax
Profit Margin % =
DIVIDE([Total Profit], [Total Sales], 0)
```

**Dashboard Charts:**

| Chart | Visualization |
|---|---|
| Sales by Category | Bar Chart |
| Profit by Region | Column Chart |
| Sales by Customer Segment | Donut Chart |
| Monthly Sales Trend | Line Chart |
| Profit by Sub-Category | Bar Chart |
| Sales by Ship Mode | Column Chart |

**Dashboard Slicers:**

- Order Date
- Region
- Category
- Segment
- Ship Mode

**KPI Dashboard Screenshot Values:**

| KPI | Displayed Value |
|---|---:|
| Total Sales | $836.15K |
| Total Profit | $145.45K |
| Total Orders | 2K |
| Total Quantity | 7K |
| Profit Margin | 17% |

**Important Note:** The above KPI values represent the Technology-category filtered dashboard view shown in the screenshot, not the overall totals for the complete dataset.

**Business Interpretation:**

The Power BI dashboard provides an interactive view of sales, profit, orders, quantity, and profit margin. Slicers allow users to analyze performance by date, region, category, customer segment, and shipping method.

### Task 7: Write Executive Summary and Business Recommendations

Prepared an executive summary to communicate the key findings and actionable recommendations from the Superstore Sales Analysis.

**Recommendation 1: Improve Product Profitability**

- Identify low-profit and loss-making sub-categories.
- Review product pricing and discount strategies.
- Focus on products that generate higher profit margins.

**Recommendation 2: Optimize Regional Sales Performance**

- Analyze regional sales and profit performance.
- Identify regions with lower profitability.
- Develop targeted sales strategies to improve regional performance.

**Recommendation 3: Optimize Discounts and Shipping Methods**

- Evaluate the relationship between discounts and profitability.
- Review shipping methods and their contribution to sales.
- Optimize discount levels and shipping strategies to improve profit margins.

**Business Interpretation:**

These recommendations can help improve profitability, strengthen regional performance, and support better operational and pricing decisions.

## 4. Data Analysis Summary

Completed an end-to-end analysis using the Superstore dataset.

**Operations Summary:**

| Analysis | Function / Tool | Purpose |
|---|---|---|
| Dataset Loading | `pd.read_csv()` | Loads dataset |
| Missing Values | `isnull().sum()` | Checks missing values |
| Duplicate Records | `duplicated()` | Identifies duplicates |
| Data Cleaning | `drop_duplicates()` | Removes duplicates |
| Date Conversion | `pd.to_datetime()` | Converts date columns |
| Descriptive Statistics | `describe()` | Summarizes numerical data |
| Group Analysis | `groupby()` | Analyzes business categories |
| Mean | `mean()` | Calculates average |
| Median | `median()` | Calculates middle value |
| Mode | `mode()` | Identifies frequent value |
| Variance | `var()` | Measures data variability |
| Standard Deviation | `std()` | Measures data dispersion |
| Correlation | `corr()` | Analyzes relationships |
| Percentiles | `quantile()` | Calculates percentile values |
| Bar Chart | Matplotlib | Compares business categories |
| Pie Chart | Matplotlib | Shows segment contribution |
| Line Chart | Matplotlib | Displays sales trends |
| Heatmap | Seaborn | Displays correlations |
| Dashboard | Power BI | Interactive business reporting |
| DAX Measures | Power BI | Calculates business KPIs |

### Generated Outputs

| Output | Purpose |
|---|---|
| Cleaned dataset | Prepared data for analysis |
| Capstone analysis notebook | Contains Python analysis |
| EDA visualizations | Displays sales and profit patterns |
| Statistical analysis | Summarizes numerical data |
| Power BI dashboard | Interactive business reporting |
| Executive summary | Communicates key findings |
| Dashboard report | Documents dashboard insights |
| Business recommendations | Suggests actionable improvements |

### Data Processing Steps

1. Selected the Sample Superstore dataset.
2. Loaded the dataset using Pandas.
3. Explored dataset structure and columns.
4. Checked missing values.
5. Checked duplicate records.
6. Cleaned and preprocessed the dataset.
7. Converted date columns into datetime format.
8. Performed exploratory data analysis.
9. Analyzed sales and profit by category.
10. Analyzed profit by region.
11. Analyzed sales by customer segment.
12. Analyzed monthly sales trends.
13. Analyzed profit by sub-category.
14. Created business visualizations.
15. Performed statistical analysis.
16. Calculated mean, median, and mode.
17. Calculated variance and standard deviation.
18. Performed correlation analysis.
19. Calculated percentiles.
20. Built an interactive Power BI dashboard.
21. Created KPI cards and DAX measures.
22. Added dashboard charts and slicers.
23. Prepared an executive summary.
24. Created three actionable business recommendations.
25. Documented the complete project.

## 5. Important Python Functions and Methods

| Function / Method | Description |
|---|---|
| `pd.read_csv()` | Loads CSV dataset |
| `df.head()` | Displays first records |
| `df.shape` | Returns dataset dimensions |
| `df.info()` | Displays dataset information |
| `df.describe()` | Displays descriptive statistics |
| `df.isnull().sum()` | Checks missing values |
| `df.duplicated()` | Identifies duplicate records |
| `df.drop_duplicates()` | Removes duplicate records |
| `pd.to_datetime()` | Converts date columns |
| `groupby()` | Groups data by category |
| `sum()` | Calculates total |
| `mean()` | Calculates average |
| `median()` | Calculates median |
| `mode()` | Calculates mode |
| `var()` | Calculates variance |
| `std()` | Calculates standard deviation |
| `corr()` | Calculates correlation |
| `quantile()` | Calculates percentile |
| `sns.heatmap()` | Creates correlation heatmap |
| `plt.figure()` | Creates chart figure |
| `plt.title()` | Sets chart title |
| `plt.xlabel()` | Sets X-axis label |
| `plt.ylabel()` | Sets Y-axis label |
| `plt.savefig()` | Saves visualization |
| `plt.show()` | Displays chart |

## 6. Git and GitHub Workflow

Used Git and GitHub for version control, project management, and submitting completed internship tasks.

### Step 1: Check Git Status

```bash
git status
```

**Explanation:** Checks modified, untracked, and staged files.

### Step 2: Create Feature Branch

```bash
git checkout -b feature/week-4-day-5
```

**Explanation:** Creates and switches to the Week 4 Day 5 feature branch.

If the branch already exists, use:

```bash
git checkout feature/week-4-day-5
```

### Step 3: Add Project Files

```bash
git add .
```

**Explanation:** Adds all new and modified files to the staging area.

### Step 4: Commit Changes

```bash
git commit -m "feat: capstone-analysis week-4-day-5 complete"
```

**Explanation:** Saves the staged changes with a meaningful commit message.

### Step 5: Push to GitHub

```bash
git push -u origin feature/week-4-day-5
```

**Explanation:** Pushes the feature branch to the remote GitHub repository.

### Step 6: Create Pull Request

1. Open your GitHub repository.
2. Select Pull Requests.
3. Click New Pull Request.
4. Select base branch: `main`.
5. Select compare branch: `feature/week-4-day-5`.
6. Click Create Pull Request.
7. Add the PR title and description.
8. Submit the Pull Request for review.

## 7. Pull Request Details

**PR Title:**

Week 4 Day 5 - Data Analysis Capstone Project

**PR Description:**

### Overview

Completed Week 4 Day 5 Data Analysis Capstone Project using Python, statistical analysis, and Microsoft Power BI.

Performed end-to-end Superstore Sales Analysis to understand sales performance, profitability, customer segments, and regional trends.

### Tasks Completed

- Selected and explored the Sample Superstore dataset.
- Performed data cleaning and preprocessing.
- Checked missing values and duplicate records.
- Performed exploratory data analysis.
- Analyzed sales and profit by category.
- Analyzed regional profitability.
- Analyzed customer segment performance.
- Evaluated monthly sales trends.
- Analyzed profit by sub-category.
- Performed statistical analysis.
- Calculated mean, median, mode, variance, and standard deviation.
- Performed correlation analysis.
- Calculated percentiles.
- Created data visualizations using Matplotlib and Seaborn.
- Built an interactive Power BI dashboard.
- Created KPI cards and DAX measures.
- Added charts and interactive slicers.
- Prepared an executive summary.
- Documented three actionable business recommendations.
- Used Git and GitHub for version control.

### Deliverables

- `README.md`
- `executive_summary.md`
- `dashboard_report.md`
- `capstone_analysis.ipynb`
- `Sample - Superstore.csv`
- `superstore_dashboard.pbix`

### Learning Outcome

Learned how to perform an end-to-end data analysis project using Python and Power BI.

Practiced data cleaning, exploratory data analysis, statistical analysis, data visualization, and dashboard development.

Also learned how to identify business insights and communicate actionable recommendations through an executive summary.

Improved practical understanding of business analytics, data-driven decision-making, and project documentation.

**Status:** Ready for Review

## 8. Project Folder Structure

```text
week4/
│
└── day5/
    │
    ├── README.md
    │
    ├── executive_summary.md
    │
    ├── dashboard_report.md
    │
    ├── dataset/
    │   └── Sample - Superstore.csv
    │
    ├── Analysis/
    │   └── capstone_analysis.ipynb
    │
    └── dashboard/
        └── superstore_dashboard.pbix
```

**Note:** Save the dataset, analysis notebook, executive summary, dashboard report, and Power BI file in their respective folders. The file paths used in the notebook should match this folder structure.

## 9. Conclusion

This project helped me understand and apply the complete data analysis workflow using the Sample Superstore dataset.

I learned how to clean and preprocess data, perform exploratory data analysis, analyze business performance, and create meaningful visualizations using Python.

I also practiced statistical analysis using Pandas, NumPy, Matplotlib, and Seaborn.

Additionally, I developed an interactive Power BI dashboard with KPI cards, charts, DAX measures, and slicers to analyze business performance.

Finally, I prepared an executive summary and three actionable recommendations to support business decision-making.

These practical exercises improved my understanding of data analytics, business intelligence, statistical analysis, dashboard development, and data-driven decision-making.

**Week 4 Day 5: Data Analysis Capstone Project – Completed.**