# Week 2 - Day 6: Data Governance – Quality, Contracts & Great Expectations

## Project Overview

This project focuses on data governance, data quality management, and automated data validation using Python, Pandas, and Great Expectations.

It covers applying the six DAMA-DMBOK data quality dimensions, identifying missing and duplicate records, validating business rules, creating automated Great Expectations checks, drafting YAML data contracts, and understanding data classification and security.

The project uses sales transaction data to identify data quality issues and prepare reliable, consistent, and trustworthy data for BI dashboard reporting.

**Learning Platform:** Cynaris Learning  
**Week:** 2  
**Day:** 6  
**Topic:** Data Governance – Quality, Contracts & Great Expectations  
**Libraries:** Pandas, NumPy, Great Expectations  
**Additional Technologies:** YAML, HTML, Git, GitHub

## 1. Learning Objectives

- Understand the importance of data governance.
- Understand the six DAMA-DMBOK data quality dimensions.
- Learn data quality assessment using Python and Pandas.
- Identify missing values and duplicate records.
- Understand data accuracy, consistency, timeliness, uniqueness, and validity.
- Clean and prepare sales data for analysis.
- Install and configure Great Expectations.
- Create automated data quality expectations.
- Validate required columns and business rules.
- Inject intentional data quality errors and verify their detection.
- Draft a YAML data contract between producer and consumer.
- Understand PII and data classification.
- Learn data masking and tokenization concepts.
- Generate a data quality scorecard.
- Create an HTML validation report.
- Learn Git and GitHub workflow.

## 2. Project Information

**Project Name:** Sales Data Governance and Quality Validation

**Dataset Name:** `sales_data.csv`

**Notebook Name:** `data_quality_analysis.ipynb`

**Data Contract:** `data-contract-sales.yaml`

**Scorecard:** `data_quality_scorecard.md`

**Validation Report:** `great_expectations_validation.html`

**Programming Language:** Python

**Libraries Used:**

| Library / Technology | Purpose |
|---|---|
| Pandas | Data loading, cleaning and analysis |
| NumPy | Numerical operations and validation |
| Great Expectations | Automated data quality validation |
| YAML | Defining data contracts |
| HTML | Creating validation reports |
| Git | Version control |
| GitHub | Project hosting and collaboration |

**Data Used:**

- Sales transaction data
- Customer identifiers
- Order dates
- Product and category information
- Quantity and pricing information
- Discount and sales amounts
- Cost and profit information
- Payment modes and order statuses

**Dataset Columns:**

`Order_ID`, `Customer_ID`, `Order_Date`, `Product`, `Category`, `Quantity`, `Unit_Price`, `Discount_Percent`, `Sales_Amount`, `Cost`, `Profit`, `Payment_Mode`, `Order_Status`

## 3. Data Governance and Quality Analysis

### Task 1: Understand the Six DAMA-DMBOK Data Quality Dimensions

Studied and applied six important data quality dimensions to the sales dataset.

**Dimension 1: Completeness**

Checks whether required fields contain missing or NULL values.

**Example:**

```python
print(df.isnull().sum())
```

**Explanation:**

- `isnull()`: Identifies missing values.
- `sum()`: Counts missing values in each column.
- Helps identify incomplete records.

**Dimension 2: Accuracy**

Checks whether values are reasonable and follow expected business rules.

**Example:**

```python
print("Invalid Quantity:", (df["Quantity"] <= 0).sum())
print("Invalid Unit Price:", (df["Unit_Price"] < 0).sum())
```

**Explanation:**

- Checks for zero or negative quantities.
- Identifies negative unit prices.
- Helps detect suspicious numerical values.

**Dimension 3: Consistency**

Checks whether related fields follow consistent business rules.

**Example:**

```python
print("Invalid Profit Records:",
      (df["Profit"] != df["Sales_Amount"] - df["Cost"]).sum())
```

**Explanation:**

- Compares profit with sales amount minus cost.
- Helps identify inconsistent financial calculations.
- Apply this rule only if the dataset uses this exact profit formula.

**Dimension 4: Timeliness**

Checks whether data is available within the agreed refresh schedule.

**Example:**

```python
print("Latest Order Date:", df["Order_Date"].max())
```

**Explanation:**

- Identifies the latest order date.
- Helps understand the date coverage of the dataset.
- Actual freshness should be checked using ingestion or refresh timestamps.

**Dimension 5: Uniqueness**

Checks whether records contain duplicate identifiers.

**Example:**

```python
print("Duplicate Rows:", df.duplicated().sum())

print("Duplicate Order IDs:",
      df["Order_ID"].duplicated().sum())
```

**Explanation:**

- `duplicated()`: Identifies duplicate records or values.
- Helps detect repeated order identifiers.
- Duplicate Order_ID values should be investigated before removal.

