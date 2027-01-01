# Week 4 - Day 4: Hypothesis Testing

## Project Overview

This project focuses on applying hypothesis testing concepts to real-world business scenarios using Python, Pandas, NumPy, Matplotlib, Seaborn, and SciPy.

The project covers formulating null and alternative hypotheses, performing one-sample and two-sample t-tests, interpreting p-values and confidence intervals, and understanding Type I and Type II errors.

The E-commerce dataset is used to analyze average order value, compare customer ratings between two branches, and evaluate delivery time against a business target.

**Learning Platform:** Cynaris Learning  
**Week:** 4  
**Day:** 4  
**Topic:** Hypothesis Testing  
**Dataset:** E-commerce Hypothesis Testing Dataset  
**Dataset File:** `ecommerce_hypothesis_testing.csv`

## 1. Learning Objectives

- Understand the fundamentals of hypothesis testing.
- Understand null and alternative hypotheses.
- Formulate hypotheses for business scenarios.
- Perform a One-Sample T-Test using SciPy.
- Perform a Two-Sample T-Test to compare two groups.
- Understand one-tailed and two-tailed tests.
- Interpret p-values and statistical significance.
- Calculate and interpret confidence intervals.
- Understand the significance level (alpha).
- Explain Type I and Type II errors.
- Understand the business consequences of statistical errors.
- Apply hypothesis testing to business decision-making.
- Learn Git and GitHub workflow.

## 2. Project Information

**Project Name:** E-commerce Hypothesis Testing Analysis

**Dataset Name:** `ecommerce_hypothesis_testing.csv`

**Programming Language:** Python

**Libraries Used:**

| Library | Purpose |
|---|---|
| Pandas | Data loading and data analysis |
| NumPy | Numerical calculations |
| Matplotlib | Data visualization |
| Seaborn | Statistical visualization |
| SciPy | Statistical hypothesis testing |
| Jupyter Notebook | Interactive analysis |

**Dataset Columns:**

- Order_ID
- Order_Date
- Customer_ID
- City
- Gender
- Product_Category
- Order_Value
- Delivery_Time
- Customer_Rating
- Branch
- Payment_Method

**Dataset Information:**

- Total Records: 500
- Total Columns: 11
- Dataset Type: Synthetic E-commerce Data
- Format: CSV

## 3. Hypothesis Testing and Explanations

### Task 1: Formulate Null and Alternative Hypotheses for 3 Business Scenarios

Formulated three business scenarios using null and alternative hypotheses.

**Scenario 1: Average Order Value Analysis**

Business Question:

Is the average order value significantly different from ₹1,000?

**Hypotheses:**

- Null Hypothesis (H₀): The average order value is equal to ₹1,000.
- Alternative Hypothesis (H₁): The average order value is different from ₹1,000.

Mathematical Representation:

\[
H_0:\mu=1000
\]

\[
H_1:\mu\neq1000
\]

**Test Type:** Two-Tailed One-Sample T-Test

**Column Used:** `Order_Value`

**Business Interpretation:**

This test helps determine whether the average customer spending differs significantly from the expected business target of ₹1,000.

**Scenario 2: Customer Rating Comparison Between Branches**

Business Question:

Is there a significant difference in average customer ratings between Branch A and Branch B?

**Hypotheses:**

- Null Hypothesis (H₀): Both branches have equal average customer ratings.
- Alternative Hypothesis (H₁): Both branches have different average customer ratings.

Mathematical Representation:

\[
H_0:\mu_A=\mu_B
\]

\[
H_1:\mu_A\neq\mu_B
\]

**Test Type:** Two-Tailed Independent Two-Sample T-Test

**Column Used:** `Customer_Rating`

**Grouping Column:** `Branch`

**Business Interpretation:**

This test helps identify whether customer satisfaction differs significantly between the two branches.

**Scenario 3: Delivery Time Analysis**

Business Question:

Is the average delivery time significantly less than 30 minutes?

**Hypotheses:**

- Null Hypothesis (H₀): Average delivery time is greater than or equal to 30 minutes.
- Alternative Hypothesis (H₁): Average delivery time is less than 30 minutes.

Mathematical Representation:

\[
H_0:\mu\geq30
\]

\[
H_1:\mu<30
\]

**Test Type:** Left-Tailed One-Sample T-Test

**Column Used:** `Delivery_Time`

**Business Interpretation:**

This test helps determine whether the business is meeting its delivery-time target of less than 30 minutes.

