# Week 2 - Day 3: Amazon Product Data Analysis – Exploratory Data Analysis (EDA)

## Project Overview

This project focuses on Exploratory Data Analysis (EDA) using Python Pandas, Matplotlib, and Seaborn. It covers loading and profiling the Amazon dataset, understanding data types, identifying missing values and duplicate records, visualizing numerical distributions, identifying correlations using heatmaps, documenting five business insights with supporting charts, and creating a summary statistics table.

The project uses Amazon Product Data to understand product categories, pricing patterns, discount percentages, customer ratings, and customer reviews through different Pandas operations and data visualization techniques.

**Learning Platform:** Cynaris Learning  
**Week:** 2  
**Day:** 3  
**Topic:** Exploratory Data Analysis (EDA)  
**Libraries:** Pandas, Matplotlib, Seaborn, NumPy  
**Dataset:** Amazon Product Data

## 1. Learning Objectives

- Understand Exploratory Data Analysis using Python.
- Learn how to load datasets using `pd.read_csv()`.
- Understand dataset structure, rows, and columns.
- Check data types using `dtypes` and `info()`.
- Identify missing values using `isnull()`.
- Identify duplicate records using `duplicated()`.
- Understand numerical and categorical variables.
- Visualize distributions of all numeric columns.
- Create histograms, KDE plots, and boxplots.
- Calculate skewness of numerical columns.
- Identify correlations using a correlation matrix.
- Visualize correlations using Seaborn heatmaps.
- Document five business insights with supporting charts.
- Analyze product categories and pricing patterns.
- Compare actual prices and discounted prices.
- Analyze customer ratings and highly rated products.
- Analyze category-wise average discounts.
- Create a summary statistics table.
- Calculate mean, median, mode, standard deviation, variance, and quartiles.
- Export summary statistics into CSV files.
- Learn Git and GitHub workflow.

## 2. Dataset Information

### Dataset: Amazon Product Data

**Dataset Name:** Amazon

**File Name:** `amazon.csv`

**DataFrame Variable:** `db`

**Dataset Columns:**

| Column Name | Data Type | Description |
|---|---|---|
| product_id | VARCHAR | Unique product identifier |
| product_name | VARCHAR | Name of the product |
| category | VARCHAR | Product category |
| discounted_price | FLOAT | Product price after discount |
| actual_price | FLOAT | Original product price |
| discount_percentage | FLOAT | Discount percentage |
| rating | FLOAT | Customer product rating |
| rating_count | INTEGER | Number of customer ratings |
| about_product | VARCHAR | Product description |
| user_id | VARCHAR | Customer identifier |
| user_name | VARCHAR | Customer name |
| review_id | VARCHAR | Unique review identifier |
| review_title | VARCHAR | Customer review title |
| review_content | VARCHAR | Customer review content |
| img_link | VARCHAR | Product image URL |
| product_link | VARCHAR | Amazon product URL |

**Note:** The original dataset contains price, discount, and rating-count columns that may be stored as strings. These columns are converted into appropriate numerical data types during data cleaning.

## 3. Data Analysis Operations and Explanations

### Task 1: Import Libraries and Load Dataset

Imported the required Python libraries and loaded the Amazon dataset using Pandas.

**Code:**

```python
import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
import seaborn as sns

# Set visualization style
sns.set_style("whitegrid")

# Load Amazon dataset
db = pd.read_csv("amazon.csv")

# Display first five records
print(db.head())

# Display last five records
print(db.tail())

# Check dataset information
db.info()

# Check dataset shape
print("Dataset Shape:", db.shape)
```

**Explanation:**

- `import pandas as pd`: Imports the Pandas library.
- `import numpy as np`: Imports NumPy for numerical operations.
- `import matplotlib.pyplot as plt`: Imports Matplotlib for data visualization.
- `import seaborn as sns`: Imports Seaborn for statistical visualization.
- `pd.read_csv()`: Loads the CSV dataset into a DataFrame.
- `head()`: Displays the first five records.
- `tail()`: Displays the last five records.
- `info()`: Displays column names, data types, and non-null values.
- `shape`: Returns the number of rows and columns.
- `sns.set_style()`: Sets the visualization background style.

