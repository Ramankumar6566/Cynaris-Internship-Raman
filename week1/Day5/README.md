 # Week 1 - Day 5: Pandas Data Analysis and Data Cleaning

## Project Overview

This project focuses on data analysis and data cleaning using Python Pandas. It covers loading CSV files into a Pandas DataFrame, inspecting datasets, filtering rows, selecting columns, handling missing values, grouping data, performing aggregation operations, and exporting cleaned data into a CSV file.

**Learning Platform:** Cynaris Learning  
**Week:** 1  
**Day:** 5  
**Topic:** Pandas Data Analysis and Data Cleaning  
**Library:** Pandas  
**Dataset:** Sales Data

## 1. Learning Objectives

- Understand Pandas and DataFrame operations.
- Load CSV files into Pandas DataFrames.
- Inspect datasets using head(), info(), describe(), and value_counts().
- Filter rows based on specific conditions.
- Select single and multiple columns.
- Identify and handle missing values.
- Group data using groupby().
- Perform aggregation using sum(), mean(), max(), min(), and count().
- Export cleaned data into CSV format.
- Learn Git and GitHub workflow.

## 2. Dataset Information

**Dataset Name:** Sales Data

**File Name:** `sales_data.csv`

**Total Records:** 100  
**Total Columns:** 5

### Dataset Structure

| Column Name | Data Type | Description |
|---|---|---|
| sale_id | INT | Unique ID for each sale |
| salesperson | VARCHAR | Name of the salesperson |
| region | VARCHAR | Sales region |
| sales_amount | INT | Total sales amount |
| sale_date | DATE | Date of sale |

**Regions:** North, South, East, West.

## 3. Pandas Operations and Explanations

### Task 1: Load CSV into Pandas DataFrame

Loaded the sales dataset using Pandas read_csv() function.

**Code:**

```python
import pandas as pd

df = pd.read_csv("sales_data.csv")

print(df)
```

**Explanation:**

- import pandas as pd: Imports the Pandas library.
- read_csv(): Reads data from a CSV file.
- df: Stores the dataset in a DataFrame.

### Task 2: Inspect the Dataset

Used different Pandas functions to understand the dataset structure and contents.

**Operation 1: Display first 5 rows**

```python
df.head()
```

Explanation: Displays the first five records of the dataset.

**Operation 2: Check dataset information**

```python
df.info()
```

Explanation: Displays column names, data types, non-null values, and memory usage.

**Operation 3: Generate statistical summary**

```python
df.describe()
```

Explanation: Provides statistical information such as count, mean, standard deviation, minimum, and maximum values.

**Operation 4: Count unique values in each region**

```python
df["region"].value_counts()
```

Explanation: Counts the number of sales records in each region.

### Task 3: Filter Rows and Select Columns

**Query 1: Filter sales greater than 50,000**

```python
df[df["sales_amount"] > 50000]
```

Explanation: Displays sales records where the sales amount is greater than 50,000.

**Query 2: Filter sales by region**

```python
df[df["region"] == "North"]
```

Explanation: Displays only sales records belonging to the North region.

**Query 3: Select specific columns**

```python
df[["salesperson", "region", "sales_amount"]]
```

Explanation: Retrieves only salesperson, region, and sales_amount columns.

**Query 4: Filter multiple conditions**

```python
df[
    (df["region"] == "South") &
    (df["sales_amount"] > 40000)
]
```

Explanation: Displays South region sales records where the sales amount is greater than 40,000.

### Task 4: Handle Missing Values

**Query 1: Check missing values**

```python
df.isnull().sum()
```

Explanation: Counts missing values in each column.

**Query 2: Remove rows with missing values**

```python
df.dropna()
```

Explanation: Removes rows containing missing values.

**Query 3: Replace missing sales values with average**

```python
df["sales_amount"] = df["sales_amount"].fillna(
    df["sales_amount"].mean()
)
```

Explanation: Replaces missing sales_amount values with the average sales amount.

### Task 5: Group By and Aggregate

Performed region-wise sales analysis using GroupBy and aggregation functions.

**Query 1: Calculate total sales by region**

```python
df.groupby("region")["sales_amount"].sum()
```

Explanation: Calculates total sales for each region.

**Query 2: Calculate average sales by region**

```python
df.groupby("region")["sales_amount"].mean()
```

Explanation: Calculates average sales for each region.

