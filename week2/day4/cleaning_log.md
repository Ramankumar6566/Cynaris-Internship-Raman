Week 2 - Day 4: Amazon Sales Data Cleaning and Data Quality Documentation
Project Overview
This project focuses on cleaning a deliberately dirty Amazon Sales dataset using Python, Pandas and NumPy. The dataset contains 100 rows and 10 columns, with common data-quality problems such as missing values, inconsistent text, mixed date and price formats, invalid ratings, text-based quantities and duplicate order IDs.

The objective is to identify data-quality issues, apply suitable cleaning techniques, validate the results and document every important decision.

Learning Platform: Cynaris Learning
Week: 2
Day: 4
Topic: Data Cleaning and Data Quality Documentation
Libraries: Pandas, NumPy, Matplotlib, Seaborn
Dataset: Amazon Sales Dirty Dataset
1. Learning Objectives
- Identify and quantify missing values using isnull().sum().
- Apply mean, median, mode and forward-fill imputation.
- Convert mixed price and quantity values into numeric data types.
- Validate ratings and identify invalid values.
- Detect potential outliers using the IQR method.
- Compare outlier removal and outlier capping.
- Standardise inconsistent string values, casing and whitespace.
- Correct known short forms and text variations.
- Convert mixed date formats into datetime values.
- Identify and investigate duplicate order IDs.
- Validate the cleaned dataset.
- Create a structured Data Quality Log.
- Export cleaned datasets and documentation files.
- Use Git and GitHub for version control and project submission.
2. Dataset Information
Input file: amazon_sales_dirty_100_rows.csv

Rows: 100
Columns: 10
Column	Description
order_id	Unique order identifier
customer_id	Customer identifier
order_date	Date on which the order was placed
product_name	Product name
category	Product category
unit_price	Product price
quantity	Number of units ordered
rating	Product/order rating
order_status	Current order status
sales_channel	Channel through which the order was placed
Data-quality problems in the source dataset
1. Missing / NULL values.
2. Short forms such as AMZ, Elect., and H&K.
3. Leading and trailing spaces.
4. Different date formats.
5. Different price formats such as ₹, Rs., and INR.
6. Quantity stored as text.
7. Invalid ratings such as five and 6/5.
8. Inconsistent product names.
9. Inconsistent order status.
10. Duplicate order IDs.
3. Data Cleaning Operations and Explanations
Learning Objectives
- Identify and quantify missing values.
- Apply mean, median, mode and forward-fill imputation.
- Detect potential outliers using the IQR method.
- Compare outlier removal and capping.
- Standardise text casing and whitespace.
- Correct known abbreviations and spelling variations.
- Convert date and numeric columns to appropriate data types.
- Investigate duplicate order IDs.
- Validate the cleaned dataset.
- Maintain a Data Quality Log.
Task 1: Import Libraries and Load Dataset
import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
import seaborn as sns

pd.set_option("display.max_columns", None)

df = pd.read_csv("amazon_sales_dirty_100_rows.csv")

print("Dataset loaded successfully!")
print("Shape:", df.shape)
display(df.head())
Explanation:
read_csv() loads the CSV file into a Pandas DataFrame. shape returns the number of rows and columns, while head() displays the first five records.
Task 2: Identify and Quantify Missing Values
missing_values = df.isnull().sum()

print("Missing values in each column:")
print(missing_values)

total_missing = df.isnull().sum().sum()
total_cells = df.shape[0] * df.shape[1]
missing_percentage = (total_missing / total_cells) * 100

print("\nTotal missing values:", total_missing)
print("Total cells:", total_cells)
print(f"Missing percentage: {missing_percentage:.2f}%")
Source dataset observation
The supplied task material reports the following missing-value counts:
Column	Missing values
order_id	0
customer_id	5
order_date	4
product_name	3
category	4
unit_price	6
quantity	5
rating	12
order_status	4
sales_channel	5
Total	48
The supplied material reports 48 missing cells out of 1,000 cells, equal to 4.8%. Run the code above to verify these figures against your local CSV.
Observation
- The rating column has the highest reported number of missing values.
- The order_id column has no reported missing values.
- Missing values need different treatments depending on the data type and business meaning.
Task 3: Correct Numeric Formats Before Imputation
Price values may contain currency symbols or text such as Rs. and INR. Quantity and rating may also be stored as text.
# Convert price text to a numeric value
price_text = (
    df["unit_price"]
    .astype("string")
    .str.replace(",", "", regex=False)
)

