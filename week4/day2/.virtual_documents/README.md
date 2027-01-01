# Week 4 - Day 2: Probability and Sampling Distribution Analysis

## Project Overview

This project focuses on applying probability and statistical distribution concepts to real-world Blinkit sales data using Python, Pandas, NumPy, Matplotlib, and Seaborn.

The project covers calculating basic probabilities using a contingency table, understanding the Normal Distribution and the 68-95-99.7 rule, simulating a Binomial Distribution using NumPy, and explaining the Central Limit Theorem (CLT) through sampling simulations.

The Blinkit sales dataset is used to understand delivery probabilities, customer order patterns, sales distribution, and sampling behavior through statistical analysis.

**Learning Platform:** Cynaris Learning  
**Week:** 4  
**Day:** 2  
**Topic:** Probability and Sampling Distributions  
**Dataset:** Blinkit Sales Dataset  
**Dataset File:** `Blinkit_Sales_Data_200_Rows.csv`

## 1. Learning Objectives

- Understand the fundamentals of probability.
- Calculate basic probabilities using a contingency table.
- Understand joint probability and conditional probability.
- Create and interpret a contingency table.
- Understand the Normal Distribution.
- Apply the 68-95-99.7 empirical rule.
- Calculate mean and standard deviation.
- Visualize sales distribution using histograms.
- Simulate a Binomial Distribution using NumPy.
- Understand success probability and number of trials.
- Explain the Central Limit Theorem.
- Perform repeated random sampling simulations.
- Understand sampling distributions and standard error.
- Interpret statistical results for business reporting.
- Learn Git and GitHub workflow.

## 2. Project Information

**Project Name:** Blinkit Probability and Sampling Distribution Analysis

**Dataset Name:** `Blinkit_Sales_Data_200_Rows.csv`

**Programming Language:** Python

**Libraries Used:**

| Library | Purpose |
|---|---|
| Pandas | Data loading and data analysis |
| NumPy | Probability and statistical calculations |
| Matplotlib | Data visualization |
| Seaborn | Statistical visualization |
| Jupyter Notebook | Interactive analysis |

**Dataset Columns:**

- Order_ID
- Order_Date
- Order_Time
- City
- State
- Outlet_ID
- Outlet_Type
- Outlet_Size
- Item_ID
- Item_Identifier
- Item_Type
- Item_Fat_Content
- Item_Visibility
- Item_Weight
- Item_MRP
- Quantity
- Discount_Percent
- Sales
- Delivery_Fee
- Total_Amount
- Rating
- Delivery_Time_Min
- Payment_Method
- Order_Status
- Customer_Type

## 3. Statistical Analysis and Explanations

### Task 1: Calculate Basic Probabilities Using a Contingency Table

Calculated delivery probability, joint probability, and conditional probability using the Blinkit sales dataset.

**Operation 1: Import Libraries and Load Dataset**

**Code:**

```python
import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
import seaborn as sns

df = pd.read_csv("Rawdata/Blinkit_Sales_Data_200_Rows.csv")

print(df.head())
print(df.shape)
print(df.info())
```

**Explanation:**

- `pandas`: Loads and processes the dataset.
- `numpy`: Supports numerical calculations.
- `matplotlib`: Creates visualizations.
- `seaborn`: Creates statistical charts.
- `pd.read_csv()`: Loads the Blinkit CSV dataset.
- `df.shape`: Returns the number of rows and columns.

**Operation 2: Create a Contingency Table**

```python
contingency_table = pd.crosstab(
    df["Customer_Type"],
    df["Order_Status"],
    margins=True
)

print("Contingency Table:")
print(contingency_table)
```

**Explanation:**

- `pd.crosstab()`: Creates a frequency table between two categorical variables.
- `Customer_Type`: Represents customer categories.
- `Order_Status`: Represents order delivery status.
- `margins=True`: Adds row and column totals.

**Contingency Table Result:**