### Task 2: Load and Profile Dataset (Shape, Dtypes, Null Counts, Duplicates)

Performed initial dataset profiling to understand the structure and quality of the Amazon dataset.

**Operation 1: Check Dataset Shape**

```python
print("Total Rows:", db.shape[0])
print("Total Columns:", db.shape[1])
print("Dataset Shape:", db.shape)
```

**Explanation:**

- `shape[0]`: Returns the total number of rows.
- `shape[1]`: Returns the total number of columns.
- `shape`: Returns the complete dataset dimensions.

**Operation 2: Check Data Types**

```python
print(db.dtypes)
```

**Explanation:**

- `dtypes`: Displays the data type of each column.
- Helps identify numerical and categorical columns.

**Operation 3: Check Missing Values**

```python
print(db.isnull().sum())
```

**Explanation:**

- `isnull()`: Identifies missing values.
- `sum()`: Calculates the total missing values in each column.

**Operation 4: Calculate Total Missing Values**

```python
print("Total Null Values:", db.isnull().sum().sum())
```

**Explanation:**

- Calculates the total number of missing values across the complete dataset.

**Operation 5: Check Duplicate Records**

```python
print("Total Duplicate Rows:", db.duplicated().sum())
```

**Explanation:**

- `duplicated()`: Identifies duplicate rows.
- `sum()`: Counts the total duplicate records.

**Operation 6: Generate Statistical Overview**

```python
print(db.describe(include="all"))
```

**Explanation:**

- `describe()`: Generates descriptive statistics.
- `include="all"`: Includes both numerical and categorical columns.

**Operation 7: Create Dataset Profile Summary**

```python
profile = pd.DataFrame({
    "Data Type": db.dtypes,
    "Null Values": db.isnull().sum(),
    "Unique Values": db.nunique(),
    "Missing Percentage": (
        db.isnull().sum() / len(db)
    ) * 100
})

print(profile)
```

**Explanation:**

- `Data Type`: Displays column data types.
- `Null Values`: Counts missing values.
- `Unique Values`: Counts unique records.
- `Missing Percentage`: Calculates the percentage of missing values.

### Task 3: Visualize Distributions for All Numeric Columns

Visualized the distributions of numerical columns using Histograms, KDE plots, and Boxplots.

**Operation 1: Identify Numeric Columns**

```python
numeric_columns = db.select_dtypes(
    include="number"
).columns

print("Numeric Columns:")
print(numeric_columns)
```

**Explanation:**

- `select_dtypes()`: Selects columns based on data types.
- `include="number"`: Selects numerical columns.
- `columns`: Returns the selected column names.

**Operation 2: Create Histograms for All Numeric Columns**

```python
db[numeric_columns].hist(
    figsize=(15, 12),
    bins=30,
    edgecolor="black"
)

plt.suptitle(
    "Distribution of All Numeric Columns",
    fontsize=16
)

plt.tight_layout()
plt.show()
```

**Explanation:**

- `hist()`: Creates histograms.
- `figsize`: Sets chart dimensions.
- `bins=30`: Divides data into 30 intervals.
- `edgecolor`: Adds borders to histogram bars.
- `suptitle()`: Adds an overall chart title.
- `show()`: Displays the charts.

**Operation 3: Create Histogram with KDE**

```python
for col in numeric_columns:

    plt.figure(figsize=(8, 4))

    sns.histplot(
        data=db,
        x=col,
        kde=True,
        bins=30
    )

    plt.title(f"Distribution of {col}")
    plt.xlabel(col)
    plt.ylabel("Frequency")

    plt.tight_layout()
    plt.show()
```

**Explanation:**

- `for`: Iterates through all numerical columns.
- `sns.histplot()`: Creates a histogram.
- `kde=True`: Displays the Kernel Density Estimate curve.
- `xlabel()`: Sets the X-axis label.
- `ylabel()`: Sets the Y-axis label.

**Operation 4: Create Boxplots for All Numeric Columns**

```python
for col in numeric_columns:

    plt.figure(figsize=(8, 3))

    sns.boxplot(x=db[col])

    plt.title(f"Boxplot of {col}")
    plt.xlabel(col)

    plt.tight_layout()
    plt.show()
```