### Task 2: Run a One-Sample T-Test Using SciPy

Performed a One-Sample T-Test to compare the average order value against the expected business target of ₹1,000.

**Operation 1: Import Libraries and Load Dataset**

**Code:**

```python
import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
import seaborn as sns

from scipy import stats

df = pd.read_csv("ecommerce_hypothesis_testing.csv")

print(df.head())
print(df.shape)
print(df.info())
```

**Explanation:**

- `pandas`: Loads and processes the dataset.
- `numpy`: Supports numerical calculations.
- `matplotlib`: Creates visualizations.
- `seaborn`: Creates statistical charts.
- `scipy.stats`: Provides statistical testing functions.
- `pd.read_csv()`: Loads the CSV dataset.
- `df.shape`: Returns the number of rows and columns.
- `df.info()`: Displays dataset information and data types.

**Operation 2: Check Dataset Information**

```python
print("Missing Values:")
print(df.isnull().sum())

print("\nDescriptive Statistics:")
print(df.describe())

print("\nBranch Counts:")
print(df["Branch"].value_counts())
```

**Explanation:**

- `isnull().sum()`: Checks missing values.
- `describe()`: Displays descriptive statistics.
- `value_counts()`: Counts observations in each branch.

**Operation 3: Formulate Hypotheses**

```python
# Scenario 1: Average Order Value

H0 = "Average order value is equal to ₹1000"
H1 = "Average order value is different from ₹1000"

print("Null Hypothesis:", H0)
print("Alternative Hypothesis:", H1)
```

**Operation 4: Perform One-Sample T-Test**

```python
order_values = df["Order_Value"].dropna()

t_stat, p_value = stats.ttest_1samp(
    order_values,
    popmean=1000
)

alpha = 0.05

print("T-Statistic:", round(t_stat, 4))
print("P-Value:", round(p_value, 4))

if p_value < alpha:
    print("Reject the Null Hypothesis.")
    print("Average order value is significantly different from ₹1000.")
else:
    print("Fail to Reject the Null Hypothesis.")
    print("Insufficient evidence that average order value differs from ₹1000.")
```

**Explanation:**

- `ttest_1samp()`: Performs a one-sample t-test.
- `order_values`: Contains the order value observations.
- `popmean=1000`: Specifies the hypothesized population mean.
- `t_stat`: Represents the calculated t-statistic.
- `p_value`: Measures evidence against the null hypothesis.
- `alpha=0.05`: Sets the significance level to 5%.

**Operation 5: Calculate 95% Confidence Interval**

```python
confidence_level = 0.95

confidence_interval = stats.t.interval(
    confidence_level,
    df=len(order_values) - 1,
    loc=order_values.mean(),
    scale=stats.sem(order_values)
)

print("Sample Mean:", round(order_values.mean(), 2))

print(
    "95% Confidence Interval:",
    tuple(round(value, 2) for value in confidence_interval)
)
```

**Explanation:**

- `stats.t.interval()`: Calculates the confidence interval using the t-distribution.
- `confidence_level=0.95`: Specifies a 95% confidence level.
- `loc`: Represents the sample mean.
- `scale`: Represents the standard error of the mean.
- The confidence interval provides a range of plausible values for the population mean.

**Operation 6: Visualize Order Value Distribution**

```python
plt.figure(figsize=(10, 6))

sns.histplot(
    order_values,
    bins=20,
    kde=True
)

plt.axvline(
    1000,
    color="red",
    linestyle="--",
    label="Hypothesized Mean ₹1000"
)

plt.axvline(
    order_values.mean(),
    color="green",
    linestyle="--",
    label="Sample Mean"
)

plt.title("Order Value Distribution")
plt.xlabel("Order Value (INR)")
plt.ylabel("Frequency")
plt.legend()

plt.tight_layout()

plt.savefig(
    "Visualizations/order_value_distribution.png",
    dpi=300
)

plt.show()
```

**Business Interpretation:**

- The one-sample t-test evaluates whether the average order value differs from ₹1,000.
- The p-value determines whether the observed difference is statistically significant at the selected alpha level.
- The confidence interval helps understand the plausible range of the population average order value.

### Task 3: Run a Two-Sample T-Test to Compare Two Groups

Performed an independent Two-Sample T-Test to compare customer ratings between Branch A and Branch B.

**Operation 1: Separate Branch Data**