| Customer Type | Cancelled | Delivered | Returned | Total |
|---|---:|---:|---:|---:|
| New | 2 | 63 | 2 | 67 |
| Premium | 2 | 57 | 3 | 62 |
| Returning | 3 | 66 | 2 | 71 |
| Total | 7 | 186 | 7 | 200 |

**Operation 3: Calculate Basic Probability**

```python
total_orders = len(df)

delivered_orders = (
    df["Order_Status"] == "Delivered"
).sum()

probability_delivered = (
    delivered_orders / total_orders
)

print(
    "Probability of Delivery:",
    round(probability_delivered, 4)
)

print(
    "Delivery Percentage:",
    round(probability_delivered * 100, 2),
    "%"
)
```

**Explanation:**

- Probability measures the likelihood of an event occurring.
- Delivered orders represent successful delivery events.
- Total orders represent all observations.
- The probability formula is:

\[
P(A)=\frac{\text{Favourable Outcomes}}{\text{Total Outcomes}}
\]

**Result:**

- Total orders: 200
- Delivered orders: 186
- Probability of delivery: 0.93
- Delivery percentage: 93%

**Operation 4: Calculate Joint Probability**

```python
premium_orders = (
    df["Customer_Type"] == "Premium"
)

delivered = (
    df["Order_Status"] == "Delivered"
)

joint_probability = (
    (premium_orders & delivered).sum()
    / total_orders
)

print(
    "Joint Probability:",
    round(joint_probability, 4)
)

print(
    "Joint Probability Percentage:",
    round(joint_probability * 100, 2),
    "%"
)
```

**Explanation:**

- Joint probability calculates the probability of two events happening together.
- Event A: Order is delivered.
- Event B: Customer type is Premium.
- The formula is:

\[
P(A \cap B)=\frac{\text{Delivered Premium Orders}}{\text{Total Orders}}
\]

**Result:**

- Delivered Premium orders: 57
- Total orders: 200
- Joint probability: 0.285
- Joint probability percentage: 28.5%

**Operation 5: Calculate Conditional Probability**

```python
premium_total = premium_orders.sum()

delivered_premium = (
    (premium_orders & delivered).sum()
)

conditional_probability = (
    delivered_premium / premium_total
)

print(
    "Conditional Probability:",
    round(conditional_probability, 4)
)

print(
    "Premium Customer Delivery Rate:",
    round(conditional_probability * 100, 2),
    "%"
)
```

**Explanation:**

- Conditional probability measures the likelihood of an event when another event is already known to have occurred.
- It calculates the delivery rate among Premium customers.
- The formula is:

\[
P(A|B)=\frac{P(A \cap B)}{P(B)}
\]

**Result:**

- Premium customers: 62
- Delivered Premium orders: 57
- Conditional probability: 0.9194
- Premium customer delivery rate: 91.94%

**Operation 6: Visualize the Contingency Table**

```python
plt.figure(figsize=(10, 6))

sns.heatmap(
    contingency_table.iloc[:-1, :-1],
    annot=True,
    fmt="d",
    cmap="Blues"
)

plt.title("Customer Type vs Order Status")
plt.xlabel("Order Status")
plt.ylabel("Customer Type")

plt.tight_layout()

plt.savefig(
    "Visualizations/contingency_table_heatmap.png",
    dpi=300
)

plt.show()
```

**Explanation:**

- `sns.heatmap()`: Creates a heatmap.
- `annot=True`: Displays values inside the cells.
- `fmt="d"`: Displays integer values.
- `cmap="Blues"`: Applies a blue color gradient.
- The visualization helps compare order statuses across customer categories.

**Business Interpretation:**

- Overall delivery probability is 93%.
- Premium customers have an observed delivery rate of 91.94%.
- Joint probability of an order being both Premium and Delivered is 28.5%.
- The contingency table helps compare customer categories and order outcomes.

**Note:** These results describe the 200 records in the available dataset and should not automatically be treated as Blinkit's overall business performance.

### Task 2: Plot Normal Distribution and Identify the 68-95-99.7 Rule