**Explanation:**

- `sns.boxplot()`: Creates a boxplot.
- Helps identify the median, quartiles, and potential outliers.
- Creates individual boxplots for numerical columns.

**Operation 5: Calculate Skewness**

```python
print(db[numeric_columns].skew())
```

**Explanation:**

- `skew()`: Measures the asymmetry of a numerical distribution.
- Positive skewness indicates a longer right tail.
- Negative skewness indicates a longer left tail.
- Zero indicates approximate symmetry.

### Task 4: Identify Correlations Using Heatmap

Calculated correlations between numerical columns and visualized their relationships using a Seaborn heatmap.

**Operation 1: Clean Numerical Columns**

```python
# Clean discounted price
db["discounted_price"] = (
    db["discounted_price"]
    .astype(str)
    .str.replace("₹", "", regex=False)
    .str.replace(",", "", regex=False)
    .str.strip()
)

# Clean actual price
db["actual_price"] = (
    db["actual_price"]
    .astype(str)
    .str.replace("₹", "", regex=False)
    .str.replace(",", "", regex=False)
    .str.strip()
)

# Clean discount percentage
db["discount_percentage"] = (
    db["discount_percentage"]
    .astype(str)
    .str.replace("%", "", regex=False)
    .str.strip()
)

# Clean rating count
db["rating_count"] = (
    db["rating_count"]
    .astype(str)
    .str.replace(",", "", regex=False)
    .str.strip()
)
```

**Explanation:**

- `astype(str)`: Converts values into strings for cleaning.
- `str.replace()`: Removes currency symbols, commas, and percentage signs.
- `str.strip()`: Removes unnecessary spaces.

**Operation 2: Convert Columns into Numeric Data Types**

```python
numeric_cols = [
    "discounted_price",
    "actual_price",
    "discount_percentage",
    "rating",
    "rating_count"
]

for col in numeric_cols:
    db[col] = pd.to_numeric(
        db[col],
        errors="coerce"
    )
```

**Explanation:**

- `pd.to_numeric()`: Converts columns into numerical data.
- `errors="coerce"`: Converts invalid values into NaN.
- Enables numerical calculations and correlation analysis.

**Operation 3: Calculate Correlation Matrix**

```python
correlation_matrix = db[numeric_cols].corr()

print(correlation_matrix)
```

**Explanation:**

- `corr()`: Calculates correlations between numerical columns.
- Returns correlation values ranging from -1 to +1.

**Operation 4: Visualize Correlation Using Heatmap**

```python
plt.figure(figsize=(12, 8))

sns.heatmap(
    correlation_matrix,
    annot=True,
    cmap="coolwarm",
    fmt=".2f",
    linewidths=0.5,
    center=0
)

plt.title(
    "Amazon Dataset - Correlation Heatmap",
    fontsize=16
)

plt.tight_layout()
plt.show()
```

**Explanation:**

- `sns.heatmap()`: Creates a correlation heatmap.
- `annot=True`: Displays correlation values.
- `cmap="coolwarm"`: Applies a color gradient.
- `fmt=".2f"`: Displays values up to two decimal places.
- `linewidths`: Adds separation between cells.
- `center=0`: Centers the color scale around zero.

**Operation 5: Identify Highly Correlated Columns**

```python
high_correlation = correlation_matrix[
    (correlation_matrix > 0.5) &
    (correlation_matrix < 1.0)
]

print(high_correlation)
```

**Explanation:**

- Identifies positive correlations greater than 0.5.
- Excludes perfect self-correlations of 1.0.
- Helps identify potentially related numerical variables.

**Correlation Summary:**

| Correlation Value | Interpretation |
|---|---|
| +1 | Perfect positive correlation |
| +0.7 to +0.9 | Strong positive correlation |
| +0.3 to +0.6 | Moderate positive correlation |
| 0 | No linear correlation |
| -0.3 to -0.6 | Moderate negative correlation |
| -0.7 to -0.9 | Strong negative correlation |
| -1 | Perfect negative correlation |

### Task 5: Document Five Business Insights with Supporting Charts