df["unit_price"] = pd.to_numeric(
    price_text.str.extract(r"(-?\d+(?:\.\d+)?)", expand=False),
    errors="coerce"
)

# Convert quantity to numeric
df["quantity"] = pd.to_numeric(
    df["quantity"].astype("string").str.extract(
        r"(-?\d+(?:\.\d+)?)", expand=False
    ),
    errors="coerce"
)

# Convert ratings such as 'five' or '6/5' to missing,
# then retain only ratings from 1 to 5.
rating_text = df["rating"].astype("string").str.strip().str.casefold()

rating_map = {
    "one": 1,
    "two": 2,
    "three": 3,
    "four": 4,
    "five": 5
}

rating_numeric = pd.to_numeric(rating_text, errors="coerce")
rating_numeric = rating_numeric.fillna(rating_text.map(rating_map))

df["rating"] = rating_numeric
df.loc[~df["rating"].between(1, 5), "rating"] = np.nan

# Invalid or non-positive quantities are treated as missing.
df.loc[df["quantity"] <= 0, "quantity"] = np.nan

print(df[["unit_price", "quantity", "rating"]].dtypes)
Why this step is needed:
Imputation calculations require numeric data. Invalid ratings and non-positive quantities should not be treated as valid numeric observations.
Task 4: Apply Imputation Strategies
4.1 Mean imputation – unit_price
Mean replaces missing values with the average of the available values. It can be affected by extreme values.
price_mean = df["unit_price"].mean()
df["unit_price"] = df["unit_price"].fillna(price_mean)

print("Missing unit_price values:",
      df["unit_price"].isna().sum())
4.2 Median imputation – quantity and rating
Median is the middle value and is generally less sensitive to outliers than the mean.
for col in ["quantity", "rating"]:
    median_value = df[col].median()
    df[col] = df[col].fillna(median_value)

print(df[["quantity", "rating"]].isna().sum())
4.3 Mode imputation – categorical columns
Mode is the most frequently occurring value. It can be used for categorical fields when replacing a missing category is appropriate.
categorical_columns = [
    "customer_id",
    "product_name",
    "category",
    "order_status",
    "sales_channel"
]

for col in categorical_columns:
    mode_values = df[col].mode(dropna=True)

    if not mode_values.empty:
        df[col] = df[col].fillna(mode_values.iloc[0])

print(df[categorical_columns].isna().sum())
Note: Imputing a missing customer_id with the most common customer ID can create misleading customer-level analysis. For a real business report, consider retaining it as missing or marking it as Unknown instead. The mode approach above follows the supplied practice task.
4.4 Convert and forward-fill order_date
df["order_date"] = pd.to_datetime(
    df["order_date"],
    format="mixed",
    dayfirst=True,
    errors="coerce"
)

df["order_date"] = df["order_date"].ffill()

print("Missing order_date values:",
      df["order_date"].isna().sum())
Important: Forward fill uses the previous row's value. It is appropriate only when row order has meaning and the previous date is a reasonable replacement. Otherwise, investigate the missing dates or leave them missing.
4.5 Check remaining missing values
print("Missing values after imputation:")
print(df.isnull().sum())

print("\nTotal remaining missing values:",
      df.isnull().sum().sum())
4.6 Save the imputed dataset
df.to_csv("amazon_sales_cleaned.csv", index=False)
print("Saved: amazon_sales_cleaned.csv")
Task 5: Detect Outliers Using the IQR Method
IQR stands for Interquartile Range.
\[
IQR = Q3 - Q1
\]
- Q1: 25th percentile.
- Q3: 75th percentile.
- IQR: Difference between Q3 and Q1.
Outlier boundaries:
\[
Lower = Q1 - 1.5 \times IQR
\]
\[
Upper = Q3 + 1.5 \times IQR
\]
Values below the lower boundary or above the upper boundary are potential outliers.
5.1 Calculate IQR boundaries
numeric_columns = ["unit_price", "quantity", "rating"]

