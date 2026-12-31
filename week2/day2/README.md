# Week 2 - Day 2: Pandas Data Manipulation and Data Analysis

## Project Overview

This project focuses on data manipulation and data analysis using Python Pandas. It covers merging multiple DataFrames using different join types, creating pivot tables to summarize sales data, reshaping datasets from wide format to long format using `pd.melt()`, and performing multiple operations using method chaining.

The project uses Sales Data and Delivery Data to understand how multiple datasets can be combined, analyzed, summarized, and transformed through different Pandas operations.

**Learning Platform:** Cynaris Learning  
**Week:** 2  
**Day:** 2  
**Topic:** Pandas Data Manipulation and Data Analysis  
**Library:** Pandas  
**Datasets:** Sales Data and Delivery Data

## 1. Learning Objectives

- Understand advanced data manipulation using Pandas.
- Learn how to merge two DataFrames using `pd.merge()`.
- Understand Inner Join, Left Join, Right Join, Outer Join, and Cross Join.
- Combine Sales Data and Delivery Data using common columns.
- Compare the results of different join types.
- Create pivot tables using `pd.pivot_table()`.
- Summarize sales by region and product.
- Reshape wide-format data into long-format data using `pd.melt()`.
- Understand the difference between wide and long data formats.
- Chain multiple Pandas operations using method chaining.
- Perform filtering, sorting, grouping, and aggregation.
- Calculate profit margin using Pandas.
- Export processed DataFrames into CSV files.
- Learn Git and GitHub workflow.

## 2. Dataset Information

### Dataset 1: Sales Data

**Dataset Name:** Sales Data

**File Name:** `sales_data.csv`

**DataFrame Variable:** `db`

**Dataset Columns:**

| Column Name | Data Type | Description |
|---|---|---|
| Order_ID | INTEGER | Unique order identification |
| Customer_ID | INTEGER | Unique customer identification |
| Order_Date | DATE | Date of the order |
| Product | VARCHAR | Name of the product |
| Category | VARCHAR | Product category |
| Quantity | INTEGER | Number of products ordered |
| Unit_Price | FLOAT | Price of one unit |
| Discount_Percent | FLOAT | Discount percentage |
| Sales_Amount | FLOAT | Total sales amount |
| Cost | FLOAT | Total product cost |
| Profit | FLOAT | Profit earned |
| Payment_Mode | VARCHAR | Payment method |
| Order_Status | VARCHAR | Current order status |

### Dataset 2: Delivery Data

**Dataset Name:** Delivery Data

**File Name:** `delivery_data.csv`

**DataFrame Variable:** `df`

**Dataset Columns:**

| Column Name | Data Type | Description |
|---|---|---|
| Delivery_ID | INTEGER | Unique delivery identification |
| Order_ID | INTEGER | Order identification |
| Customer_ID | INTEGER | Customer identification |
| Dispatch_Date | DATE | Date when the order was dispatched |
| Expected_Delivery_Date | DATE | Expected delivery date |
| Actual_Delivery_Date | DATE | Actual delivery date |
| Delivery_Status | VARCHAR | Current delivery status |
| Delivery_Partner | VARCHAR | Delivery company or partner |
| Shipping_Cost | FLOAT | Delivery shipping cost |
| Delivery_City | VARCHAR | Delivery city |
| Delivery_State | VARCHAR | Delivery state |

**Note:** The Sales dataset does not contain a Region column. Therefore, `Delivery_State` is used as a regional grouping field for the pivot table analysis.

## 3. Data Manipulation Operations and Explanations

### Task 1: Import Libraries and Load Datasets

Loaded the Sales Data and Delivery Data using Pandas and explored their structure.

**Code:**

```python
import pandas as pd

# Load Sales dataset
db = pd.read_csv("sales_data.csv")

# Load Delivery dataset
df = pd.read_csv("delivery_data.csv")

# Display first five rows
print(db.head())
print(df.head())

# Check dataset information
print(db.info())
print(df.info())

# Check dataset shapes
print("Sales Data Shape:", db.shape)
print("Delivery Data Shape:", df.shape)
```

**Explanation:**

- `import pandas as pd`: Imports the Pandas library.
- `pd.read_csv()`: Loads CSV files into DataFrames.
- `head()`: Displays the first five records.
- `info()`: Displays column names, data types, and non-null values.
- `shape`: Returns the number of rows and columns.