Performed Exploratory Data Analysis to identify five important business analysis areas using Amazon product data.

**Operation 1: Top 10 Product Categories**

Analyzed product category distribution to identify categories containing the highest number of products.

**Code:**

```python
category_counts = (
    db["category"]
    .value_counts()
    .head(10)
)

plt.figure(figsize=(12, 6))

sns.barplot(
    x=category_counts.values,
    y=category_counts.index
)

plt.title("Top 10 Product Categories")
plt.xlabel("Number of Products")
plt.ylabel("Product Category")

plt.tight_layout()
plt.show()
```

**Explanation:**

- `value_counts()`: Counts products in each category.
- `head(10)`: Selects the top 10 categories.
- `sns.barplot()`: Creates a category comparison chart.

**Business Insight:**

- Identifies categories with the largest product selection.
- Helps understand product availability.
- Supports category-level inventory and marketing decisions.

**Operation 2: Actual Price vs Discounted Price**

Compared original product prices with discounted prices.

**Code:**

```python
price_data = db[
    ["actual_price", "discounted_price"]
].dropna()

price_comparison = price_data.head(15)

price_comparison.plot(
    kind="bar",
    figsize=(14, 6)
)

plt.title("Actual Price vs Discounted Price")
plt.xlabel("Product Index")
plt.ylabel("Price (₹)")
plt.xticks(rotation=45)

plt.tight_layout()
plt.show()
```

**Explanation:**

- `dropna()`: Removes rows with missing price values.
- `plot(kind="bar")`: Creates a bar chart.
- Compares original and discounted product prices.

**Business Insight:**

- Identifies price differences.
- Helps understand product discount strategies.
- Supports promotional pricing analysis.

**Operation 3: Distribution of Product Ratings**

Analyzed customer rating distribution to understand product rating patterns.

**Code:**

```python
plt.figure(figsize=(10, 6))

sns.histplot(
    data=db,
    x="rating",
    bins=20,
    kde=True
)

plt.title("Distribution of Product Ratings")
plt.xlabel("Product Rating")
plt.ylabel("Number of Products")

plt.tight_layout()
plt.show()
```

**Explanation:**

- `sns.histplot()`: Creates a rating distribution chart.
- `bins=20`: Divides ratings into intervals.
- `kde=True`: Displays the density curve.

**Business Insight:**

- Shows the distribution of customer ratings.
- Helps understand customer feedback patterns.
- Supports product quality analysis.

**Operation 4: Top 10 Highly Rated Products**

Identified products with the highest customer ratings.

**Code:**

```python
top_rated = (
    db.dropna(subset=["rating"])
    .sort_values("rating", ascending=False)
    .head(10)
)

plt.figure(figsize=(16, 9))

sns.barplot(
    data=top_rated,
    x="rating",
    y="product_name",
    hue="product_name",
    legend=False,
    palette="viridis"
)

plt.title("Top 10 Highly Rated Products")
plt.xlabel("Rating")
plt.ylabel("Product Name")

plt.xlim(0, 5)

plt.subplots_adjust(
    left=0.50,
    right=0.95,
    top=0.90,
    bottom=0.10
)

plt.show()
```

**Explanation:**

- `dropna()`: Removes products with missing ratings.
- `sort_values()`: Sorts products by rating.
- `ascending=False`: Sorts in descending order.
- `head(10)`: Selects the top 10 products.
- `sns.barplot()`: Creates a product rating chart.
- `xlim(0, 5)`: Sets the rating scale.

**Business Insight:**

- Identifies highly rated products.
- Helps understand customer satisfaction indicators.
- Supports product recommendation analysis.

**Note:** Products with very few ratings may also appear among the highest-rated products. Rating counts should be considered for a more reliable comparison.

**Operation 5: Category-Wise Average Discount**

Analyzed average discount percentages across product categories.

**Code:**

```python
category_discount = (
    db.groupby("category")["discount_percentage"]
    .mean()
    .sort_values(ascending=False)
    .head(10)
)

plt.figure(figsize=(12, 6))

sns.barplot(
    x=category_discount.values,
    y=category_discount.index
)

plt.title("Top 10 Categories by Average Discount")
plt.xlabel("Average Discount Percentage")
plt.ylabel("Product Category")

plt.tight_layout()
plt.show()
```