outlier_summary = []

for col in numeric_columns:
    q1 = df[col].quantile(0.25)
    q3 = df[col].quantile(0.75)
    iqr = q3 - q1

    lower_limit = q1 - 1.5 * iqr
    upper_limit = q3 + 1.5 * iqr

    outlier_count = (
        (df[col] < lower_limit) |
        (df[col] > upper_limit)
    ).sum()

    outlier_summary.append({
        "Column": col,
        "Q1": q1,
        "Q3": q3,
        "IQR": iqr,
        "Lower Limit": lower_limit,
        "Upper Limit": upper_limit,
        "Outlier Count": outlier_count
    })

outlier_summary_df = pd.DataFrame(outlier_summary)
display(outlier_summary_df)
5.2 Visualise outliers with boxplots
for col in numeric_columns:
    plt.figure(figsize=(8, 4))
    sns.boxplot(x=df[col])
    plt.title(f"Boxplot of {col}")
    plt.xlabel(col)
    plt.show()
Task 6: Remove or Cap Outliers Using IQR
6.1 Remove rows containing IQR outliers
This creates a separate dataset and does not overwrite the original df.
df_without_outliers = df.copy()

for col in numeric_columns:
    q1 = df_without_outliers[col].quantile(0.25)
    q3 = df_without_outliers[col].quantile(0.75)
    iqr = q3 - q1

    lower_limit = q1 - 1.5 * iqr
    upper_limit = q3 + 1.5 * iqr

    df_without_outliers = df_without_outliers[
        df_without_outliers[col].between(
            lower_limit, upper_limit
        )
    ]

print("Original rows:", len(df))
print("Rows after outlier removal:",
      len(df_without_outliers))
print("Rows removed:",
      len(df) - len(df_without_outliers))
6.2 Cap outliers using IQR (Winsorization)
Capping replaces extreme values with the calculated lower or upper boundary instead of deleting rows.
df_capped = df.copy()

for col in numeric_columns:
    q1 = df_capped[col].quantile(0.25)
    q3 = df_capped[col].quantile(0.75)
    iqr = q3 - q1

    lower_limit = q1 - 1.5 * iqr
    upper_limit = q3 + 1.5 * iqr

    df_capped[col] = df_capped[col].clip(
        lower=lower_limit,
        upper=upper_limit
    )

print("Outliers capped successfully!")
display(df_capped[numeric_columns].describe())
6.3 Save both versions
df_without_outliers.to_csv(
    "amazon_sales_no_outliers.csv",
    index=False
)

df_capped.to_csv(
    "amazon_sales_capped_outliers.csv",
    index=False
)

print("Both outlier-treatment datasets saved.")
Remove vs. Cap
Method	What happens?
Remove	Deletes rows containing outliers in the selected columns
Cap	Replaces extreme values with IQR boundary values
Decision: Keep both versions for comparison. IQR identifies statistical outliers, not necessarily incorrect records. A high-value sale may be genuine, so check business context before deleting it.
Task 7: Standardise Inconsistent String Values
The dataset contains inconsistent casing, spaces, abbreviations and text variations.
7.1 Remove leading, trailing and repeated spaces
string_columns = df.select_dtypes(
    include=["object", "string"]
).columns

for col in string_columns:
    df[col] = (
        df[col]
        .astype("string")
        .str.strip()
        .str.replace(r"\s+", " ", regex=True)
    )

print("Whitespace cleaning completed.")
7.2 Standardise casing
for col in ["product_name", "category", "order_status"]:
    df[col] = df[col].str.title()

df["sales_channel"] = df["sales_channel"].str.lower()

display(df[
    ["product_name", "category", "order_status", "sales_channel"]
].head(10))
7.3 Correct known product-name variations
Normalise text before mapping so that casing differences do not prevent a correction.
product_mapping = {
    "bt headphones": "Bluetooth Headphones",
    "w/mouse": "Wireless Mouse",
    "usb c cable": "USB-C Cable",
    "smartwatch": "Smart Watch"
}