### Task 2: Merge Two DataFrames Using pd.merge() with All Join Types

Merged Sales Data and Delivery Data using the `pd.merge()` function.

The common columns used for merging are `Order_ID` and `Customer_ID`.

**Operation 1: Inner Join**

Inner Join returns only matching records from both DataFrames.

**Code:**

```python
inner_merge = pd.merge(
    db,
    df,
    on=["Order_ID", "Customer_ID"],
    how="inner"
)

print(inner_merge.head())
print("Inner Join Shape:", inner_merge.shape)
```

**Explanation:**

- `pd.merge()`: Combines two DataFrames.
- `on`: Specifies the common columns.
- `how="inner"`: Returns only matching records from both DataFrames.

**Operation 2: Left Join**

Left Join returns all records from the left DataFrame and matching records from the right DataFrame.

**Code:**

```python
left_merge = pd.merge(
    db,
    df,
    on=["Order_ID", "Customer_ID"],
    how="left"
)

print(left_merge.head())
print("Left Join Shape:", left_merge.shape)
```

**Explanation:**

- `how="left"`: Keeps all records from the Sales DataFrame.
- Matching delivery information is added from the Delivery DataFrame.
- Non-matching delivery information appears as `NaN`.

**Operation 3: Right Join**

Right Join returns all records from the right DataFrame and matching records from the left DataFrame.

**Code:**

```python
right_merge = pd.merge(
    db,
    df,
    on=["Order_ID", "Customer_ID"],
    how="right"
)

print(right_merge.head())
print("Right Join Shape:", right_merge.shape)
```

**Explanation:**

- `how="right"`: Keeps all records from the Delivery DataFrame.
- Matching sales information is added from the Sales DataFrame.
- Non-matching sales information appears as `NaN`.

**Operation 4: Outer Join**

Outer Join returns all records from both DataFrames, including matching and non-matching records.

**Code:**

```python
outer_merge = pd.merge(
    db,
    df,
    on=["Order_ID", "Customer_ID"],
    how="outer"
)

print(outer_merge.head())
print("Outer Join Shape:", outer_merge.shape)
```

**Explanation:**

- `how="outer"`: Returns all records from both DataFrames.
- Matching records are combined.
- Missing matching values are represented by `NaN`.

**Operation 5: Cross Join**

Cross Join creates every possible combination of rows from both DataFrames.

**Code:**

```python
cross_merge = pd.merge(
    db,
    df,
    how="cross"
)

print(cross_merge.head())
print("Cross Join Shape:", cross_merge.shape)
```

**Explanation:**

- `how="cross"`: Creates a Cartesian product.
- Every row from the first DataFrame is combined with every row from the second DataFrame.
- It does not require common join columns.

**Operation 6: Compare All Join Types**

```python
print("Inner Join:", inner_merge.shape)
print("Left Join:", left_merge.shape)
print("Right Join:", right_merge.shape)
print("Outer Join:", outer_merge.shape)
print("Cross Join:", cross_merge.shape)
```

**Explanation:**

- `shape`: Returns the number of rows and columns.
- Comparing shapes helps understand the output of different join operations.

**Join Types Summary:**

| Join Type | Description |
|---|---|
| Inner Join | Returns matching records only |
| Left Join | Returns all left records and matching right records |
| Right Join | Returns all right records and matching left records |
| Outer Join | Returns all records from both DataFrames |
| Cross Join | Returns every possible combination |

**Result:** Both datasets contain 100 matching Order_ID and Customer_ID combinations. Therefore, Inner, Left, Right, and Outer Joins return 100 rows each. Cross Join returns 10,000 rows.

### Task 3: Create a Pivot Table Summarising Sales by Region and Product

Created a pivot table to summarize total sales across different products and delivery states.

Since the Sales dataset does not contain a Region column, `Delivery_State` was used as the regional grouping field.

**Operation 1: Merge Sales and Delivery Data**

```python
merged_data = pd.merge(
    db,
    df,
    on=["Order_ID", "Customer_ID"],
    how="inner"
)

print(merged_data.head())
print("Merged Data Shape:", merged_data.shape)
```

**Explanation:**