**Explanation:**

- `groupby()`: Groups products by category.
- `mean()`: Calculates average discount percentage.
- `sort_values()`: Sorts categories by average discount.
- `head(10)`: Selects the top 10 categories.

**Business Insight:**

- Identifies categories offering higher average discounts.
- Helps compare discount strategies.
- Supports promotional planning and pricing analysis.

**Five Business Analysis Areas Summary:**

| No. | Business Analysis | Supporting Chart |
|---|---|---|
| 1 | Top 10 Product Categories | Bar Chart |
| 2 | Actual Price vs Discounted Price | Bar Chart |
| 3 | Product Rating Distribution | Histogram |
| 4 | Top 10 Highly Rated Products | Bar Chart |
| 5 | Category-Wise Average Discount | Bar Chart |

### Task 6: Create a Summary Statistics Table

Created a summary statistics table to understand numerical data using descriptive statistical methods.

**Operation 1: Generate Basic Summary Statistics**

```python
summary_stats = db.describe()

print(summary_stats)
```

**Explanation:**

- `describe()`: Generates descriptive statistics.
- Includes count, mean, standard deviation, minimum, maximum, and quartiles.

**Operation 2: Generate Summary Statistics for All Columns**

```python
summary_all = db.describe(include="all")

print(summary_all)
```

**Explanation:**

- `include="all"`: Includes numerical and categorical columns.
- Provides a statistical overview of the complete dataset.

**Operation 3: Create Custom Summary Statistics Table**

```python
summary_table = pd.DataFrame({
    "Count": db.count(),
    "Missing Values": db.isnull().sum(),
    "Unique Values": db.nunique(),
    "Mean": db.mean(numeric_only=True),
    "Median": db.median(numeric_only=True),
    "Standard Deviation": db.std(numeric_only=True),
    "Minimum": db.min(numeric_only=True),
    "Maximum": db.max(numeric_only=True)
})

print(summary_table)
```

**Explanation:**

- `count()`: Counts non-null values.
- `isnull().sum()`: Counts missing values.
- `nunique()`: Counts unique values.
- `mean()`: Calculates average.
- `median()`: Calculates middle value.
- `std()`: Calculates standard deviation.
- `min()`: Finds minimum value.
- `max()`: Finds maximum value.

**Operation 4: Summary Statistics for Numeric Columns**

```python
numeric_data = db.select_dtypes(
    include="number"
)

summary_numeric = pd.DataFrame({
    "Count": numeric_data.count(),
    "Mean": numeric_data.mean(),
    "Median": numeric_data.median(),
    "Mode": numeric_data.mode().iloc[0],
    "Standard Deviation": numeric_data.std(),
    "Variance": numeric_data.var(),
    "Minimum": numeric_data.min(),
    "25%": numeric_data.quantile(0.25),
    "50%": numeric_data.quantile(0.50),
    "75%": numeric_data.quantile(0.75),
    "Maximum": numeric_data.max(),
    "Skewness": numeric_data.skew()
})

print(summary_numeric.round(2))
```

**Explanation:**

- `select_dtypes()`: Selects numerical columns.
- `mode()`: Finds the most frequently occurring value.
- `var()`: Calculates variance.
- `quantile()`: Calculates quartiles.
- `skew()`: Measures distribution asymmetry.
- `round(2)`: Rounds values to two decimal places.

**Operation 5: Visualize Summary Statistics**

```python
plt.figure(figsize=(12, 6))

sns.heatmap(
    summary_numeric,
    annot=True,
    cmap="YlGnBu",
    fmt=".2f",
    linewidths=0.5
)

plt.title("Amazon Dataset - Summary Statistics")

plt.subplots_adjust(
    left=0.25,
    right=0.95,
    top=0.90,
    bottom=0.15
)

plt.show()
```

**Explanation:**

- `sns.heatmap()`: Visualizes summary statistics.
- `annot=True`: Displays statistical values.
- `cmap`: Sets the color palette.
- `fmt=".2f"`: Formats values to two decimal places.