product_key = (
    df["product_name"]
    .astype("string")
    .str.strip()
    .str.casefold()
)

df["product_name"] = product_key.map(product_mapping).fillna(
    df["product_name"]
)
7.4 Correct category abbreviations
category_mapping = {
    "elect.": "Electronics",
    "h&k": "Home & Kitchen",
    "fashn": "Fashion"
}

category_key = (
    df["category"]
    .astype("string")
    .str.strip()
    .str.casefold()
)

df["category"] = category_key.map(category_mapping).fillna(
    df["category"]
)
7.5 Correct order status variations
status_mapping = {
    "deliv.": "Delivered",
    "in transit": "Shipped",
    "cnl": "Cancelled"
}

status_key = (
    df["order_status"]
    .astype("string")
    .str.strip()
    .str.casefold()
)

df["order_status"] = status_key.map(status_mapping).fillna(
    df["order_status"]
)
7.6 Standardise sales channel abbreviations
channel_mapping = {
    "amz": "amazon",
    "amazon": "amazon"
}

channel_key = (
    df["sales_channel"]
    .astype("string")
    .str.strip()
    .str.casefold()
)

df["sales_channel"] = channel_key.map(channel_mapping).fillna(
    channel_key
)

df["sales_channel"] = df["sales_channel"].str.title()
7.7 Verify unique values
columns_to_check = [
    "product_name",
    "category",
    "order_status",
    "sales_channel"
]

for col in columns_to_check:
    print(f"\nUnique values in {col}:")
    print(sorted(df[col].dropna().unique()))
7.8 Save standardised dataset
df.to_csv("amazon_sales_standardised.csv", index=False)
print("Saved: amazon_sales_standardised.csv")
Examples of intended standardisation
Before cleaning	After cleaning
electronics	Electronics
ELECTRONICS	Electronics
bt headphones	Bluetooth Headphones
W/MOUSE	Wireless Mouse
Elect.	Electronics
H&K	Home & Kitchen
deliv.	Delivered
CNL	Cancelled
AMZ	Amazon
These are intended mappings. Verify the actual unique values in your dataset after running the code.
Task 8: Convert Data Types and Validate Dataset
# Ensure numeric columns have numeric data types
for col in ["unit_price", "quantity", "rating"]:
    df[col] = pd.to_numeric(df[col], errors="coerce")

# Ensure date column is datetime
df["order_date"] = pd.to_datetime(
    df["order_date"],
    errors="coerce"
)

print(df.dtypes)
8.1 Check duplicate order IDs
An order ID is expected to identify an order. Investigate duplicates before removing them.
duplicate_order_mask = df.duplicated(
    subset=["order_id"],
    keep=False
)

duplicate_orders = df.loc[
    duplicate_order_mask
].sort_values("order_id")

print("Rows with duplicate order IDs:",
      len(duplicate_orders))

display(duplicate_orders)
If the business rule confirms that only one row should exist per order_id, keep the first occurrence after reviewing the duplicate records:
df = df.drop_duplicates(
    subset=["order_id"],
    keep="first"
).copy()

print("Rows after duplicate order ID removal:", len(df))
Important: Do not automatically delete duplicate IDs if one order can legitimately contain multiple product-line records. Confirm the dataset's grain and business rules first.
8.2 Validate numeric values
print("Invalid or non-positive prices:",
      (df["unit_price"] <= 0).sum())

print("Invalid quantities:",
      (df["quantity"] <= 0).sum())

print("Ratings outside 1 to 5:",
      (~df["rating"].between(1, 5)).sum())
8.3 Final missing-value check
print("Final missing values:")
print(df.isnull().sum())

print("\nTotal remaining missing values:",
      df.isnull().sum().sum())
