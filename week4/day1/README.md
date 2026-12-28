# Week 4 - Day 1: Descriptive Statistics & Data Distribution Analysis

## Project Overview

This project focuses on applying descriptive statistics to real-world Amazon product data using Python Pandas, NumPy, Matplotlib, and Seaborn.

The project covers calculating statistical measures such as mean, median, mode, variance, and standard deviation. It also includes frequency distribution analysis, identifying distribution shapes, calculating percentiles and quartiles, and comparing statistical distributions across two product categories using side-by-side box plots.

The Amazon product dataset is used to understand product pricing, ratings, discount patterns, and category-level differences through statistical analysis.

**Learning Platform:** Cynaris Learning  
**Week:** 4  
**Day:** 1  
**Topic:** Statistics  
**Dataset:** Amazon Product Dataset  
**Dataset File:** `amazon.csv`

## 1. Learning Objectives

- Understand descriptive statistics and its importance in data analysis.
- Calculate mean, median, and mode on numerical data.
- Calculate variance and standard deviation.
- Understand data distribution and frequency analysis.
- Create frequency distribution histograms.
- Identify normal, right-skewed, left-skewed, and bimodal distributions.
- Calculate percentiles and quartiles.
- Understand Q1, Q2, Q3, and Interquartile Range (IQR).
- Visualize statistical distributions using box plots.
- Compare distributions across two product categories.
- Interpret statistical results for business reporting.
- Learn Git and GitHub workflow.

## 2. Project Information

**Project Name:** Amazon Product Statistical Analysis

**Dataset Name:** `amazon.csv`

**Programming Language:** Python

**Libraries Used:**

| Library | Purpose |
|---|---|
| Pandas | Data loading and statistical analysis |
| NumPy | Numerical calculations |
| Matplotlib | Data visualization |
| Seaborn | Statistical visualization |
| Jupyter Notebook | Interactive analysis |

**Dataset Columns:**

- product_id
- product_name
- category
- discounted_price
- actual_price
- discount_percentage
- rating
- rating_count
- about_product
- user_id
- user_name
- review_id
- review_title
- review_content
- img_link
- product_link

## 3. Statistical Analysis and Explanations

### Task 1: Calculate Mean, Median, Mode, Variance, and Standard Deviation

Calculated five important descriptive statistical measures using the Amazon product dataset.

**Operation 1: Import Libraries and Load Dataset**

**Code:**

```python
import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
import seaborn as sns

df = pd.read_csv("Rawdata/amazon.csv")

print(df.head())
```

**Explanation:**

- `pandas`: Loads and processes the dataset.
- `numpy`: Supports numerical calculations.
- `matplotlib`: Creates visualizations.
- `seaborn`: Creates statistical charts.
- `pd.read_csv()`: Loads the Amazon CSV dataset.

**Operation 2: Convert Discounted Price into Numeric Format**

```python
df["discounted_price"] = pd.to_numeric(
    df["discounted_price"].astype(str)
    .str.replace("₹", "", regex=False)
    .str.replace(",", "", regex=False),
    errors="coerce"
)

print(df["discounted_price"].dtype)
```

**Explanation:**

- Removes the rupee symbol.
- Removes unwanted commas.
- Converts price values into numeric format.
- `errors="coerce"` converts invalid values into NaN.

**Operation 3: Calculate Mean**

```python
mean_price = df["discounted_price"].mean()

print("Mean Discounted Price:", round(mean_price, 2))
```

**Explanation:**

- Mean represents the average value of the dataset.
- It helps understand the average discounted price of Amazon products.

**Operation 4: Calculate Median**

```python
median_price = df["discounted_price"].median()

print("Median Discounted Price:", round(median_price, 2))
```

**Explanation:**

- Median represents the middle value of sorted observations.
- It helps identify the typical product price.
- It is less affected by extreme values than the mean.

**Operation 5: Calculate Mode**

```python
mode_price = df["discounted_price"].mode()

print("Mode Discounted Price:")
print(mode_price)
```

**Explanation:**

- Mode identifies the most frequently occurring value.
- It helps identify commonly repeated product prices.

**Operation 6: Calculate Variance**

```python
variance_price = df["discounted_price"].var()

print("Variance of Discounted Price:", round(variance_price, 2))
```

**Explanation:**

- Variance measures how much data values spread around the mean.
- Higher variance indicates greater variability in product prices.

**Operation 7: Calculate Standard Deviation**

```python
std_price = df["discounted_price"].std()

print("Standard Deviation:", round(std_price, 2))
```

**Explanation:**

- Standard deviation measures the spread of values around the mean.
- Lower standard deviation indicates more consistent values.
- Higher standard deviation indicates greater variation.