- `pd.merge()`: Combines Sales and Delivery datasets.
- `on`: Specifies common columns.
- `how="inner"`: Keeps matching records from both datasets.
- `merged_data`: Stores the combined DataFrame.

**Operation 2: Create Pivot Table**

```python
sales_pivot = pd.pivot_table(
    merged_data,
    values="Sales_Amount",
    index="Delivery_State",
    columns="Product",
    aggfunc="sum",
    fill_value=0,
    margins=True,
    margins_name="Grand Total"
)

print(sales_pivot)
```

**Explanation:**

- `pd.pivot_table()`: Creates a summarized table.
- `values="Sales_Amount"`: Selects the sales amount for calculation.
- `index="Delivery_State"`: Groups data by delivery state.
- `columns="Product"`: Displays products as columns.
- `aggfunc="sum"`: Calculates total sales.
- `fill_value=0`: Replaces missing values with zero.
- `margins=True`: Adds row and column totals.
- `margins_name`: Sets the total label.

**Operation 3: Export Pivot Table to CSV**

```python
sales_pivot.to_csv("sales_pivot_table.csv")

print("Pivot table exported successfully!")
```

**Explanation:**

- `to_csv()`: Exports the pivot table into a CSV file.
- The generated file can be used for further analysis.

### Task 4: Reshape Wide Data to Long Format Using pd.melt()

Used `pd.melt()` to convert Sales Data from wide format into long format.

**Operation 1: Convert Wide Format into Long Format**

```python
sales_long = pd.melt(
    db,
    id_vars=["Order_ID", "Customer_ID", "Product"],
    value_vars=["Sales_Amount", "Cost", "Profit"],
    var_name="Metric",
    value_name="Amount"
)

print(sales_long.head(10))
print("Melted Data Shape:", sales_long.shape)
```

**Explanation:**

- `pd.melt()`: Converts wide-format data into long-format data.
- `id_vars`: Keeps the selected identification columns unchanged.
- `value_vars`: Selects the columns to reshape.
- `var_name`: Creates a new column named `Metric`.
- `value_name`: Creates a new column named `Amount`.

**Operation 2: Check Melted Data**

```python
print(sales_long.info())

print(sales_long["Metric"].value_counts())

print(sales_long.head())
```

**Explanation:**

- `info()`: Checks the structure of the reshaped DataFrame.
- `value_counts()`: Counts records for each metric.
- `head()`: Displays the first five records.

**Expected Shape:** `(300, 5)` when the original Sales dataset contains 100 records and three value columns are melted.

**Operation 3: Export Long Format Data**

```python
sales_long.to_csv(
    "sales_long_format.csv",
    index=False
)

print("Long format data exported successfully!")
```

**Explanation:**

- `to_csv()`: Saves the reshaped data into a CSV file.
- `index=False`: Prevents the DataFrame index from being exported as a separate column.

### Task 5: Chain Multiple Pandas Operations Using Method Chaining

Method chaining allows multiple Pandas operations to be performed in a single readable sequence.

**Operation 1: Clean Data Using Method Chaining**

```python
cleaned_data = (
    merged_data
    .dropna()
    .drop_duplicates()
    .reset_index(drop=True)
)

print(cleaned_data.head())
print("Cleaned Data Shape:", cleaned_data.shape)
```

**Explanation:**

- `dropna()`: Removes rows containing missing values.
- `drop_duplicates()`: Removes duplicate records.
- `reset_index(drop=True)`: Resets the DataFrame index.
- Multiple operations are performed in one sequence.

**Operation 2: Filter and Sort Data**

```python
result = (
    merged_data
    .query(
        "Order_Status == 'Delivered' and Delivery_Status == 'Delivered'"
    )
    .sort_values(
        "Sales_Amount",
        ascending=False
    )
    .reset_index(drop=True)
)

print(result.head(10))
```

**Explanation:**

- `query()`: Filters records based on conditions.
- `sort_values()`: Sorts records by sales amount.
- `ascending=False`: Sorts values in descending order.
- `reset_index()`: Resets the DataFrame index.

**Operation 3: Calculate Profit Margin**

```python
profit_analysis = (
    merged_data
    .assign(
        Profit_Margin=lambda x: (
            x["Profit"] / x["Sales_Amount"] * 100
        ).round(2)
    )
    .sort_values(
        "Profit_Margin",
        ascending=False
    )
    .reset_index(drop=True)
)

print(profit_analysis.head(10))
```