**Operation 6: Export Summary Statistics**

```python
summary_numeric.to_csv(
    "amazon_summary_statistics.csv"
)

print("Summary Statistics Exported Successfully!")
```

**Explanation:**

- `to_csv()`: Exports the summary table into CSV format.
- The generated file can be used for further analysis.

## 4. Data Analysis Summary

Completed different Exploratory Data Analysis operations using the Amazon Product dataset.

**Operations Summary:**

| Operation | Function | Purpose |
|---|---|---|
| Data Loading | `pd.read_csv()` | Loads Amazon dataset |
| Data Profiling | `info()`, `shape` | Understands dataset structure |
| Data Types | `dtypes` | Checks column data types |
| Missing Values | `isnull()` | Identifies missing records |
| Duplicate Records | `duplicated()` | Identifies duplicate rows |
| Statistical Summary | `describe()` | Summarizes numerical data |
| Distribution | `histplot()` | Analyzes numerical distributions |
| KDE Plot | `sns.histplot(kde=True)` | Visualizes density |
| Boxplot | `sns.boxplot()` | Identifies potential outliers |
| Correlation | `corr()` | Calculates relationships |
| Heatmap | `sns.heatmap()` | Visualizes correlations |
| Category Analysis | `value_counts()` | Counts products by category |
| Price Comparison | `sns.barplot()` | Compares product prices |
| Rating Analysis | `histplot()` | Analyzes customer ratings |
| Discount Analysis | `groupby()` and `mean()` | Compares category discounts |
| Summary Statistics | `DataFrame()` | Creates a statistical table |
| Export | `to_csv()` | Saves analysis results |

### Generated Output Files

| Output File | Purpose |
|---|---|
| `amazon.csv` | Original Amazon dataset |
| `amazon_summary_statistics.csv` | Stores summary statistics |
| `README.md` | Project documentation |
| `amazon_data_analysis.ipynb` | Jupyter Notebook containing analysis |

### Data Processing Steps

1. Import required Python libraries.
2. Load the Amazon dataset.
3. Profile dataset shape, data types, missing values, and duplicates.
4. Understand numerical and categorical columns.
5. Visualize distributions of numerical variables.
6. Clean numerical columns for correlation analysis.
7. Calculate correlation matrix and create heatmap.
8. Perform five business analysis tasks with supporting charts.
9. Generate a summary statistics table.
10. Export summary statistics into a CSV file.

## 5. Important Pandas and Visualization Functions

| Function / Method | Description |
|---|---|
| `pd.read_csv()` | Reads CSV files |
| `head()` | Displays first five records |
| `tail()` | Displays last five records |
| `info()` | Displays DataFrame information |
| `shape` | Returns rows and columns |
| `dtypes` | Returns column data types |
| `isnull()` | Identifies missing values |
| `duplicated()` | Identifies duplicate records |
| `nunique()` | Counts unique values |
| `describe()` | Generates descriptive statistics |
| `select_dtypes()` | Selects columns by data type |
| `pd.to_numeric()` | Converts values into numerical data |
| `value_counts()` | Counts unique values |
| `groupby()` | Groups records |
| `mean()` | Calculates average |
| `median()` | Calculates median |
| `std()` | Calculates standard deviation |
| `var()` | Calculates variance |
| `quantile()` | Calculates quartiles |
| `skew()` | Calculates skewness |
| `corr()` | Calculates correlation |
| `sns.histplot()` | Creates histograms |
| `sns.boxplot()` | Creates boxplots |
| `sns.barplot()` | Creates bar charts |
| `sns.heatmap()` | Creates heatmaps |
| `plt.figure()` | Creates a figure |
| `plt.title()` | Adds chart title |
| `plt.show()` | Displays visualization |
| `to_csv()` | Exports DataFrame to CSV |

## 6. Git and GitHub Workflow

Used Git and GitHub for version control, project management, and submitting completed internship tasks.

### Step 1: Check Git Status

```bash
git status
```

**Explanation:** Checks modified, untracked, and staged files in the repository.

### Step 2: Create Feature Branch

```bash
git checkout -b feature/week-2-day-3
```