**Note:** Pandas `var()` and `std()` use sample variance and sample standard deviation by default (`ddof=1`).

### Task 2: Plot Frequency Distribution and Identify Distribution Shape

Created a frequency distribution histogram to understand how Amazon product prices are distributed.

**Operation 1: Prepare Numerical Data**

```python
price = df["discounted_price"].dropna()
```

**Operation 2: Create Frequency Distribution Histogram**

```python
plt.figure(figsize=(12, 6))

sns.histplot(
    price,
    bins=30,
    kde=True,
    color="skyblue",
    edgecolor="black"
)

plt.title("Frequency Distribution of Amazon Discounted Prices")
plt.xlabel("Discounted Price")
plt.ylabel("Frequency")

plt.tight_layout()

plt.savefig(
    "Visualizations/frequency_distribution.png",
    dpi=300
)

plt.show()
```

**Explanation:**

- `sns.histplot()`: Creates a frequency distribution histogram.
- `bins=30`: Divides the data into 30 intervals.
- `kde=True`: Displays a smooth density curve.
- X-axis represents discounted prices.
- Y-axis represents the frequency of products.
- `savefig()`: Saves the histogram as a PNG image.

**Operation 3: Calculate Skewness**

```python
skewness = price.skew()

print("Skewness:", round(skewness, 2))

if skewness > 0.5:
    print("Distribution: Right-Skewed")

elif skewness < -0.5:
    print("Distribution: Left-Skewed")

else:
    print("Distribution: Approximately Symmetrical")
```

**Explanation:**

- `skew()`: Calculates the skewness of numerical data.
- Positive skewness indicates right-skewness.
- Negative skewness indicates left-skewness.
- A value close to zero indicates approximate symmetry.

**Distribution Types:**

| Distribution | Description |
|---|---|
| Normal | Approximately symmetrical bell-shaped distribution |
| Right-Skewed | Longer tail towards the right |
| Left-Skewed | Longer tail towards the left |
| Bimodal | Distribution with two distinct peaks |

**Note:** Skewness alone cannot confirm bimodality. The histogram must be inspected for two distinct peaks.

### Task 3: Identify and Interpret Percentiles and Quartiles

Calculated percentiles and quartiles to understand the distribution of Amazon product prices.

**Operation 1: Calculate Percentiles**

```python
price = df["discounted_price"].dropna()

p10 = price.quantile(0.10)
p25 = price.quantile(0.25)
p50 = price.quantile(0.50)
p75 = price.quantile(0.75)
p90 = price.quantile(0.90)

print("10th Percentile:", round(p10, 2))
print("25th Percentile:", round(p25, 2))
print("50th Percentile:", round(p50, 2))
print("75th Percentile:", round(p75, 2))
print("90th Percentile:", round(p90, 2))
```

**Explanation:**

- `quantile(0.10)`: Calculates the 10th percentile.
- `quantile(0.25)`: Calculates the 25th percentile.
- `quantile(0.50)`: Calculates the 50th percentile.
- `quantile(0.75)`: Calculates the 75th percentile.
- `quantile(0.90)`: Calculates the 90th percentile.

**Operation 2: Calculate Quartiles**

```python
Q1 = price.quantile(0.25)
Q2 = price.quantile(0.50)
Q3 = price.quantile(0.75)

print("Q1 (First Quartile):", round(Q1, 2))
print("Q2 (Second Quartile):", round(Q2, 2))
print("Q3 (Third Quartile):", round(Q3, 2))

IQR = Q3 - Q1

print("IQR:", round(IQR, 2))
```

**Explanation:**

- Q1 represents the 25th percentile.
- Q2 represents the 50th percentile or median.
- Q3 represents the 75th percentile.
- IQR measures the spread of the middle 50% of observations.

**Operation 3: Visualize Quartiles Using Box Plot**

```python
plt.figure(figsize=(10, 5))

sns.boxplot(x=price)

plt.title("Quartile Distribution of Amazon Discounted Prices")
plt.xlabel("Discounted Price")

plt.tight_layout()

plt.savefig(
    "Visualizations/quartile_boxplot.png",
    dpi=300
)

plt.show()
```

**Explanation:**

- `sns.boxplot()`: Creates a box plot.
- The box represents the interquartile range.
- The middle line represents the median.
- Whiskers show the range within 1.5 × IQR.
- Individual points beyond whiskers represent potential outliers.

**Business Interpretation:**

- 25th percentile identifies relatively lower-priced products.
- 50th percentile represents the typical product price.
- 75th percentile identifies higher-priced products.
- 90th percentile identifies the price threshold for the highest-priced 10% of products.
- IQR helps understand price variability among the middle 50% of products.

### Task 4: Compare Distributions Across Two Groups Using Side-by-Side Box Plots