**Explanation:**

- `assign()`: Creates a new column.
- `lambda`: Defines an anonymous function.
- `Profit_Margin`: Calculates profit as a percentage of sales.
- `round(2)`: Rounds the result to two decimal places.
- `sort_values()`: Sorts records by profit margin.

**Operation 4: Product-wise Sales and Profit Analysis**

```python
product_analysis = (
    merged_data
    .groupby("Product")
    .agg(
        Total_Sales=("Sales_Amount", "sum"),
        Total_Profit=("Profit", "sum"),
        Total_Quantity=("Quantity", "sum")
    )
    .sort_values(
        "Total_Sales",
        ascending=False
    )
    .reset_index()
)

print(product_analysis)
```

**Explanation:**

- `groupby()`: Groups records by product.
- `agg()`: Performs multiple aggregation operations.
- `sum`: Calculates total sales, profit, and quantity.
- `sort_values()`: Sorts products by total sales.
- `reset_index()`: Converts the grouped index back into a column.

**Operation 5: Select Required Columns and Display Top 10 Records**

```python
final_data = (
    merged_data
    .loc[:, [
        "Order_ID",
        "Customer_ID",
        "Product",
        "Sales_Amount",
        "Profit",
        "Delivery_State",
        "Delivery_Status"
    ]]
    .sort_values(
        "Sales_Amount",
        ascending=False
    )
    .head(10)
    .reset_index(drop=True)
)

print(final_data)
```

**Explanation:**

- `loc[]`: Selects specific rows and columns.
- `sort_values()`: Sorts records by sales amount.
- `head(10)`: Displays the top 10 records.
- `reset_index()`: Resets the index.

**Operation 6: Export Final Analysis**

```python
final_data.to_csv(
    "method_chaining_result.csv",
    index=False
)

print("Method chaining result exported successfully!")
```

**Explanation:**

- `to_csv()`: Exports the final DataFrame.
- `index=False`: Prevents the index from being saved as a separate column.

## 4. Data Manipulation and Analysis Summary

Completed different Pandas data manipulation and analysis operations using Sales and Delivery datasets.

**Operations Summary:**

| Operation | Function | Purpose |
|---|---|---|
| Data Loading | `pd.read_csv()` | Loads CSV datasets |
| Inner Join | `pd.merge(how="inner")` | Finds matching records |
| Left Join | `pd.merge(how="left")` | Keeps all left records |
| Right Join | `pd.merge(how="right")` | Keeps all right records |
| Outer Join | `pd.merge(how="outer")` | Keeps all records |
| Cross Join | `pd.merge(how="cross")` | Creates all combinations |
| Pivot Table | `pd.pivot_table()` | Summarizes sales |
| Reshaping | `pd.melt()` | Converts wide data into long data |
| Method Chaining | Multiple Pandas methods | Performs sequential operations |
| Export | `to_csv()` | Saves results into CSV files |

### Generated Output Files

| Output File | Purpose |
|---|---|
| `sales_pivot_table.csv` | Stores summarized sales by state and product |
| `sales_long_format.csv` | Stores reshaped long-format data |
| `method_chaining_result.csv` | Stores the final filtered and sorted data |

### Data Processing Steps

1. Load Sales and Delivery datasets.
2. Inspect the DataFrames and their structures.
3. Merge both datasets using different join types.
4. Create a pivot table to summarize sales.
5. Reshape sales data using `pd.melt()`.
6. Apply multiple operations using method chaining.
7. Export the processed results into CSV files.

## 5. Important Pandas Functions and Methods

| Function / Method | Description |
|---|---|
| `pd.read_csv()` | Reads CSV files |
| `pd.merge()` | Merges two DataFrames |
| `pd.pivot_table()` | Creates pivot tables |
| `pd.melt()` | Converts wide data into long format |
| `head()` | Displays first five records |
| `info()` | Displays DataFrame information |
| `shape` | Returns rows and columns |
| `dropna()` | Removes missing values |
| `drop_duplicates()` | Removes duplicate records |
| `reset_index()` | Resets the DataFrame index |
| `query()` | Filters records using conditions |
| `sort_values()` | Sorts DataFrame values |
| `assign()` | Creates new columns |
| `groupby()` | Groups records |
| `agg()` | Performs aggregation |
| `loc[]` | Selects rows and columns |
| `to_csv()` | Exports DataFrame to CSV |