Used the `Sales` column to understand the distribution of sales values and demonstrate the empirical rule.

**Operation 1: Calculate Mean and Standard Deviation**

```python
sales = df["Sales"].dropna()

mean_sales = sales.mean()
std_sales = sales.std()

print("Mean Sales:", round(mean_sales, 2))
print("Standard Deviation:", round(std_sales, 2))
```

**Explanation:**

- Mean represents the average sales value.
- Standard deviation measures how far values typically spread around the mean.
- These values are used to calculate the empirical rule ranges.

**Operation 2: Calculate the 68-95-99.7 Rule**

```python
within_1_std = (
    (sales >= mean_sales - std_sales) &
    (sales <= mean_sales + std_sales)
).mean() * 100

within_2_std = (
    (sales >= mean_sales - 2 * std_sales) &
    (sales <= mean_sales + 2 * std_sales)
).mean() * 100

within_3_std = (
    (sales >= mean_sales - 3 * std_sales) &
    (sales <= mean_sales + 3 * std_sales)
).mean() * 100

print("Within 1 Standard Deviation:",
      round(within_1_std, 2), "%")

print("Within 2 Standard Deviations:",
      round(within_2_std, 2), "%")

print("Within 3 Standard Deviations:",
      round(within_3_std, 2), "%")
```

**Explanation:**

The empirical rule describes the approximate percentage of observations within standard deviation ranges for a normal distribution.

| Range | Expected Percentage |
|---|---:|
| Mean ± 1 Standard Deviation | 68% |
| Mean ± 2 Standard Deviations | 95% |
| Mean ± 3 Standard Deviations | 99.7% |

**Operation 3: Plot Sales Distribution**

```python
plt.figure(figsize=(12, 6))

sns.histplot(
    sales,
    bins=30,
    kde=True,
    stat="density",
    color="skyblue",
    edgecolor="black"
)

plt.axvline(
    mean_sales,
    color="red",
    linestyle="--",
    label="Mean"
)

for i in [1, 2, 3]:
    plt.axvline(
        mean_sales + i * std_sales,
        linestyle="--",
        label=f"+{i} SD"
    )

    plt.axvline(
        mean_sales - i * std_sales,
        linestyle="--",
        label=f"-{i} SD"
    )

plt.title("Normal Distribution Analysis of Blinkit Sales")
plt.xlabel("Sales Amount")
plt.ylabel("Density")
plt.legend()

plt.tight_layout()

plt.savefig(
    "Visualizations/normal_distribution.png",
    dpi=300
)

plt.show()
```

**Explanation:**

- `sns.histplot()`: Creates a sales distribution histogram.
- `kde=True`: Displays a smooth density curve.
- `stat="density"`: Scales the histogram to density.
- `plt.axvline()`: Displays mean and standard deviation boundaries.
- `savefig()`: Saves the chart as a PNG image.

**Distribution Interpretation:**

- A normal distribution is approximately symmetrical and bell-shaped.
- The mean represents the center of the distribution.
- Standard deviation measures the spread.
- The empirical rule is most appropriate when the distribution is approximately normal.

**Business Interpretation:**

- Helps understand the spread of sales values.
- Helps identify unusually high or low sales observations.
- Supports sales analysis and forecasting.
- Helps understand how sales values are distributed around the average.

**Note:** The 68-95-99.7 rule is a theoretical approximation for normally distributed data. Actual Blinkit sales data may not follow a perfect normal distribution, so observed percentages can differ.

### Task 3: Simulate a Binomial Distribution Using NumPy

Simulated a Binomial Distribution using the observed delivery probability from the Blinkit dataset.

**Operation 1: Calculate Delivery Probability**

```python
delivery_probability = (
    df["Order_Status"] == "Delivered"
).mean()

print(
    "Delivery Probability:",
    round(delivery_probability, 4)
)

print(
    "Delivery Percentage:",
    round(delivery_probability * 100, 2),
    "%"
)
```

**Explanation:**