**Dimension 6: Validity**

Checks whether values follow the required format and acceptable ranges.

**Example:**

```python
print("Invalid Discounts:",
      ((df["Discount_Percent"] < 0) |
       (df["Discount_Percent"] > 100)).sum())
```

**Explanation:**

- Checks whether discounts are between 0 and 100.
- Helps identify invalid business values.
- Supports reliable data validation.

### Task 2: Load and Clean Sales Dataset

Loaded the sales dataset using Pandas and performed initial data cleaning.

**Operation 1: Import Libraries**

```python
import pandas as pd
import numpy as np
```

**Explanation:**

- `pandas`: Used for data manipulation and analysis.
- `numpy`: Used for numerical operations.

**Operation 2: Load CSV Dataset**

```python
df = pd.read_csv("data/sales_data.csv")

print("Dataset Shape:", df.shape)

df.head()
```

**Explanation:**

- `pd.read_csv()`: Loads the CSV file.
- `df.shape`: Returns the number of rows and columns.
- `df.head()`: Displays the first five records.

**Operation 3: Inspect Dataset Information**

```python
df.info()

print("\nColumn Names:")
print(df.columns.tolist())
```

**Explanation:**

- `df.info()`: Displays data types and non-null counts.
- `df.columns`: Returns column names.
- Helps understand dataset structure.

**Operation 4: Check Missing Values**

```python
print("Missing Values:")
print(df.isnull().sum())

print("\nMissing Value Percentage:")
print((df.isnull().mean() * 100).round(2))
```

**Explanation:**

- Identifies missing values.
- Calculates missing value percentages.
- Helps decide how to handle incomplete records.

**Operation 5: Remove Duplicate Records**

```python
df = df.drop_duplicates()

print("Dataset Shape After Cleaning:", df.shape)
```

**Explanation:**

- `drop_duplicates()`: Removes exact duplicate rows.
- Prevents repeated records from affecting analysis.
- Duplicate business identifiers should be investigated separately.

**Operation 6: Clean Text Columns**

```python
text_columns = [
    "Order_ID",
    "Customer_ID",
    "Product",
    "Category",
    "Payment_Mode",
    "Order_Status"
]

for col in text_columns:
    df[col] = df[col].astype("string").str.strip()
```

**Explanation:**

- Converts selected columns into string data types.
- `str.strip()`: Removes unnecessary leading and trailing spaces.
- Improves consistency in text values.

**Operation 7: Convert Date and Numeric Columns**

```python
df["Order_Date"] = pd.to_datetime(
    df["Order_Date"],
    errors="coerce"
)

numeric_columns = [
    "Quantity",
    "Unit_Price",
    "Discount_Percent",
    "Sales_Amount",
    "Cost",
    "Profit"
]

for col in numeric_columns:
    df[col] = pd.to_numeric(
        df[col],
        errors="coerce"
    )
```

**Explanation:**

- `pd.to_datetime()`: Converts dates into datetime format.
- `pd.to_numeric()`: Converts values into numeric types.
- `errors="coerce"`: Converts invalid values into missing values for investigation.

**Operation 8: Save Cleaned Dataset**

```python
df.to_csv(
    "data/sales_data_cleaned.csv",
    index=False
)

print("Cleaned dataset saved successfully!")
```

**Explanation:**

- `to_csv()`: Saves the cleaned dataset.
- `index=False`: Prevents Pandas from adding an extra index column.
- Creates a separate cleaned CSV file.

### Task 3: Create Great Expectations Validation Checks

Used Great Expectations to prepare automated data quality validation rules for the sales dataset.

**Expected Validation Checks:**

| No. | Column | Validation Rule |
|---|---|---|
| 1 | Order_ID | Values must not be NULL |
| 2 | Customer_ID | Values must not be NULL |
| 3 | Order_ID | Values must be unique |
| 4 | Quantity | Values must be greater than or equal to 1 |
| 5 | Unit_Price | Values must be greater than or equal to 0 |
| 6 | Discount_Percent | Values must be between 0 and 100 |
| 7 | Sales_Amount | Values must be greater than or equal to 0 |
| 8 | Order_Date | Values must contain valid dates |

**Explanation:**

- Great Expectations helps automate data quality checks.
- Expectations define rules for acceptable data.
- Validation results identify records that do not meet those rules.
- Results can be used to improve data reliability.

### Task 4: Inject Intentional Data Quality Errors

Introduced three intentional data quality errors in a separate test dataset to verify whether validation rules can detect them.

**Planned Error Examples:**

1. Missing required Order_ID.
2. Invalid negative Quantity.
3. Discount_Percent greater than 100.

**Purpose:**