If any missing values remain, inspect them and decide whether they should be retained, corrected or imputed. Do not fill identifiers with arbitrary values.
Task 9: Document Cleaning Decisions in a Data Quality Log
A Data Quality Log records:
- The problem found.
- The affected column.
- The cleaning decision.
- The action taken.
- The status of the work.
9.1 Create the log
quality_log = [
    {
        "Issue": "Missing Values",
        "Column": "unit_price",
        "Problem": "Missing price values",
        "Cleaning_Decision": "Mean Imputation",
        "Action": "Replaced missing values with the column mean",
        "Status": "Applied"
    },
    {
        "Issue": "Missing Values",
        "Column": "quantity",
        "Problem": "Missing quantity values",
        "Cleaning_Decision": "Median Imputation",
        "Action": "Replaced missing values with the column median",
        "Status": "Applied"
    },
    {
        "Issue": "Missing or Invalid Ratings",
        "Column": "rating",
        "Problem": "Missing and invalid rating values",
        "Cleaning_Decision": "Validate range and median imputation",
        "Action": "Converted valid ratings and treated values outside 1–5 as missing",
        "Status": "Applied"
    },
    {
        "Issue": "Missing Values",
        "Column": "Categorical Columns",
        "Problem": "Missing text values",
        "Cleaning_Decision": "Mode Imputation",
        "Action": "Filled missing categorical values with the most frequent value",
        "Status": "Applied"
    },
    {
        "Issue": "Date Inconsistency",
        "Column": "order_date",
        "Problem": "Mixed date formats and missing dates",
        "Cleaning_Decision": "Datetime conversion and forward fill",
        "Action": "Parsed dates and forward-filled missing values where row order is meaningful",
        "Status": "Applied - verify business suitability"
    },
    {
        "Issue": "Whitespace",
        "Column": "String Columns",
        "Problem": "Leading, trailing and repeated spaces",
        "Cleaning_Decision": "String trimming",
        "Action": "Used strip() and whitespace replacement",
        "Status": "Applied"
    },
    {
        "Issue": "Inconsistent Casing",
        "Column": "Product, Category, Status and Channel",
        "Problem": "Uppercase and lowercase variations",
        "Cleaning_Decision": "Case standardisation",
        "Action": "Standardised text casing",
        "Status": "Applied"
    },
    {
        "Issue": "Short Forms and Typos",
        "Column": "Product, Category, Status and Channel",
        "Problem": "Abbreviations and known text variations",
        "Cleaning_Decision": "Explicit mapping",
        "Action": "Replaced known abbreviations with standard labels",
        "Status": "Applied - verify unique values"
    },
    {
        "Issue": "Outliers",
        "Column": "unit_price, quantity, rating",
        "Problem": "Potential extreme numeric values",
        "Cleaning_Decision": "IQR removal and capping comparison",
        "Action": "Created separate removed-outlier and capped datasets",
        "Status": "Applied - review business context"
    },
    {
        "Issue": "Duplicate IDs",
        "Column": "order_id",
        "Problem": "Repeated order identifiers",
        "Cleaning_Decision": "Investigate before deduplication",
        "Action": "Reviewed duplicate IDs and removed duplicates only if one row per order is required",
        "Status": "Review business rule"
    }
]

quality_log_df = pd.DataFrame(quality_log)

display(quality_log_df)
9.2 Export the Data Quality Log
quality_log_df.to_csv(
    "amazon_data_quality_log.csv",
    index=False
)

print("Saved: amazon_data_quality_log.csv")
print("Total documented issues:", len(quality_log_df))
Task 10: Export the Final Cleaned Dataset
Use the final DataFrame after the chosen cleaning, standardisation and duplicate-handling decisions.
df.to_csv(
    "amazon_sales_final_cleaned.csv",
    index=False
)

print("Final cleaned dataset saved successfully!")
print("Final dataset shape:", df.shape)
Task 11: Final Data Validation
print("FINAL DATA QUALITY CHECK")
print("-" * 40)

print("Rows:", df.shape[0])
print("Columns:", df.shape[1])
print("Duplicate order IDs:",
      df["order_id"].duplicated().sum())
print("Total missing cells:",
      df.isnull().sum().sum())
print("Invalid ratings:",
      (~df["rating"].between(1, 5)).sum())