- Delivered orders are treated as successful outcomes.
- Cancelled and Returned orders are treated as unsuccessful delivery outcomes for this demonstration.
- The observed delivery probability is 0.93.

**Operation 2: Perform Binomial Simulation**

```python
import numpy as np

n = 10
simulations = 10000

np.random.seed(42)

results = np.random.binomial(
    n=n,
    p=delivery_probability,
    size=simulations
)

print("First 20 Simulations:", results[:20])

print(
    "Average Delivered Orders:",
    round(results.mean(), 2)
)

print(
    "Theoretical Expected Successes:",
    round(n * delivery_probability, 2)
)
```

**Explanation:**

- `np.random.binomial()`: Generates random outcomes from a Binomial Distribution.
- `n=10`: Represents 10 orders in each simulation.
- `p=0.93`: Represents the probability of successful delivery.
- `size=10000`: Performs 10,000 simulations.
- `np.random.seed(42)`: Makes the random simulation reproducible.
- `n * p`: Calculates the expected number of successful deliveries.

**Operation 3: Visualize Binomial Distribution**

```python
counts = np.bincount(
    results,
    minlength=n + 1
)

probabilities = counts / simulations

plt.figure(figsize=(10, 6))

plt.bar(
    range(n + 1),
    probabilities,
    edgecolor="black",
    color="skyblue"
)

plt.title("Binomial Distribution - Blinkit Orders")
plt.xlabel("Number of Delivered Orders (Out of 10)")
plt.ylabel("Simulated Probability")

plt.xticks(range(n + 1))

for i, value in enumerate(probabilities):
    plt.text(
        i,
        value + 0.002,
        f"{value:.3f}",
        ha="center",
        fontsize=8
    )

plt.tight_layout()

plt.savefig(
    "Visualizations/binomial_distribution.png",
    dpi=300
)

plt.show()

print("Binomial Simulation Completed!")
```

**Explanation:**

- `np.bincount()`: Counts how often each delivery outcome occurs.
- `counts / simulations`: Calculates simulated probabilities.
- `plt.bar()`: Creates the Binomial Distribution chart.
- X-axis represents the number of delivered orders out of 10.
- Y-axis represents the simulated probability.

**Simulation Results:**

Using the observed delivery probability of 0.93, 10 orders per simulation, 10,000 simulations, and random seed 42:

| Delivered Orders | Simulated Probability |
|---:|---:|
| 5 | 0.01% |
| 6 | 0.30% |
| 7 | 2.19% |
| 8 | 12.11% |
| 9 | 36.30% |
| 10 | 49.09% |

The average simulated delivered orders are approximately 9.32, while the theoretical expected number is 9.30.

**Business Interpretation:**

- Binomial simulation estimates the number of successful deliveries across a fixed number of orders.
- It helps understand possible delivery outcomes.
- It can support delivery planning and operational analysis.
- It provides a way to model uncertainty in order delivery outcomes.

**Note:** A Binomial Distribution assumes a fixed number of trials, the same success probability for each trial, and independent trials. This simulation is a simplified model based on the observed delivery rate.

### Task 4: Explain the Central Limit Theorem with a Sampling Simulation

Applied the Central Limit Theorem using repeated random sampling from the Blinkit `Total_Amount` column.

**Operation 1: Prepare Data and Calculate Population Statistics**

```python
data = df["Total_Amount"].dropna().values

population_mean = np.mean(data)
population_std = np.std(data, ddof=1)

print("Total Records:", len(data))
print("Population Mean:", round(population_mean, 2))
print("Population Standard Deviation:",
      round(population_std, 2))
```

**Explanation:**

- `Total_Amount`: Represents the total order amount.
- `np.mean()`: Calculates the average total order amount.
- `np.std()`: Calculates the standard deviation.
- `ddof=1`: Uses sample standard deviation.

**Operation 2: Perform Sampling Simulation**