- Test automated validation rules.
- Confirm that invalid data is detected.
- Understand how validation failures are reported.
- Avoid modifying the original source dataset.

**Expected Result:**

The validation suite should detect all three injected errors through the corresponding expectations.

### Task 5: Create YAML Data Contract

Created `data-contract-sales.yaml` to define the agreement between the data producer and the BI dashboard consumer.

**Data Contract Information:**

| Field | Details |
|---|---|
| Contract ID | sales-data-contract-v1 |
| Producer | Self |
| Consumer | BI Dashboard |
| Dataset | Sales |
| Version | 1.0.0 |
| Specification | 0.9.3 |
| Refresh SLA | Within 24 hours |

**Data Contract Includes:**

- Dataset information.
- Field names and data types.
- Required field definitions.
- Unique identifier requirements.
- Numeric validation rules.
- Data quality requirements.
- Data classification.
- Security and masking recommendations.

**File Name:** `data-contract-sales.yaml`

### Task 6: Identify PII and Data Classification

Reviewed sales dataset columns to understand internal identifiers and data protection requirements.

**Data Classification:**

| Field | Classification |
|---|---|
| Customer_ID | Confidential internal identifier |
| Order_ID | Internal business identifier |
| Sales_Amount | Internal business data |
| Cost | Internal business data |
| Profit | Internal business data |
| Product | Internal business data |
| Payment_Mode | Internal business data |

**Security Measures:**

- Restrict access to customer identifiers.
- Mask Customer_ID in shared dashboards.
- Apply access control policies.
- Avoid exposing confidential identifiers publicly.
- Review data classification according to organisational policy.

**Masking Example:**

```python
df["Customer_ID_Masked"] = (
    df["Customer_ID"]
    .astype("string")
    .str.replace(r".(?=.{4})", "*", regex=True)
)
```

**Explanation:**

- Creates a separate masked identifier column.
- Keeps the last four characters visible.
- Helps reduce exposure of internal identifiers in shared reports.

### Task 7: Create Data Quality Scorecard

Created `data_quality_scorecard.md` to document the quality assessment of the sales dataset.

**Scorecard Includes:**

- Dataset overview.
- Six DAMA-DMBOK dimensions.
- Data quality assessment rules.
- Missing and duplicate value checks.
- Data quality issue tracking.
- Quality score summary.
- Recommendations.
- Data security and classification.

**Quality Score Formula:**

```text
Quality Score =
(Passed Records / Total Records) × 100
```

**Overall Score:**

Calculated using the average of the six dimension scores.

Actual scores should be entered after running the validation checks.

### Task 8: Generate HTML Validation Report

Created `great_expectations_validation.html` as a professional HTML report template for presenting data quality results.

**Report Includes:**

- Validation overview.
- Overall quality scorecard.
- Six DAMA quality dimensions.
- Great Expectations validation checks.
- Data quality issue log.
- Governance notes.
- Recommendations and next actions.

**Purpose:**

To present data quality validation results in a clear and structured dashboard-style report.

Actual PASS/FAIL results must be added after executing the validation suite.

## 4. Data Governance and Quality Analysis Summary

Completed or prepared the following data governance activities:

**Operations Summary:**

| Operation | Purpose |
|---|---|
| Data Loading | Loads sales CSV using Pandas |
| Data Profiling | Inspects dataset structure |
| Missing Value Analysis | Identifies incomplete records |
| Duplicate Detection | Identifies repeated records |
| Data Cleaning | Standardises text, dates and numeric values |
| Completeness | Checks required values |
| Accuracy | Checks reasonable business values |
| Consistency | Checks related business rules |
| Timeliness | Reviews data freshness |
| Uniqueness | Checks duplicate identifiers |
| Validity | Checks formats and value ranges |
| Great Expectations | Automates validation |
| YAML Data Contract | Defines producer-consumer agreement |
| Data Classification | Identifies sensitive identifiers |
| Scorecard | Documents quality assessment |
| HTML Report | Presents validation findings |

### Generated Output

| Output | Purpose |
|---|---|
| `sales_data_cleaned.csv` | Stores cleaned sales records |
| `data-contract-sales.yaml` | Defines data contract |
| `data_quality_scorecard.md` | Documents data quality assessment |
| `great_expectations_validation.html` | Presents validation report |
| `data_quality_analysis.ipynb` | Contains analysis and validation work |

### Data Processing Steps

1. Imported Pandas and NumPy.
2. Loaded `sales_data.csv`.
3. Inspected dataset structure and data types.
4. Checked missing values and duplicates.
5. Cleaned text, date and numeric columns.
6. Saved the cleaned dataset.
7. Studied six DAMA-DMBOK data quality dimensions.
8. Prepared eight Great Expectations checks.
9. Planned three intentional data quality errors for testing.
10. Created a YAML data contract.
11. Identified and classified internal identifiers.
12. Prepared a data quality scorecard.
13. Created an HTML validation report template.