```python
branch_a = df[
    df["Branch"] == "Branch A"
]["Customer_Rating"].dropna()

branch_b = df[
    df["Branch"] == "Branch B"
]["Customer_Rating"].dropna()

print("Branch A Mean Rating:", branch_a.mean())
print("Branch B Mean Rating:", branch_b.mean())

print("Branch A Count:", len(branch_a))
print("Branch B Count:", len(branch_b))
```

**Explanation:**

- `branch_a`: Contains customer ratings from Branch A.
- `branch_b`: Contains customer ratings from Branch B.
- `dropna()`: Removes missing observations.
- `mean()`: Calculates average customer ratings.
- `len()`: Returns the number of observations.

**Operation 2: Formulate Hypotheses**

```python
H0 = "Average ratings of both branches are equal"
H1 = "Average ratings of both branches are different"

print("Null Hypothesis:", H0)
print("Alternative Hypothesis:", H1)
```

**Operation 3: Perform Two-Sample T-Test**

```python
t_stat, p_value = stats.ttest_ind(
    branch_a,
    branch_b,
    equal_var=False
)

alpha = 0.05

print("T-Statistic:", round(t_stat, 4))
print("P-Value:", round(p_value, 4))

if p_value < alpha:
    print("Reject the Null Hypothesis.")
    print("There is a significant difference between branch ratings.")
else:
    print("Fail to Reject the Null Hypothesis.")
    print("There is insufficient evidence of a difference.")
```

**Explanation:**

- `ttest_ind()`: Performs an independent two-sample t-test.
- `branch_a`: First independent group.
- `branch_b`: Second independent group.
- `equal_var=False`: Uses Welch's t-test, which does not assume equal population variances.
- `p_value`: Helps determine statistical significance.

**Operation 4: Calculate Confidence Interval for Difference Between Means**

```python
mean_a = branch_a.mean()
mean_b = branch_b.mean()

difference = mean_a - mean_b

var_a = branch_a.var(ddof=1)
var_b = branch_b.var(ddof=1)

n_a = len(branch_a)
n_b = len(branch_b)

standard_error = np.sqrt(
    var_a / n_a + var_b / n_b
)

df_welch = (
    (var_a / n_a + var_b / n_b) ** 2
    /
    (
        (var_a / n_a) ** 2 / (n_a - 1)
        +
        (var_b / n_b) ** 2 / (n_b - 1)
    )
)

critical_value = stats.t.ppf(
    0.975,
    df_welch
)

margin_error = critical_value * standard_error

lower_limit = difference - margin_error
upper_limit = difference + margin_error

print("Mean Difference:", round(difference, 4))

print(
    "95% Confidence Interval:",
    (round(lower_limit, 4), round(upper_limit, 4))
)
```

**Explanation:**

- `difference`: Difference between the two sample means.
- `standard_error`: Standard error of the mean difference.
- `df_welch`: Welch-Satterthwaite degrees of freedom.
- `stats.t.ppf()`: Calculates the critical t-value.
- `margin_error`: Calculates the confidence interval margin.

**Interpretation:**

- If the confidence interval contains zero, the result does not show a statistically significant difference at the corresponding two-sided 5% level.
- If the confidence interval does not contain zero, the difference is statistically significant at that level.

**Operation 5: Visualize Branch Ratings**

```python
plt.figure(figsize=(9, 6))

sns.boxplot(
    data=df,
    x="Branch",
    y="Customer_Rating"
)

plt.title("Customer Rating Comparison Between Branches")
plt.xlabel("Branch")
plt.ylabel("Customer Rating")

plt.tight_layout()

plt.savefig(
    "Visualizations/branch_rating_boxplot.png",
    dpi=300
)

plt.show()
```

**Operation 6: Visualize Average Ratings**

```python
branch_means = df.groupby(
    "Branch"
)["Customer_Rating"].mean()

plt.figure(figsize=(8, 6))

branch_means.plot(
    kind="bar",
    rot=0
)

plt.title("Average Customer Rating by Branch")
plt.xlabel("Branch")
plt.ylabel("Average Rating")

plt.tight_layout()

plt.savefig(
    "Visualizations/branch_average_rating.png",
    dpi=300
)

plt.show()
```

**Business Interpretation:**

- The two-sample t-test compares average customer ratings between two branches.
- Welch's t-test is useful when equal population variances cannot be assumed.
- The confidence interval estimates the plausible difference between branch averages.
- Results can support customer satisfaction analysis and branch performance evaluation.