```python
sample_sizes = [5, 10, 30, 50]

number_of_simulations = 10000

rng = np.random.default_rng(42)

sampling_results = {}

for n in sample_sizes:

    sample_means = []

    for i in range(number_of_simulations):

        sample = rng.choice(
            data,
            size=n,
            replace=True
        )

        sample_means.append(np.mean(sample))

    sampling_results[n] = np.array(sample_means)

print("Sampling Simulation Completed!")
```

**Explanation:**

- `sample_sizes`: Defines different sample sizes.
- `number_of_simulations`: Performs 10,000 repeated samples.
- `rng.choice()`: Randomly selects observations from the dataset.
- `replace=True`: Allows sampling with replacement.
- `np.mean()`: Calculates the mean of each sample.
- `sampling_results`: Stores the sample means for each sample size.

**Operation 3: Calculate Sampling Distribution Statistics**

```python
for n in sample_sizes:

    means = sampling_results[n]

    theoretical_se = (
        population_std / np.sqrt(n)
    )

    print("\nSample Size:", n)

    print(
        "Mean of Sample Means:",
        round(means.mean(), 2)
    )

    print(
        "Standard Deviation of Sample Means:",
        round(means.std(ddof=1), 2)
    )

    print(
        "Theoretical Standard Error:",
        round(theoretical_se, 2)
    )
```

**Explanation:**

- Mean of sample means should be close to the original population mean.
- Standard deviation of sample means measures the spread of the sampling distribution.
- Standard error estimates the spread using:

\[
SE=\frac{\sigma}{\sqrt{n}}
\]

Where:

- SE = Standard Error
- σ = Population standard deviation
- n = Sample size

**Operation 4: Visualize Sampling Distributions**

```python
fig, axes = plt.subplots(
    2, 2,
    figsize=(13, 9)
)

for ax, n in zip(
    axes.flatten(),
    sample_sizes
):

    sns.histplot(
        sampling_results[n],
        bins=40,
        kde=True,
        ax=ax,
        color="skyblue"
    )

    ax.axvline(
        population_mean,
        color="red",
        linestyle="--",
        label="Population Mean"
    )

    ax.set_title(
        f"Sampling Distribution (Sample Size = {n})"
    )

    ax.set_xlabel("Sample Mean of Total Amount")
    ax.set_ylabel("Frequency")
    ax.legend()

plt.suptitle(
    "Central Limit Theorem - Blinkit Sales Dataset",
    fontsize=15
)

plt.tight_layout()

plt.savefig(
    "Visualizations/central_limit_theorem.png",
    dpi=300
)

plt.show()
```

**Explanation:**

- `plt.subplots()`: Creates multiple plots.
- `sns.histplot()`: Displays the distribution of sample means.
- `kde=True`: Adds a smooth density curve.
- `axvline()`: Shows the original dataset mean.
- Different plots represent different sample sizes.

**Operation 5: Visualize Original Data Distribution**

```python
plt.figure(figsize=(10, 5))

sns.histplot(
    data,
    bins=25,
    kde=True,
    color="orange"
)

plt.title("Original Distribution of Total Amount")
plt.xlabel("Total Amount")
plt.ylabel("Frequency")

plt.tight_layout()

plt.savefig(
    "Visualizations/original_total_amount_distribution.png",
    dpi=300
)

plt.show()
```

**Explanation:**

- Displays the original distribution of total order amounts.
- Helps compare the original data distribution with the sampling distributions.
- Shows how sample means behave as sample size increases.

**Central Limit Theorem Explanation:**

The Central Limit Theorem states that the distribution of sample means tends to become approximately normal as the sample size increases, provided standard conditions are satisfied.

**Sampling Distribution Observations:**

| Sample Size | Expected Behavior |
|---:|---|
| 5 | Sample means have a relatively wide spread |
| 10 | Spread becomes smaller |
| 30 | Distribution of sample means tends to become more concentrated |
| 50 | Sample means generally have an even smaller spread |

**Business Interpretation:**