print("\nData types:")
print(df.dtypes)

display(df.head())
Note: The exact final row count, remaining missing-value count and outlier counts depend on the dataset and the decisions applied. Record the values printed by your own notebook; do not copy assumed numbers.
4. Data Cleaning Summary and Generated Output Files
File	Description
amazon_sales_cleaned.csv	Dataset after missing-value treatment
amazon_sales_no_outliers.csv	Dataset after removing IQR outlier rows
amazon_sales_capped_outliers.csv	Dataset after capping IQR outliers
amazon_sales_standardised.csv	Dataset after text standardisation
amazon_sales_final_cleaned.csv	Final dataset after selected cleaning and validation
amazon_data_quality_log.csv	Structured log of data-quality issues and decisions
5. Important Pandas and Python Functions
Function / Method	Purpose
pd.read_csv()	Load CSV data
isnull().sum()	Count missing values by column
fillna()	Replace missing values
mean()	Calculate average
median()	Calculate middle value
mode()	Find most frequent value
ffill()	Forward-fill missing values
pd.to_numeric()	Convert values to numeric type
pd.to_datetime()	Convert values to datetime
quantile()	Calculate quartiles
clip()	Cap values at specified boundaries
str.strip()	Remove leading and trailing spaces
str.replace()	Replace text or whitespace patterns
str.title()	Convert text to title case
str.casefold()	Normalise text for case-insensitive matching
replace() / map()	Standardise known values
duplicated()	Identify duplicate records
drop_duplicates()	Remove duplicate records
to_csv()	Export a DataFrame to CSV
6. Git and GitHub Workflow
Run these commands from the root of your internship repository. Adjust the folder path if your repository uses a different structure.
git status
git switch -c feature/week-2-day-4-data-cleaning
git add Week2/Day4/
git commit -m "feat: complete week-2-day-4 amazon sales data cleaning"
git push -u origin feature/week-2-day-4-data-cleaning
After pushing, open GitHub and create a Pull Request from the new branch into the repository's main branch.
7. Pull Request Details
Title: Week 2 Day 4 – Amazon Sales Data Cleaning and Data Quality Log

Description:

Completed Week 2 Day 4 tasks using Python, Pandas and NumPy on the Amazon Sales Dirty Dataset.
Work Completed
- Identified and quantified missing values.
- Applied mean, median, mode and forward-fill imputation.
- Detected potential outliers using the IQR method.
- Created separate datasets for outlier removal and capping.
- Standardised inconsistent strings, casing and whitespace.
- Corrected known abbreviations and text variations.
- Converted date and numeric columns to appropriate data types.
- Investigated duplicate order IDs.
- Created and exported a Data Quality Log.
- Exported the final cleaned dataset.
Files Added
- day4_data_cleaning.ipynb
- cleaning_log.md
- amazon_data_quality_log.csv
- Cleaned CSV output files.
8. Project Folder Structure
week2/\n│\n├── Day3/\n│   ├── README.md\n│   ├── amazon.csv\n│   └── amazon_data_analysis.ipynb\n│\n└── Day4/\n    ├── cleaning_log.md\n    ├── amazon_sales_dirty_100_rows.csv\n    ├── day4_data_cleaning.ipynb\n    ├── amazon_data_quality_log.csv\n    └── cleaned_output/\n        ├── amazon_sales_imputed.csv\n        ├── amazon_sales_outliers_removed.csv\n        ├── amazon_sales_outliers_capped.csv\n        └── amazon_sales_cleaned.csv\n```

 

## 9. Conclusion

In Week 2 Day 4, I practised essential data-cleaning techniques using Python, Pandas and NumPy. I learned how to identify missing values, apply suitable imputation methods, detect potential outliers using IQR, standardise inconsistent text, correct data types, investigate duplicate identifiers and validate the final dataset.

I also created a Data Quality Log to document the issues found and the cleaning decisions made. These steps help improve data consistency, reliability and readiness for further analysis.

**Week 2 Day 4 Deliverables:** A cleaned Amazon Sales dataset, separate outlier


