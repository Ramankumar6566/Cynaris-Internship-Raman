# Data Quality Scorecard

## 1. Project Information

| Field | Details |
|---|---|
| Project | Sales Data Quality Analysis |
| Week | Week 2 |
| Day | Day 6 |
| Dataset | sales_data.csv |
| Producer | Self |
| Consumer | BI Dashboard |
| Tools | Python, Pandas, Jupyter Notebook |
| Framework | DAMA-DMBOK Data Quality Dimensions |

## 2. Dataset Overview

**Dataset:** `sales_data.csv`

**Columns:**
- Order_ID
- Customer_ID
- Order_Date
- Product
- Category
- Quantity
- Unit_Price
- Discount_Percent
- Sales_Amount
- Cost
- Profit
- Payment_Mode
- Order_Status

## 3. Six DAMA Data Quality Dimensions

| Dimension | Description | Validation Method | Score |
|---|---|---|---|
| Completeness | Required values should not be missing. | Check NULL values. | Pending |
| Accuracy | Values should be within expected business ranges. | Validate Quantity, Price and Sales Amount. | Pending |
| Consistency | Data should follow consistent business rules. | Check Sales, Cost and Profit relationships. | Pending |
| Timeliness | Order dates should be valid and data should meet refresh SLA. | Validate Order_Date and refresh time. | Pending |
| Uniqueness | Order records should not contain duplicate Order_ID values. | Check duplicate Order_ID. | Pending |
| Validity | Values should follow correct formats and rules. | Check dates, numeric values and discounts. | Pending |

## 4. Data Quality Assessment

| Quality Check | Expected Rule | Actual Result |
|---|---|---|
| Missing Values | Required columns should not contain NULL. | Pending |
| Duplicate Records | No duplicate records. | Pending |
| Duplicate Order_ID | Order_ID should be unique. | Pending |
| Invalid Quantity | Quantity must be greater than 0. | Pending |
| Invalid Unit_Price | Unit_Price must be greater than or equal to 0. | Pending |
| Invalid Discount | Discount must be between 0 and 100. | Pending |
| Invalid Sales Amount | Sales_Amount must be greater than or equal to 0. | Pending |
| Invalid Order_Date | Order_Date must contain valid dates. | Pending |

## 5. Data Quality Score Summary

| Dimension | Score |
|---|---|
| Completeness | Pending |
| Accuracy | Pending |
| Consistency | Pending |
| Timeliness | Pending |
| Uniqueness | Pending |
| Validity | Pending |
| **Overall Score** | **Pending** |

**Scoring Method:**

Quality Score = (Passed Records / Total Records) × 100

Overall Score = Average of the six dimension scores.

*Note: Actual scores will be calculated after running the validation checks. Do not enter assumed scores.*

## 6. Data Quality Issues

The following issues will be investigated:

1. Missing values in required columns.
2. Duplicate Order_ID values.
3. Invalid date formats.
4. Negative or zero quantities.
5. Negative prices or sales amounts.
6. Discount percentages outside the valid range.
7. Inconsistent sales, cost and profit calculations.

## 7. Recommendations

- Remove duplicate records after verification.
- Handle missing values based on business requirements.
- Convert date columns into proper datetime format.
- Validate numeric columns before analysis.
- Apply business rules to detect invalid sales records.
- Use Great Expectations to automate data quality validation.
- Maintain a data contract between the producer and BI dashboard.
- Mask Customer_ID in shared reports and restrict access.

## 8. Data Governance and Security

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
- Restrict access to sensitive identifiers.
- Mask Customer_ID in shared dashboards.
- Follow data access policies.
- Avoid exposing internal business data publicly.

## 9. Final Conclusion

This project evaluates the quality of the sales dataset using six DAMA-DMBOK dimensions: Completeness, Accuracy, Consistency, Timeliness, Uniqueness and Validity.

Python and Pandas are used for data cleaning and validation. Great Expectations is used to automate data quality checks.

The final objective is to prepare reliable, consistent and accurate sales data for BI dashboard reporting.

**Project Status:** In Progress

**Final Quality Score:** Pending Validation