**Query 3: Calculate maximum sales by region**

```python
df.groupby("region")["sales_amount"].max()
```

Explanation: Finds the highest sales amount in each region.

**Query 4: Calculate minimum sales by region**

```python
df.groupby("region")["sales_amount"].min()
```

Explanation: Finds the lowest sales amount in each region.

**Query 5: Perform multiple aggregations**

```python
df.groupby("region")["sales_amount"].agg(
    ["sum", "mean", "max", "min", "count"]
)
```

Explanation: Calculates the following metrics for each region:

- Total sales using sum().
- Average sales using mean().
- Maximum sales using max().
- Minimum sales using min().
- Total number of records using count().

### Task 6: Export Cleaned Data to CSV

Removed duplicate records and exported the cleaned dataset into a new CSV file.

**Step 1: Remove duplicate records**

```python
df = df.drop_duplicates()
```

Explanation: Removes duplicate rows from the dataset.

**Step 2: Export cleaned dataset**

```python
df.to_csv("cleaned_sales_data.csv", index=False)
```

Explanation: Exports the cleaned DataFrame into a CSV file. The index=False parameter prevents Pandas from adding an extra index column.

**Step 3: Verify exported CSV file**

```python
cleaned_df = pd.read_csv("cleaned_sales_data.csv")

print(cleaned_df.head())

print(cleaned_df.shape)
```

Explanation: Reads the exported CSV file again and checks the first five records and dataset dimensions.

## 4. CSV Export

The cleaned sales dataset was exported into CSV format using Pandas.

**Input CSV File:** `sales_data.csv`

**Output CSV File:** `cleaned_sales_data.csv`

### CSV Export Steps

1. Load the sales_data.csv file using Pandas.
2. Inspect the dataset using Pandas functions.
3. Identify and handle missing values.
4. Remove duplicate records.
5. Export the cleaned DataFrame using to_csv().
6. Save the output as cleaned_sales_data.csv.
7. Read the exported CSV file to verify the results.

## 5. Git and GitHub Workflow

### Step 1: Check Git Status

```bash
git status
```

### Step 2: Create Feature Branch

```bash
git checkout -b feature/week-1-day-5
```

### Step 3: Add Project Files

```bash
git add .
```

### Step 4: Commit Changes

```bash
git commit -m "feat: pandas-data-analysis week-1-day-5 complete"
```

### Step 5: Push to GitHub

```bash
git push origin feature/week-1-day-5
```

### Step 6: Create Pull Request

1. Open your GitHub repository.
2. Select Pull Requests.
3. Click New Pull Request.
4. Select the base branch: main.
5. Select the compare branch: feature/week-1-day-5.
6. Click Create Pull Request.
7. Add the PR title and description.

## 6. Pull Request Details

**PR Title:**

Week 1 Day 5 - Pandas Data Analysis and Data Cleaning

**PR Description:**

### Overview

Completed Week 1 Day 5 Pandas Data Analysis and Data Cleaning practical tasks using Python Pandas.

### Tasks Completed

- Loaded the sales dataset from CSV into a Pandas DataFrame.
- Inspected the dataset using head(), info(), describe(), and value_counts().
- Practiced filtering rows and selecting specific columns.
- Identified and handled missing values.
- Performed region-wise sales analysis using GroupBy.
- Applied aggregation functions such as sum(), mean(), max(), min(), and count().
- Removed duplicate records.
- Exported cleaned data into CSV format.
- Verified the exported dataset.

### Deliverables

- sales_data.csv
- cleaned_sales_data.csv
- day5_pandas.ipynb
- README.md

### Learning Outcome

Learned how to load, inspect, filter, clean, group, and analyze datasets using Python Pandas. Also practiced exporting cleaned datasets into CSV format and managing project files using Git and GitHub.

**Status:** Ready for Review

## 7. Project Folder Structure

```text
week1/
│
├── sales_data.csv
├── cleaned_sales_data.csv
├── day5_pandas.ipynb
└── README.md
```

## 8. Conclusion

This project helped me understand practical data analysis and data cleaning using Python Pandas. I learned how to load CSV files, inspect datasets, filter records, select columns, handle missing values, perform GroupBy and aggregation operations, and export cleaned datasets into CSV format.

I also practiced Git and GitHub workflow for version control and project submission.

**Week 1 Day 5: Pandas Data Analysis and Data Cleaning – Completed.**