- Helps estimate average order value using random samples.
- Helps understand the reliability of sample-based reports.
- Helps compare average order values.
- Supports statistical analysis and business forecasting.
- Demonstrates why larger samples generally provide more stable sample averages.

**Note:** The 200 available records are treated as an empirical population for this demonstration. Sampling is performed with replacement. A sample size of 30 is a common practical guideline, not a universal guarantee of normality.

## 4. Statistical Analysis Summary

Completed probability and sampling distribution analysis using the Blinkit sales dataset.

**Operations Summary:**

| Statistical Operation | Function | Purpose |
|---|---|---|
| Contingency Table | `pd.crosstab()` | Analyzes categorical variables |
| Basic Probability | `sum() / len()` | Calculates event probability |
| Joint Probability | Boolean conditions | Calculates probability of two events together |
| Conditional Probability | Probability ratio | Calculates probability under a condition |
| Mean | `mean()` | Calculates average |
| Standard Deviation | `std()` | Measures data spread |
| Normal Distribution | `sns.histplot()` | Visualizes sales distribution |
| Empirical Rule | Mean ± SD | Studies 68-95-99.7 rule |
| Binomial Simulation | `np.random.binomial()` | Simulates successful outcomes |
| Sampling Simulation | `rng.choice()` | Generates random samples |
| Standard Error | `std / sqrt(n)` | Measures sampling variability |
| Sampling Distribution | `sns.histplot()` | Visualizes sample means |

### Generated Outputs

| Output | Purpose |
|---|---|
| Contingency table | Compares customer types and order statuses |
| Basic probability results | Calculates delivery probability |
| Joint probability | Measures combined event probability |
| Conditional probability | Measures Premium customer delivery rate |
| Contingency heatmap | Visualizes customer and order status relationships |
| Normal distribution chart | Shows sales distribution |
| Empirical rule results | Measures observations within standard deviation ranges |
| Binomial simulation | Simulates delivery outcomes |
| Binomial distribution chart | Visualizes simulated probabilities |
| Sampling simulation | Generates sample means |
| Central Limit Theorem chart | Compares sampling distributions |
| Original data distribution | Shows total order amount distribution |

### Data Processing Steps

1. Imported required Python libraries.
2. Loaded the Blinkit sales dataset.
3. Created a contingency table using Customer Type and Order Status.
4. Calculated basic delivery probability.
5. Calculated joint probability.
6. Calculated conditional probability.
7. Created a contingency table heatmap.
8. Calculated mean and standard deviation of Sales.
9. Calculated the 68-95-99.7 empirical rule percentages.
10. Created a sales distribution histogram.
11. Simulated a Binomial Distribution using NumPy.
12. Visualized simulated delivery probabilities.
13. Prepared Total_Amount for sampling simulation.
14. Generated repeated random samples.
15. Calculated sample means and standard errors.
16. Visualized sampling distributions for different sample sizes.
17. Saved analysis results and visualizations.

## 5. Important Python Functions and Methods