### Task 4: Perform a Left-Tailed One-Sample T-Test for Delivery Time

Evaluated whether the average delivery time is significantly less than the business target of 30 minutes.

**Operation 1: Select Delivery Time Data**

```python
delivery_times = df["Delivery_Time"].dropna()

print("Average Delivery Time:", delivery_times.mean())
print("Total Observations:", len(delivery_times))
```

**Operation 2: Formulate Hypotheses**

\[
H_0:\mu\geq30
\]

\[
H_1:\mu<30
\]

**Operation 3: Perform One-Sample T-Test**

```python
t_stat, two_sided_p = stats.ttest_1samp(
    delivery_times,
    popmean=30
)

# Convert the two-sided p-value to a left-tailed p-value
if t_stat < 0:
    p_value = two_sided_p / 2
else:
    p_value = 1 - (two_sided_p / 2)

alpha = 0.05

print("T-Statistic:", round(t_stat, 4))
print("Left-Tailed P-Value:", round(p_value, 4))

if p_value < alpha:
    print("Reject the Null Hypothesis.")
    print("There is evidence that average delivery time is below 30 minutes.")
else:
    print("Fail to Reject the Null Hypothesis.")
    print("There is insufficient evidence that average delivery time is below 30 minutes.")
```

**Explanation:**

- `ttest_1samp()`: Calculates the one-sample t-statistic and two-sided p-value.
- The p-value is converted to a left-tailed value because the alternative hypothesis is that the mean is less than 30.
- `alpha=0.05`: Sets the significance level.
- A p-value below 0.05 provides evidence that the average delivery time is below 30 minutes.

**Operation 4: Visualize Delivery Time Distribution**

```python
plt.figure(figsize=(10, 6))

sns.histplot(
    delivery_times,
    bins=20,
    kde=True
)

plt.axvline(
    30,
    color="red",
    linestyle="--",
    label="30 Minute Target"
)

plt.axvline(
    delivery_times.mean(),
    color="green",
    linestyle="--",
    label="Average Delivery Time"
)

plt.title("Delivery Time Distribution")
plt.xlabel("Delivery Time (Minutes)")
plt.ylabel("Frequency")
plt.legend()

plt.tight_layout()

plt.savefig(
    "Visualizations/delivery_time_distribution.png",
    dpi=300
)

plt.show()
```

**Business Interpretation:**

- The test evaluates whether average delivery time is below the 30-minute target.
- A statistically significant result supports the conclusion that average delivery time is below the target.
- The result can help evaluate delivery performance and operational efficiency.

### Task 5: Interpret P-Values and Confidence Intervals

Hypothesis testing uses p-values and confidence intervals to evaluate statistical evidence.

**P-Value Interpretation:**

- If p-value is less than 0.05, reject the null hypothesis.
- If p-value is greater than or equal to 0.05, fail to reject the null hypothesis.
- A smaller p-value indicates stronger evidence against the null hypothesis.
- A p-value is not the probability that the null hypothesis is true.

**Significance Level:**

\[
\alpha=0.05
\]

The significance level represents the chosen threshold for the Type I error rate under the null hypothesis.

**Confidence Interval Interpretation:**

- A 95% confidence interval provides a range of plausible population parameter values.
- For a one-sample two-sided test, if the hypothesized mean is outside the 95% confidence interval, the null hypothesis is rejected at the corresponding 5% significance level.
- For a two-sample test, if the confidence interval for the mean difference contains zero, the difference is not statistically significant at the corresponding two-sided 5% level.

**P-Value Decision Table:**

| Condition | Decision |
|---|---|
| p-value < 0.05 | Reject Null Hypothesis |
| p-value ≥ 0.05 | Fail to Reject Null Hypothesis |

**Important Note:**

Failing to reject the null hypothesis does not prove that the null hypothesis is true. It means the available data does not provide sufficient evidence against it.

### Task 6: Explain Type I and Type II Errors with Business Consequences

Hypothesis testing can lead to two types of decision errors.

**Type I Error (False Positive)**

A Type I error occurs when the null hypothesis is actually true, but we reject it.

**Example:**

A company concludes that a new marketing campaign increases sales when the campaign actually has no real effect.

**Business Consequences:**

- Unnecessary marketing expenses.
- Incorrect business decisions.
- Wasted company resources.
- Reduced profitability.

**Type II Error (False Negative)**

A Type II error occurs when the null hypothesis is false, but we fail to reject it.