Compared product rating distributions across two Amazon product categories using side-by-side box plots.

**Operation 1: Convert Rating into Numeric Format**

```python
df["rating"] = pd.to_numeric(
    df["rating"],
    errors="coerce"
)

df = df.dropna(
    subset=["category", "rating"]
)
```

**Explanation:**

- Converts product ratings into numerical format.
- Removes records with missing ratings or categories.
- Prepares data for category-level comparison.

**Operation 2: Select Two Product Categories**

```python
top_categories = (
    df["category"]
    .value_counts()
    .head(2)
    .index
)

print("Selected Categories:")
print(top_categories)

comparison_df = df[
    df["category"].isin(top_categories)
].copy()

comparison_df["main_category"] = (
    comparison_df["category"]
    .str.split("|")
    .str[0]
    .str.strip()
)

print(comparison_df["main_category"].value_counts())
```

**Explanation:**

- `value_counts()`: Counts products in each category.
- `head(2)`: Selects the two most frequent category strings.
- `isin()`: Filters records belonging to selected categories.
- `str.split("|")`: Separates the category hierarchy.
- `str.strip()`: Removes unwanted spaces.

**Operation 3: Create Side-by-Side Box Plots**

```python
plt.figure(figsize=(12, 6))

sns.boxplot(
    data=comparison_df,
    x="main_category",
    y="rating",
    hue="main_category",
    palette="Set2",
    legend=False
)

plt.title(
    "Rating Distribution Across Two Product Categories"
)

plt.xlabel("Product Category")
plt.ylabel("Product Rating")

plt.tight_layout()

plt.savefig(
    "Visualizations/side_by_side_boxplot.png",
    dpi=300
)

plt.show()
```

**Explanation:**

- `sns.boxplot()`: Creates box plots for category comparison.
- X-axis represents product categories.
- Y-axis represents product ratings.
- Each box represents the rating distribution of a category.
- The plot helps compare median, spread, and outliers.

**Operation 4: Calculate Statistical Comparison**

```python
comparison = comparison_df.groupby(
    "main_category"
)["rating"].agg(
    ["count", "mean", "median", "std", "min", "max"]
)

print(comparison.round(2))
```

**Explanation:**

- `groupby()`: Groups products by category.
- `count`: Calculates the number of products.
- `mean`: Calculates average rating.
- `median`: Calculates middle rating.
- `std`: Measures rating variability.
- `min`: Returns minimum rating.
- `max`: Returns maximum rating.

**Operation 5: Save Category Comparison Results**

```python
comparison.round(2).to_csv(
    "Analysis/category_comparison.csv"
)

print("Category comparison completed successfully!")
```

**Business Interpretation:**

- Higher median rating indicates a higher typical product rating.
- Larger IQR indicates greater variation in ratings.
- Smaller IQR indicates more consistent ratings.
- Outliers identify products with unusually high or low ratings.

## 4. Statistical Analysis Summary

Completed descriptive statistical analysis and distribution comparison using the Amazon product dataset.

**Operations Summary:**

| Statistical Operation | Function | Purpose |
|---|---|---|
| Mean | `mean()` | Calculates average |
| Median | `median()` | Calculates middle value |
| Mode | `mode()` | Identifies most frequent value |
| Variance | `var()` | Measures data variability |
| Standard Deviation | `std()` | Measures data spread |
| Frequency Distribution | `sns.histplot()` | Visualizes frequency |
| Skewness | `skew()` | Measures distribution asymmetry |
| Percentiles | `quantile()` | Calculates percentile values |
| Quartiles | `quantile()` | Calculates Q1, Q2, Q3 |
| IQR | `Q3 - Q1` | Measures middle 50% spread |
| Box Plot | `sns.boxplot()` | Compares distributions |
| Group Comparison | `groupby()` | Performs category-level analysis |

### Generated Outputs

| Output | Purpose |
|---|---|
| Descriptive statistics | Summarizes numerical product data |
| Frequency distribution | Shows product price distribution |
| Skewness result | Identifies distribution asymmetry |
| Percentile results | Identifies price thresholds |
| Quartile results | Summarizes price distribution |
| Quartile box plot | Visualizes quartiles and outliers |
| Category comparison | Compares ratings across categories |
| Side-by-side box plot | Visualizes category-level distributions |

### Data Processing Steps

1. Imported required Python libraries.
2. Loaded the Amazon product dataset.
3. Converted discounted prices into numerical format.
4. Calculated mean, median, mode, variance, and standard deviation.
5. Created frequency distribution histogram.
6. Identified distribution shape using skewness and histogram.
7. Calculated percentiles and quartiles.
8. Calculated Interquartile Range.
9. Created a quartile box plot.
10. Selected two product categories.
11. Compared rating distributions using side-by-side box plots.
12. Saved statistical results and visualizations.