## 6. Git and GitHub Workflow

Used Git and GitHub for version control, project management, and submitting the completed internship tasks.

### Step 1: Check Git Status

```bash
git status
```

**Explanation:** Checks modified, untracked, and staged files in the repository.

### Step 2: Create Feature Branch

```bash
git checkout -b feature/week-2-day-2
```

**Explanation:** Creates a new feature branch for Week 2 Day 2 tasks and switches to it.

### Step 3: Add Project Files

```bash
git add .
```

**Explanation:** Adds all new and modified project files to the staging area.

### Step 4: Commit Changes

```bash
git commit -m "feat: pandas-data-analysis week-2-day-2 complete"
```

**Explanation:** Saves the staged changes with a meaningful commit message.

### Step 5: Push to GitHub

```bash
git push -u origin feature/week-2-day-2
```

**Explanation:** Pushes the feature branch and its commits to the remote GitHub repository.

### Step 6: Create Pull Request

1. Open your GitHub repository.
2. Select Pull Requests.
3. Click New Pull Request.
4. Select the base branch: `main`.
5. Select the compare branch: `feature/week-2-day-2`.
6. Click Create Pull Request.
7. Add the PR title and description.
8. Submit the Pull Request for review.

## 7. Pull Request Details

**PR Title:**

Week 2 Day 2 - Pandas Data Manipulation and Data Analysis

**PR Description:**

### Overview

Completed Week 2 Day 2 Pandas Data Manipulation and Data Analysis practical tasks using Python Pandas with Sales Data and Delivery Data.

### Tasks Completed

- Loaded and explored Sales and Delivery datasets using Pandas.
- Merged two DataFrames using `pd.merge()`.
- Practiced Inner Join, Left Join, Right Join, Outer Join, and Cross Join.
- Compared the output of different join types.
- Created a pivot table summarizing sales by state and product.
- Reshaped Sales Data from wide format into long format using `pd.melt()`.
- Practiced data cleaning using method chaining.
- Filtered and sorted records using Pandas.
- Calculated profit margin using `assign()`.
- Performed product-wise sales and profit analysis using `groupby()` and `agg()`.
- Exported processed results into CSV files.
- Used Git and GitHub for version control and project submission.

### Deliverables

- `sales_data.csv`
- `delivery_data.csv`
- `README.md`
- Jupyter Notebook containing Pandas operations
- `sales_pivot_table.csv`
- `sales_long_format.csv`
- `method_chaining_result.csv`

### Learning Outcome

Learned how to merge multiple DataFrames using different join types, create pivot tables, reshape data using `pd.melt()`, and perform advanced data manipulation using method chaining.

Also improved practical understanding of combining datasets, summarizing sales information, filtering records, performing aggregations, and exporting processed data using Pandas.

**Status:** Ready for Review

## 8. Project Folder Structure

```text
week2/
│
├── Day1/
│   ├── README.md
│   ├── coffee_sales.csv
│   ├── data_visualisation.ipynb
│   └── Coffee_Sales_Charts/
│       ├── line_chart.png
│       ├── bar_chart.png
│       ├── scatter_chart.png
│       ├── histogram.png
│       └── boxplot.png
│
└── Day2/
    │
    ├── README.md
    ├── sales_data.csv
    ├── delivery_data.csv
    ├── pandas_data_manipulation.ipynb
    ├── sales_pivot_table.csv
    ├── sales_long_format.csv
    └── method_chaining_result.csv
```

## 9. Conclusion

This project helped me understand practical data manipulation and data analysis using Python Pandas. I learned how to combine Sales and Delivery datasets using different join types, create pivot tables to summarize sales information, reshape datasets using `pd.melt()`, and perform multiple operations using method chaining.

I also practiced filtering, sorting, grouping, aggregation, calculating profit margins, and exporting processed data into CSV files.

These operations improved my understanding of handling real-world datasets and preparing structured data for further analysis.

**Week 2 Day 2: Pandas Data Manipulation and Data Analysis – Completed.**s