**Example:**

A company concludes that a new delivery process has no significant improvement when it actually reduces delivery time.

**Business Consequences:**

- Missing business opportunities.
- Failure to adopt useful improvements.
- Continued operational inefficiency.
- Loss of competitive advantage.

**Comparison Table:**

| Error Type | Meaning | Business Consequence |
|---|---|---|
| Type I Error | Rejecting a true null hypothesis | False business conclusion |
| Type II Error | Failing to reject a false null hypothesis | Missing a real improvement |

**Important Statistical Terms:**

| Term | Meaning |
|---|---|
| Alpha (α) | Probability threshold for Type I error |
| Beta (β) | Probability of Type II error |
| Statistical Power | Probability of correctly rejecting a false null hypothesis |
| Power Formula | 1 - β |

**Business Interpretation:**

- Type I errors can lead to unnecessary spending and incorrect decisions.
- Type II errors can cause businesses to miss valuable opportunities.
- Choosing an appropriate significance level and adequate sample size helps improve decision-making.

## 4. Statistical Analysis Summary

Completed hypothesis testing analysis using the E-commerce dataset.

**Operations Summary:**

| Statistical Operation | Function | Purpose |
|---|---|---|
| Dataset Loading | `pd.read_csv()` | Loads dataset |
| Missing Value Check | `isnull().sum()` | Checks missing values |
| Descriptive Statistics | `describe()` | Summarizes numerical data |
| One-Sample T-Test | `ttest_1samp()` | Compares sample mean with target |
| Two-Sample T-Test | `ttest_ind()` | Compares two independent groups |
| Welch's T-Test | `equal_var=False` | Compares groups without equal variance assumption |
| P-Value | `pvalue` | Evaluates statistical evidence |
| Confidence Interval | `stats.t.interval()` | Estimates population mean range |
| Critical Value | `stats.t.ppf()` | Calculates critical t-value |
| Histogram | `sns.histplot()` | Displays data distribution |
| Box Plot | `sns.boxplot()` | Compares group distributions |
| Group Mean | `groupby().mean()` | Calculates branch averages |

### Generated Outputs

| Output | Purpose |
|---|---|
| Order value distribution | Displays order value frequency |
| One-sample t-test result | Tests average order value |
| 95% confidence interval | Estimates average order value range |
| Branch rating box plot | Compares customer ratings |
| Branch average rating chart | Displays branch average ratings |
| Two-sample t-test result | Tests difference between branch ratings |
| Delivery time distribution | Displays delivery time frequency |
| Delivery time t-test result | Tests delivery target |

### Data Processing Steps

1. Imported required Python libraries.
2. Loaded the E-commerce hypothesis testing dataset.
3. Explored dataset structure and columns.
4. Checked missing values.
5. Calculated descriptive statistics.
6. Formulated three business hypotheses.
7. Performed a one-sample t-test for average order value.
8. Calculated a 95% confidence interval.
9. Visualized order value distribution.
10. Separated customer ratings by branch.
11. Performed Welch's two-sample t-test.
12. Calculated confidence interval for the difference between branch means.
13. Visualized branch ratings using a box plot.
14. Compared average branch ratings.
15. Performed a left-tailed one-sample t-test for delivery time.
16. Visualized delivery time distribution.
17. Interpreted p-values and confidence intervals.
18. Explained Type I and Type II errors.
19. Documented business consequences of statistical errors.
20. Saved analysis results and visualizations.

## 5. Important Python Functions and Methods

| Function / Method | Description |
|---|---|
| `pd.read_csv()` | Loads CSV dataset |
| `df.head()` | Displays first records |
| `df.shape` | Returns dataset dimensions |
| `df.info()` | Displays dataset information |
| `df.describe()` | Displays descriptive statistics |
| `df.isnull().sum()` | Checks missing values |
| `dropna()` | Removes missing observations |
| `mean()` | Calculates average |
| `value_counts()` | Counts category observations |
| `groupby()` | Groups data by category |
| `stats.ttest_1samp()` | Performs one-sample t-test |
| `stats.ttest_ind()` | Performs independent two-sample t-test |
| `stats.t.interval()` | Calculates confidence interval |
| `stats.t.ppf()` | Calculates t critical value |
| `stats.sem()` | Calculates standard error |
| `stats.t.cdf()` | Calculates t-distribution cumulative probability |
| `np.sqrt()` | Calculates square root |
| `sns.histplot()` | Creates histogram |
| `sns.boxplot()` | Creates box plot |
| `plt.axvline()` | Adds vertical reference line |
| `plt.savefig()` | Saves visualization |
| `plt.show()` | Displays chart |
| `round()` | Rounds numerical values |