## 5. Important Pandas and Data Quality Functions

| Function / Method | Description |
|---|---|
| `pd.read_csv()` | Loads CSV data |
| `df.head()` | Displays first five rows |
| `df.info()` | Displays dataset information |
| `df.shape` | Returns dataset dimensions |
| `df.columns` | Returns column names |
| `df.isnull()` | Identifies missing values |
| `df.isnull().sum()` | Counts missing values |
| `df.duplicated()` | Identifies duplicate records |
| `df.drop_duplicates()` | Removes exact duplicate rows |
| `pd.to_datetime()` | Converts values into datetime |
| `pd.to_numeric()` | Converts values into numeric types |
| `str.strip()` | Removes leading and trailing spaces |
| `df.to_csv()` | Exports data to CSV |
| Great Expectations | Defines and validates data expectations |

## 6. Git and GitHub Workflow

Used Git and GitHub for version control, project management, and submitting the completed internship tasks.

### Step 1: Check Git Status

```bash
git status
```

**Explanation:** Checks modified, untracked, and staged files in the repository.

### Step 2: Create Feature Branch

```bash
git checkout -b feature/week-2-day-6
```

**Explanation:** Creates a new feature branch for Week 2 Day 6 tasks and switches to it.

### Step 3: Add Project Files

```bash
git add .
```

**Explanation:** Adds all new and modified project files to the staging area.

### Step 4: Commit Changes

```bash
git commit -m "feat: data-governance-quality-contracts-great-expectations-week-2-day-6"
```

**Explanation:** Saves the staged changes with a meaningful commit message.

### Step 5: Push to GitHub

```bash
git push -u origin feature/week-2-day-6
```

**Explanation:** Pushes the feature branch and its commits to the remote GitHub repository.

### Step 6: Create Pull Request

1. Open your GitHub repository.
2. Select Pull Requests.
3. Click New Pull Request.
4. Select the base branch: `main`.
5. Select the compare branch: `feature/week-2-day-6`.
6. Click Create Pull Request.
7. Add the PR title and description.
8. Submit the Pull Request for review.

## 7. Pull Request Details

**PR Title:**

Week 2 Day 6 - Data Governance, Quality, Contracts & Great Expectations

**PR Description:**

### Overview

Worked on Week 2 Day 6 Data Governance tasks using Python, Pandas and Great Expectations.

### Tasks Completed / Prepared

- Studied the six DAMA-DMBOK data quality dimensions.
- Loaded and inspected the sales dataset using Pandas.
- Checked missing values and duplicate records.
- Performed data cleaning and type conversions.
- Prepared automated Great Expectations validation checks.
- Planned intentional data quality error testing.
- Created a YAML data contract between producer and BI dashboard consumer.
- Identified and classified internal customer identifiers.
- Prepared data masking recommendations.
- Created a data quality scorecard.
- Designed a professional HTML validation report template.
- Used Git and GitHub for version control and project submission.

### Deliverables

- `README.md`
- `data_quality_analysis.ipynb`
- `sales_data.csv`
- `sales_data_cleaned.csv`
- `data-contract-sales.yaml`
- `data_quality_scorecard.md`
- `great_expectations_validation.html`

### Learning Outcome

Learned how to evaluate data quality using the six DAMA-DMBOK dimensions and prepare sales data for reliable analytics.

Also gained practical understanding of data cleaning, automated validation, YAML data contracts, data classification, masking, and data quality reporting.

**Status:** In Progress – Final validation results pending.

## 8. Project Folder Structure

```text
week2/
│
└── day6/
    │
    ├── data/
    │   ├── sales_data.csv
    │   └── sales_data_cleaned.csv
    │
    ├── data_quality_analysis.ipynb
    ├── data-contract-sales.yaml
    ├── data_quality_scorecard.md
    ├── great_expectations_validation.html
    └── README.md
```

**Note:** The validation report is currently a template. Update it with actual Great Expectations results before final submission. Keep the original CSV unchanged when testing intentional errors.

## 9. Conclusion

This project focuses on data governance, data quality management, and automated validation using Python, Pandas, and Great Expectations.

I learned how to assess sales data using six DAMA-DMBOK quality dimensions, identify missing and duplicate records, clean datasets, define data contracts, and understand data classification and security.

I also prepared a data quality scorecard and an HTML validation report to document the quality assessment process.

These activities improve my understanding of reliable data management, data governance practices, and preparing trustworthy data for BI dashboard reporting.

**Week 2 Day 6: Data Governance – Quality, Contracts & Great Expectations – In Progress.**