**Explanation:** Creates a new feature branch for Week 2 Day 3 tasks and switches to it.

### Step 3: Add Project Files

```bash
git add .
```

**Explanation:** Adds all new and modified project files to the staging area.

### Step 4: Commit Changes

```bash
git commit -m "feat: amazon-product-data-analysis week-2-day-3 complete"
```

**Explanation:** Saves the staged changes with a meaningful commit message.

### Step 5: Push to GitHub

```bash
git push -u origin feature/week-2-day-3
```

**Explanation:** Pushes the feature branch and its commits to the remote GitHub repository.

### Step 6: Create Pull Request

1. Open your GitHub repository.
2. Select Pull Requests.
3. Click New Pull Request.
4. Select the base branch: `main`.
5. Select the compare branch: `feature/week-2-day-3`.
6. Click Create Pull Request.
7. Add the PR title and description.
8. Submit the Pull Request for review.

## 7. Pull Request Details

**PR Title:**

Week 2 Day 3 - Amazon Product Data Analysis (EDA)

**PR Description:**

### Overview

Completed Week 2 Day 3 Exploratory Data Analysis practical tasks using Python Pandas, Matplotlib, and Seaborn with the Amazon Product dataset.

### Tasks Completed

- Loaded and profiled the Amazon dataset using Pandas.
- Checked dataset shape, data types, missing values, and duplicate records.
- Generated descriptive statistical summaries.
- Created a dataset profile summary.
- Visualized distributions of all numeric columns.
- Created histograms, KDE plots, and boxplots.
- Calculated skewness of numerical columns.
- Cleaned price, discount, and rating-count columns.
- Converted numerical columns into appropriate data types.
- Calculated correlation matrix using Pandas.
- Created a correlation heatmap using Seaborn.
- Documented five business analysis areas with supporting charts.
- Analyzed top product categories.
- Compared actual prices and discounted prices.
- Analyzed product rating distributions.
- Identified top-rated products.
- Analyzed category-wise average discounts.
- Created a custom summary statistics table.
- Calculated mean, median, mode, standard deviation, variance, quartiles, and skewness.
- Exported summary statistics into a CSV file.
- Used Git and GitHub for version control and project submission.

### Deliverables

- `amazon.csv`
- `README.md`
- Jupyter Notebook containing Amazon Data Analysis
- `amazon_summary_statistics.csv`
- Supporting business insight charts

### Learning Outcome

Learned how to perform Exploratory Data Analysis using Python Pandas, Matplotlib, and Seaborn.

Also improved practical understanding of dataset profiling, numerical data cleaning, data visualization, correlation analysis, descriptive statistics, and extracting business insights from real-world product data.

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
├── Day2/
│   ├── README.md
│   ├── sales_data.csv
│   ├── delivery_data.csv
│   ├── pandas_data_manipulation.ipynb
│   ├── sales_pivot_table.csv
│   ├── sales_long_format.csv
│   └── method_chaining_result.csv
│
└── Day3/
    │
    ├── README.md
    ├── amazon.csv
    ├── amazon_data_analysis.ipynb
    ├── amazon_summary_statistics.csv
    │
    └── charts/
        ├── category_distribution.png
        ├── price_comparison.png
        ├── rating_distribution.png
        ├── top_rated_products.png
        ├── category_discount.png
        └── correlation_heatmap.png
```

## 9. Conclusion

This project helped me understand practical Exploratory Data Analysis using Python Pandas, Matplotlib, and Seaborn. I learned how to load and profile the Amazon dataset, identify missing values and duplicate records, understand numerical data distributions, and analyze correlations using heatmaps.

I also practiced documenting five business analysis areas with supporting visualizations, analyzing product categories, comparing actual and discounted prices, understanding customer ratings, identifying highly rated products, and examining category-wise discount patterns.

Additionally, I created a summary statistics table using descriptive statistical methods and exported the results into CSV format.

These operations improved my practical understanding of data analysis, statistical interpretation, data visualization, and extracting meaningful business insights from real-world datasets.

**Week 2 Day 3: Amazon Product Data Analysis – Exploratory Data Analysis (EDA) Completed.**