| Function / Method | Description |
|---|---|
| `pd.read_csv()` | Loads CSV dataset |
| `pd.crosstab()` | Creates a contingency table |
| `len()` | Returns the number of records |
| `sum()` | Calculates total matching observations |
| `mean()` | Calculates average |
| `std()` | Calculates standard deviation |
| `np.mean()` | Calculates NumPy mean |
| `np.std()` | Calculates NumPy standard deviation |
| `np.sqrt()` | Calculates square root |
| `np.random.binomial()` | Simulates Binomial Distribution |
| `np.random.seed()` | Sets a reproducible random seed |
| `np.random.default_rng()` | Creates a random number generator |
| `rng.choice()` | Selects random observations |
| `np.bincount()` | Counts occurrences of integer values |
| `sns.histplot()` | Creates histogram |
| `sns.heatmap()` | Creates heatmap |
| `plt.subplots()` | Creates multiple plots |
| `plt.axvline()` | Adds a vertical reference line |
| `plt.savefig()` | Saves visualization |
| `plt.show()` | Displays charts |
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
git checkout -b feature/week-4-day-2
```

**Explanation:** Creates and switches to the Week 4 Day 2 feature branch.

### Step 3: Add Project Files

```bash
git add .
```

**Explanation:** Adds all new and modified files to the staging area.

### Step 4: Commit Changes

```bash
git commit -m "feat: probability-and-sampling-distribution-analysis week-4-day-2"
```

**Explanation:** Saves the staged changes with a meaningful commit message.

### Step 5: Push to GitHub

```bash
git push -u origin feature/week-4-day-2
```

**Explanation:** Pushes the feature branch to the remote GitHub repository.

### Step 6: Create Pull Request

1. Open your GitHub repository.
2. Select Pull Requests.
3. Click New Pull Request.
4. Select base branch: `main`.
5. Select compare branch: `feature/week-4-day-2`.
6. Click Create Pull Request.
7. Add the PR title and description.
8. Submit the Pull Request for review.

## 7. Pull Request Details

**PR Title:**

Week 4 Day 2 - Probability and Sampling Distribution Analysis

**PR Description:**

### Overview

Completed Week 4 Day 2 Statistics practical tasks using Python and the Blinkit sales dataset.

### Tasks Completed

- Loaded and explored the Blinkit sales dataset.
- Created a contingency table using Customer Type and Order Status.
- Calculated basic delivery probability.
- Calculated joint probability.
- Calculated conditional probability.
- Visualized categorical relationships using a heatmap.
- Calculated mean and standard deviation of Sales.
- Applied the 68-95-99.7 empirical rule.
- Created a sales distribution histogram.
- Simulated a Binomial Distribution using NumPy.
- Visualized simulated delivery probabilities.
- Explained the Central Limit Theorem.
- Performed repeated sampling simulations.
- Compared sample means for different sample sizes.
- Calculated standard errors.
- Created sampling distribution visualizations.
- Saved analysis results and visualizations.
- Used Git and GitHub for version control.

### Deliverables

- `README.md`
- `Blinkit_Sales_Data_200_Rows.csv`
- Probability analysis code / notebook
- `contingency_table_heatmap.png`
- `normal_distribution.png`
- `binomial_distribution.png`
- `central_limit_theorem.png`
- `original_total_amount_distribution.png`

### Learning Outcome

Learned how to apply probability and sampling distribution concepts to real-world Blinkit sales data.

Practiced calculating basic, joint, and conditional probabilities using contingency tables. Understood the Normal Distribution and empirical rule, performed Binomial Distribution simulations using NumPy, and explored the Central Limit Theorem through repeated sampling.

Improved practical understanding of probability, statistical simulation, data visualization, and business interpretation using Python.

**Status:** Ready for Review

## 8. Project Folder Structure

```text
week4/
│
└── Day2/
    │
    ├── README.md
    │
    ├── Rawdata/
    │   └── Blinkit_Sales_Data_200_Rows.csv
    │
    ├── Analysis/
    │   └── probability_analysis.ipynb
    │
    └── Visualizations/
        ├── contingency_table_heatmap.png
        ├── normal_distribution.png
        ├── binomial_distribution.png
        ├── central_limit_theorem.png
        └── original_total_amount_distribution.png
```

**Note:** Save the dataset, notebook, and generated charts in their respective folders. The file paths used in the code should match this folder structure.

## 9. Conclusion

This project helped me understand and apply probability and sampling distribution concepts using Python on a real-world Blinkit sales dataset.

I learned how to calculate basic probability, joint probability, and conditional probability using contingency tables. I also practiced analyzing sales distributions using the Normal Distribution and the 68-95-99.7 empirical rule.

Additionally, I performed Binomial Distribution simulations using NumPy to estimate possible delivery outcomes. I explored the Central Limit Theorem through repeated sampling and understood how sample means become more concentrated as sample size increases.

These practical exercises improved my understanding of probability, statistical simulation, sampling distributions, data visualization, and business reporting.

**Week 4 Day 2: Statistics – Completed.**