## 5. Important Python Functions and Methods

| Function / Method | Description |
|---|---|
| `pd.read_csv()` | Loads CSV dataset |
| `pd.to_numeric()` | Converts values into numerical format |
| `dropna()` | Removes missing values |
| `mean()` | Calculates average |
| `median()` | Calculates median |
| `mode()` | Calculates mode |
| `var()` | Calculates sample variance |
| `std()` | Calculates sample standard deviation |
| `quantile()` | Calculates percentiles and quartiles |
| `skew()` | Calculates skewness |
| `value_counts()` | Counts category frequencies |
| `groupby()` | Groups records |
| `agg()` | Applies multiple aggregation functions |
| `sns.histplot()` | Creates histogram |
| `sns.boxplot()` | Creates box plot |
| `plt.figure()` | Creates a figure |
| `plt.savefig()` | Saves visualizations |
| `plt.show()` | Displays charts |
| `round()` | Rounds numerical values |
| `to_csv()` | Exports results into CSV |

## 6. Git and GitHub Workflow

Used Git and GitHub for version control, project management, and submitting completed internship tasks.

### Step 1: Check Git Status

```bash
git status
```

**Explanation:** Checks modified, untracked, and staged files.

### Step 2: Create Feature Branch

```bash
git checkout -b feature/week-4-day-1
```

**Explanation:** Creates and switches to the Week 4 Day 1 feature branch.

### Step 3: Add Project Files

```bash
git add .
```

**Explanation:** Adds all new and modified files to the staging area.

### Step 4: Commit Changes

```bash
git commit -m "feat: descriptive-statistics-amazon-analysis week-4-day-1"
```

**Explanation:** Saves the staged changes with a meaningful commit message.

### Step 5: Push to GitHub

```bash
git push -u origin feature/week-4-day-1
```

**Explanation:** Pushes the feature branch to the remote GitHub repository.

### Step 6: Create Pull Request

1. Open your GitHub repository.
2. Select Pull Requests.
3. Click New Pull Request.
4. Select base branch: `main`.
5. Select compare branch: `feature/week-4-day-1`.
6. Click Create Pull Request.
7. Add the PR title and description.
8. Submit the Pull Request for review.

## 7. Pull Request Details

**PR Title:**

Week 4 Day 1 - Descriptive Statistics and Amazon Product Distribution Analysis

**PR Description:**

### Overview

Completed Week 4 Day 1 Statistics practical tasks using Python and the Amazon product dataset.

### Tasks Completed

- Loaded and explored the Amazon product dataset.
- Converted numerical columns into appropriate numeric formats.
- Calculated mean, median, and mode.
- Calculated variance and standard deviation.
- Created frequency distribution histogram.
- Identified distribution shapes using skewness and visualization.
- Calculated percentiles and quartiles.
- Calculated Q1, Q2, Q3, and IQR.
- Created quartile box plot.
- Selected two product categories for comparison.
- Created side-by-side box plots.
- Compared category ratings using statistical aggregation.
- Saved analysis results and visualizations.
- Used Git and GitHub for version control.

### Deliverables

- `README.md`
- `amazon.csv`
- Statistical analysis code / notebook
- `category_comparison.csv`
- `frequency_distribution.png`
- `quartile_boxplot.png`
- `side_by_side_boxplot.png`

### Learning Outcome

Learned how to apply descriptive statistics to real-world Amazon product data. Practiced calculating statistical measures, analyzing frequency distributions, identifying skewness, interpreting percentiles and quartiles, and comparing category-level distributions using box plots.

Improved practical understanding of statistical analysis and business reporting using Python.

**Status:** Ready for Review

## 8. Project Folder Structure

```text
week4/
│
└── Day1/
    │
    ├── README.md
    │
    ├── Rawdata/
    │   └── amazon.csv
    │
    ├── Analysis/
    │   └── category_comparison.csv
    │
    └── Visualizations/
        ├── frequency_distribution.png
        ├── quartile_boxplot.png
        └── side_by_side_boxplot.png
```

**Note:** Save generated charts and analysis files in their respective folders. Keep the notebook or Python scripts used for the practical work in the project folder.

## 9. Conclusion

This project helped me understand and apply descriptive statistics using Python on a real-world Amazon product dataset.

I learned how to calculate mean, median, mode, variance, and standard deviation to summarize numerical data. I also practiced frequency distribution analysis, identifying distribution shapes, and interpreting percentiles and quartiles.

Additionally, I compared product rating distributions across two categories using side-by-side box plots and statistical aggregation.

These practical exercises improved my understanding of statistical analysis, data interpretation, and business reporting.

**Week 4 Day 1: Statistics – Completed.**