## 6. Git and GitHub Workflow

Used Git and GitHub for version control, project management, and submitting completed internship tasks.

### Step 1: Check Git Status

```bash
git status
```

**Explanation:** Checks modified, untracked, and staged files.

### Step 2: Create Feature Branch

```bash
git checkout -b feature/week-4-day-4
```

**Explanation:** Creates and switches to the Week 4 Day 4 feature branch.

If the branch already exists, use:

```bash
git checkout feature/week-4-day-4
```

### Step 3: Add Project Files

```bash
git add .
```

**Explanation:** Adds all new and modified files to the staging area.

### Step 4: Commit Changes

```bash
git commit -m "feat: hypothesis-testing week-4-day-4 complete"
```

**Explanation:** Saves the staged changes with a meaningful commit message.

### Step 5: Push to GitHub

```bash
git push -u origin feature/week-4-day-4
```

**Explanation:** Pushes the feature branch to the remote GitHub repository.

### Step 6: Create Pull Request

1. Open your GitHub repository.
2. Select Pull Requests.
3. Click New Pull Request.
4. Select base branch: `main`.
5. Select compare branch: `feature/week-4-day-4`.
6. Click Create Pull Request.
7. Add the PR title and description.
8. Submit the Pull Request for review.

## 7. Pull Request Details

**PR Title:**

Week 4 Day 4 - Hypothesis Testing

**PR Description:**

### Overview

Completed Week 4 Day 4 Hypothesis Testing practical tasks using Python, SciPy, and the E-commerce dataset.

### Tasks Completed

- Loaded and explored the E-commerce dataset.
- Formulated null and alternative hypotheses for three business scenarios.
- Performed a One-Sample T-Test using SciPy.
- Compared average order value against the ₹1,000 target.
- Calculated a 95% confidence interval.
- Performed a Two-Sample T-Test to compare Branch A and Branch B ratings.
- Used Welch's t-test without assuming equal variances.
- Calculated a confidence interval for the difference between branch means.
- Performed a left-tailed One-Sample T-Test for delivery time.
- Interpreted p-values and statistical significance.
- Explained confidence intervals.
- Explained Type I and Type II errors.
- Documented business consequences of statistical errors.
- Created statistical visualizations.
- Used Git and GitHub for version control.

### Deliverables

- `README.md`
- `ecommerce_hypothesis_testing.csv`
- `hypothesis_tests.ipynb`
- `order_value_distribution.png`
- `branch_rating_boxplot.png`
- `branch_average_rating.png`
- `delivery_time_distribution.png`

### Learning Outcome

Learned how to apply hypothesis testing concepts to business scenarios using Python and SciPy.

Practiced formulating null and alternative hypotheses, performing one-sample and two-sample t-tests, interpreting p-values and confidence intervals, and understanding statistical significance.

Also learned the difference between Type I and Type II errors and their potential business consequences.

Improved practical understanding of statistical testing, business analysis, and data-driven decision-making.

**Status:** Ready for Review

## 8. Project Folder Structure

```text
week4/
│
└── day4/
    │
    ├── README.md
    │
    ├── Rawdata/
    │   └── ecommerce_hypothesis_testing.csv
    │
    ├── Analysis/
    │   └── hypothesis_tests.ipynb
    │
    └── Visualizations/
        ├── order_value_distribution.png
        ├── branch_rating_boxplot.png
        ├── branch_average_rating.png
        └── delivery_time_distribution.png
```

**Note:** Save the dataset, notebook, and generated charts in their respective folders. The file paths used in the notebook should match this folder structure.

## 9. Conclusion

This project helped me understand and apply hypothesis testing concepts using Python on an E-commerce dataset.

I learned how to formulate null and alternative hypotheses for different business scenarios and perform one-sample and two-sample t-tests using SciPy.

I also practiced interpreting p-values, calculating confidence intervals, and evaluating statistical significance using a 5% significance level.

Additionally, I learned about Type I and Type II errors and their possible consequences in business decision-making.

These practical exercises improved my understanding of statistical analysis, hypothesis testing, business interpretation, and data-driven decision-making.

**Week 4 Day 4: Hypothesis Testing – Completed.**