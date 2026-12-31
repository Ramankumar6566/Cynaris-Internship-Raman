# Week 4 - Day 3: Regression Analysis

## Project Overview

This project focuses on applying correlation and regression analysis concepts to real-world Flipkart sales data using Python, Pandas, NumPy, Matplotlib, Seaborn, SciPy, and Scikit-learn.

The project covers calculating Pearson and Spearman correlation coefficients, visualizing relationships between numerical variables using heatmaps and scatter matrices, building a Simple Linear Regression model, evaluating model performance using R², MAE, and RMSE, and analyzing residuals to understand regression assumptions.

The Flipkart sales dataset is used to understand the relationship between total order amount and profit through statistical analysis and predictive modeling.

**Learning Platform:** Cynaris Learning  
**Week:** 4  
**Day:** 3  
**Topic:** Regression Analysis  
**Dataset:** Flipkart Sales Dataset  
**Dataset File:** `Flipkart_Sales_Data(1).csv`

## 1. Learning Objectives

- Understand the fundamentals of correlation and regression.
- Calculate Pearson correlation coefficients.
- Calculate Spearman correlation coefficients.
- Understand the difference between correlation and causation.
- Create and interpret correlation matrices.
- Visualize correlations using heatmaps.
- Create scatter matrices to understand relationships between variables.
- Build a Simple Linear Regression model using Scikit-learn.
- Understand independent and dependent variables.
- Split data into training and testing sets.
- Interpret regression coefficients and intercepts.
- Evaluate model performance using R².
- Calculate Mean Absolute Error (MAE).
- Calculate Root Mean Squared Error (RMSE).
- Visualize actual and predicted values.
- Plot and analyze regression residuals.
- Understand basic regression assumptions.
- Learn Git and GitHub workflow.

## 2. Project Information

**Project Name:** Flipkart Correlation and Regression Analysis

**Dataset Name:** `Flipkart_Sales_Data(1).csv`

**Programming Language:** Python

**Libraries Used:**

| Library | Purpose |
|---|---|
| Pandas | Data loading and data analysis |
| NumPy | Numerical calculations |
| Matplotlib | Data visualization |
| Seaborn | Statistical visualization |
| SciPy | Pearson and Spearman correlation |
| Scikit-learn | Linear regression and model evaluation |
| Statsmodels | Statistical diagnostics |
| Jupyter Notebook | Interactive analysis |

**Dataset Columns:**

- Order_ID
- Order_Date
- Delivery_Date
- Customer_ID
- Customer_Age
- Gender
- City
- State
- Product_Name
- Category
- Quantity
- Unit_Price_INR
- Discount_Percent
- Shipping_Charges_INR
- Total_Amount_INR
- Payment_Method
- Sales_Channel
- Order_Status
- Estimated_Delivery_Days
- Profit_INR

## 3. Statistical Analysis and Explanations

### Task 1: Calculate Pearson and Spearman Correlation Coefficients

Calculated Pearson and Spearman correlation coefficients to understand the relationship between numerical variables in the Flipkart sales dataset.

**Operation 1: Import Libraries and Load Dataset**

**Code:**

```python
import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
import seaborn as sns

from scipy.stats import pearsonr, spearmanr

df = pd.read_csv("Flipkart_Sales_Data(1).csv")

print(df.head())
print(df.shape)
print(df.info())
```

**Explanation:**

- `pandas`: Loads and processes the dataset.
- `numpy`: Supports numerical calculations.
- `matplotlib`: Creates visualizations.
- `seaborn`: Creates statistical charts.
- `scipy.stats`: Provides statistical correlation functions.
- `pd.read_csv()`: Loads the CSV dataset.
- `df.shape`: Returns the number of rows and columns.
- `df.info()`: Displays dataset information and data types.

**Operation 2: Select Numerical Columns**

```python
numeric_df = df.select_dtypes(include=np.number)

print("Numerical Columns:")
print(numeric_df.columns)

print("\nNumerical Dataset:")
print(numeric_df.head())
```

**Explanation:**

- `select_dtypes()`: Selects columns based on data type.
- `include=np.number`: Selects numerical columns.
- Numerical columns are used for correlation analysis.

**Operation 3: Calculate Pearson Correlation**

```python
pearson_corr = numeric_df.corr(method="pearson")

print("Pearson Correlation Matrix:")
print(pearson_corr)
```

**Explanation:**

- Pearson correlation measures the strength and direction of a linear relationship between two numerical variables.
- The correlation coefficient ranges from -1 to +1.
- A value close to +1 indicates a strong positive linear relationship.
- A value close to -1 indicates a strong negative linear relationship.
- A value close to 0 indicates a weak linear relationship.

**Pearson Correlation Formula:**

\[
r=\frac{\operatorname{Cov}(X,Y)}{\sigma_X\sigma_Y}
\]

**Operation 4: Calculate Spearman Correlation**

```python
spearman_corr = numeric_df.corr(method="spearman")

print("Spearman Correlation Matrix:")
print(spearman_corr)
```

**Explanation:**

- Spearman correlation measures the strength and direction of a monotonic relationship.
- It uses the ranks of observations rather than their original values.
- It can help identify relationships that are not necessarily linear.
- Its coefficient also ranges from -1 to +1.

**Operation 5: Calculate Individual Pearson and Spearman Correlations**

```python
x = df["Total_Amount_INR"]
y = df["Profit_INR"]

pearson_value, pearson_p = pearsonr(x, y)

spearman_value, spearman_p = spearmanr(x, y)

print("Pearson Correlation:", round(pearson_value, 4))
print("Pearson P-value:", round(pearson_p, 4))

print("\nSpearman Correlation:", round(spearman_value, 4))
print("Spearman P-value:", round(spearman_p, 4))
```

**Explanation:**

- `pearsonr()`: Calculates Pearson correlation and its p-value.
- `spearmanr()`: Calculates Spearman correlation and its p-value.
- `Total_Amount_INR`: Represents the total order amount.
- `Profit_INR`: Represents the profit from the order.
- The p-value helps assess statistical evidence for a non-zero association.

**Results:**

Update the following values using the actual notebook output.

| Correlation | Result |
|---|---|
| Pearson Correlation | Add calculated value |
| Pearson P-value | Add calculated value |
| Spearman Correlation | Add calculated value |
| Spearman P-value | Add calculated value |

**Business Interpretation:**

- Correlation helps identify relationships between business variables.
- Pearson correlation measures linear relationships.
- Spearman correlation measures monotonic relationships.
- Correlation can support exploratory sales and profit analysis.

**Note:** Correlation does not prove causation. A relationship between total amount and profit does not automatically mean that an increase in total amount causes an increase in profit.

### Task 2: Visualize Correlations Using Heatmap and Scatter Matrix

Created correlation heatmaps and scatter matrices to understand relationships between numerical variables.

**Operation 1: Visualize Pearson Correlation Heatmap**

```python
plt.figure(figsize=(14, 10))

sns.heatmap(
    pearson_corr,
    annot=True,
    cmap="coolwarm",
    fmt=".2f",
    center=0
)

plt.title("Pearson Correlation Heatmap - Flipkart Sales")

plt.tight_layout()

plt.savefig(
    "Visualizations/pearson_correlation_heatmap.png",
    dpi=300
)

plt.show()
```

**Explanation:**

- `sns.heatmap()`: Creates a correlation heatmap.
- `annot=True`: Displays correlation values.
- `cmap="coolwarm"`: Applies a color gradient.
- `fmt=".2f"`: Displays values up to two decimal places.
- `center=0`: Centers the color scale around zero.
- `savefig()`: Saves the visualization as a PNG file.

**Operation 2: Visualize Spearman Correlation Heatmap**

```python
plt.figure(figsize=(14, 10))

sns.heatmap(
    spearman_corr,
    annot=True,
    cmap="coolwarm",
    fmt=".2f",
    center=0
)

plt.title("Spearman Correlation Heatmap - Flipkart Sales")

plt.tight_layout()

plt.savefig(
    "Visualizations/spearman_correlation_heatmap.png",
    dpi=300
)

plt.show()
```

**Explanation:**

- Displays Spearman correlation coefficients.
- Helps identify monotonic relationships between numerical variables.
- Makes it easier to compare the direction and strength of relationships.

**Operation 3: Create Scatter Matrix**

```python
from pandas.plotting import scatter_matrix

selected_columns = [
    "Quantity",
    "Unit_Price_INR",
    "Discount_Percent",
    "Total_Amount_INR",
    "Profit_INR"
]

scatter_matrix(
    df[selected_columns],
    figsize=(16, 14),
    diagonal="hist",
    alpha=0.6
)

plt.suptitle(
    "Scatter Matrix - Flipkart Sales Dataset",
    fontsize=16,
    y=1.02
)

plt.tight_layout()

plt.savefig(
    "Visualizations/scatter_matrix.png",
    dpi=300
)

plt.show()
```

**Explanation:**

- `scatter_matrix()`: Creates pairwise scatter plots.
- `selected_columns`: Selects important numerical variables.
- `diagonal="hist"`: Displays histograms on the diagonal.
- `alpha=0.6`: Controls point transparency.
- Scatter plots help identify possible linear and non-linear patterns.

**Business Interpretation:**

- Heatmaps help identify strong and weak relationships.
- Scatter matrices help visualize relationships between multiple variables.
- Correlation analysis supports feature selection and exploratory data analysis.
- These visualizations help understand sales and profit patterns.

### Task 3: Build a Simple Linear Regression Model Using Scikit-learn

Built a Simple Linear Regression model to understand the relationship between total order amount and profit.

**Operation 1: Define Independent and Dependent Variables**

```python
X = df[["Total_Amount_INR"]]

y = df["Profit_INR"]

print("Independent Variable:")
print(X.head())

print("\nDependent Variable:")
print(y.head())
```

**Explanation:**

- `X`: Independent variable used to predict the target.
- `y`: Dependent variable that the model attempts to predict.
- `Total_Amount_INR`: Input feature.
- `Profit_INR`: Target variable.

**Operation 2: Split Data into Training and Testing Sets**

```python
from sklearn.model_selection import train_test_split

X_train, X_test, y_train, y_test = train_test_split(
    X,
    y,
    test_size=0.2,
    random_state=42
)

print("Training Data Shape:", X_train.shape)
print("Testing Data Shape:", X_test.shape)
```

**Explanation:**

- `train_test_split()`: Splits data into training and testing sets.
- `test_size=0.2`: Uses 20% of data for testing.
- `random_state=42`: Makes the split reproducible.
- Training data is used to train the model.
- Testing data is used to evaluate model performance.

**Operation 3: Build and Train Linear Regression Model**

```python
from sklearn.linear_model import LinearRegression

model = LinearRegression()

model.fit(X_train, y_train)

print("Model Training Completed!")

print("Coefficient:", model.coef_[0])
print("Intercept:", model.intercept_)
```

**Explanation:**

- `LinearRegression()`: Creates a linear regression model.
- `fit()`: Trains the model using training data.
- `coef_`: Returns the regression coefficient.
- `intercept_`: Returns the intercept.

**Linear Regression Equation:**

\[
Y=b_0+b_1X
\]

Where:

- Y = Predicted Profit
- X = Total Amount
- b₀ = Intercept
- b₁ = Regression Coefficient

**Operation 4: Make Predictions**

```python
y_pred = model.predict(X_test)

print("Actual Values:")
print(y_test.head())

print("\nPredicted Values:")
print(y_pred[:5])
```

**Explanation:**

- `predict()`: Generates predictions using the trained model.
- `y_test`: Contains actual profit values.
- `y_pred`: Contains predicted profit values.

**Operation 5: Visualize Regression Line**

```python
sorted_indices = np.argsort(
    X_test["Total_Amount_INR"].values
)

plt.figure(figsize=(10, 6))

plt.scatter(
    X_test["Total_Amount_INR"],
    y_test,
    alpha=0.7,
    label="Actual Profit"
)

plt.plot(
    X_test["Total_Amount_INR"].values[sorted_indices],
    y_pred[sorted_indices],
    color="red",
    label="Regression Line"
)

plt.title("Simple Linear Regression - Total Amount vs Profit")
plt.xlabel("Total Amount (INR)")
plt.ylabel("Profit (INR)")
plt.legend()

plt.tight_layout()

plt.savefig(
    "Visualizations/linear_regression_plot.png",
    dpi=300
)

plt.show()
```

**Explanation:**

- `plt.scatter()`: Displays actual data points.
- `plt.plot()`: Displays the regression line.
- The regression line represents the model's predicted relationship.
- The visualization helps compare actual observations with the fitted line.

**Business Interpretation:**

- Linear regression estimates the relationship between total order amount and profit.
- The model can be used to make exploratory profit predictions.
- The coefficient describes the estimated change in predicted profit for a one-unit increase in total amount.
- Model results should be interpreted carefully because correlation and regression do not establish causation.

### Task 4: Interpret R², MAE, and RMSE Metrics

Evaluated the Linear Regression model using R², Mean Absolute Error, and Root Mean Squared Error.

**Operation 1: Calculate R² Score**

```python
from sklearn.metrics import r2_score

r2 = r2_score(y_test, y_pred)

print("R² Score:", round(r2, 4))
```

**Explanation:**

- R² measures how much of the variation in the target variable is explained by the model on the test data.
- A higher R² generally indicates a better fit.
- R² should be interpreted with other evaluation metrics.

**Operation 2: Calculate Mean Absolute Error**

```python
from sklearn.metrics import mean_absolute_error

mae = mean_absolute_error(y_test, y_pred)

print("Mean Absolute Error:", round(mae, 2))
```

**Explanation:**

- MAE calculates the average absolute difference between actual and predicted values.
- It is expressed in the same unit as the target variable.
- A lower MAE generally indicates smaller prediction errors.

**Operation 3: Calculate Root Mean Squared Error**

```python
from sklearn.metrics import mean_squared_error

rmse = np.sqrt(
    mean_squared_error(y_test, y_pred)
)

print("Root Mean Squared Error:", round(rmse, 2))
```

**Explanation:**

- RMSE measures the square root of the average squared prediction errors.
- It gives greater weight to larger errors.
- A lower RMSE generally indicates better predictive performance.

**Evaluation Metrics Summary:**

| Metric | Purpose |
|---|---|
| R² Score | Measures explained variation |
| MAE | Measures average absolute prediction error |
| RMSE | Measures prediction error with greater penalty for large errors |

**Actual Model Results:**

| Evaluation Metric | Calculated Value |
|---|---|
| R² Score | Add actual output |
| MAE | Add actual output |
| RMSE | Add actual output |

**Operation 4: Visualize Actual vs Predicted Values**

```python
plt.figure(figsize=(8, 6))

plt.scatter(
    y_test,
    y_pred,
    alpha=0.7
)

min_value = min(y_test.min(), y_pred.min())
max_value = max(y_test.max(), y_pred.max())

plt.plot(
    [min_value, max_value],
    [min_value, max_value],
    color="red",
    linestyle="--",
    label="Perfect Prediction"
)

plt.title("Actual vs Predicted Profit")
plt.xlabel("Actual Profit (INR)")
plt.ylabel("Predicted Profit (INR)")
plt.legend()

plt.tight_layout()

plt.savefig(
    "Visualizations/actual_vs_predicted.png",
    dpi=300
)

plt.show()
```

**Explanation:**

- The X-axis represents actual profit.
- The Y-axis represents predicted profit.
- The red diagonal line represents perfect predictions.
- Points closer to the diagonal indicate smaller prediction errors.

**Business Interpretation:**

- R² helps understand how well the model explains profit variation.
- MAE shows the average prediction error in INR.
- RMSE highlights the effect of larger prediction errors.
- These metrics help evaluate whether the model is useful for exploratory business analysis.

### Task 5: Plot Residuals and Check Model Assumptions

Analyzed residuals to understand prediction errors and examine basic regression assumptions.

**Operation 1: Calculate Residuals**

```python
residuals = y_test.values - y_pred

residual_df = pd.DataFrame({
    "Actual_Profit": y_test.values,
    "Predicted_Profit": y_pred,
    "Residuals": residuals
})

print(residual_df.head())
```

**Explanation:**

- Residuals represent the difference between actual and predicted values.
- Positive residual: Actual value is greater than predicted value.
- Negative residual: Actual value is smaller than predicted value.
- Residuals help understand model prediction errors.

**Residual Formula:**

\[
Residual=Actual-Predicted
\]

**Operation 2: Plot Residuals vs Predicted Values**

```python
plt.figure(figsize=(10, 6))

sns.scatterplot(
    x=y_pred,
    y=residuals,
    alpha=0.7
)

plt.axhline(
    0,
    color="red",
    linestyle="--"
)

plt.title("Residual Plot")
plt.xlabel("Predicted Profit")
plt.ylabel("Residuals")

plt.tight_layout()

plt.savefig(
    "Visualizations/residual_plot.png",
    dpi=300
)

plt.show()
```

**Explanation:**

- Displays residuals against predicted values.
- A random pattern around zero is generally desirable.
- A visible curve may indicate a non-linear relationship.
- A funnel-shaped pattern may indicate non-constant variance.

**Operation 3: Plot Residual Distribution**

```python
plt.figure(figsize=(10, 6))

sns.histplot(
    residuals,
    bins=15,
    kde=True
)

plt.title("Residual Distribution")
plt.xlabel("Residuals")
plt.ylabel("Frequency")

plt.tight_layout()

plt.savefig(
    "Visualizations/residual_distribution.png",
    dpi=300
)

plt.show()
```

**Explanation:**

- Displays the distribution of residual values.
- Helps examine whether residuals are approximately symmetric.
- A histogram is a visual diagnostic, not a complete normality test.

**Operation 4: Create Q-Q Plot**

```python
import scipy.stats as stats

plt.figure(figsize=(8, 6))

stats.probplot(
    residuals,
    dist="norm",
    plot=plt
)

plt.title("Q-Q Plot of Regression Residuals")

plt.tight_layout()

plt.savefig(
    "Visualizations/qq_plot.png",
    dpi=300
)

plt.show()
```

**Explanation:**

- A Q-Q plot compares residual quantiles with theoretical normal quantiles.
- Points approximately following the reference line suggest approximate normality.
- Large deviations may indicate non-normal residual behavior.

**Operation 5: Check Residual Normality Using Shapiro-Wilk Test**

```python
from scipy.stats import shapiro

shapiro_stat, shapiro_p = shapiro(residuals)

print("Shapiro-Wilk Statistic:", round(shapiro_stat, 4))
print("P-value:", round(shapiro_p, 4))

if shapiro_p > 0.05:
    print("No significant evidence against normality.")
else:
    print("Evidence against normality.")
```

**Explanation:**

- `shapiro()`: Performs the Shapiro-Wilk normality test.
- The null hypothesis assumes normally distributed residuals.
- A p-value greater than 0.05 means there is no statistically significant evidence against normality.
- A p-value less than or equal to 0.05 indicates evidence against normality.

**Operation 6: Check Durbin-Watson Statistic**

```python
from statsmodels.stats.stattools import durbin_watson

dw_stat = durbin_watson(residuals)

print("Durbin-Watson Statistic:", round(dw_stat, 4))
```

**Explanation:**

- Durbin-Watson checks for first-order autocorrelation in residuals.
- A value around 2 generally suggests little first-order autocorrelation.
- Values closer to 0 may indicate positive autocorrelation.
- Values closer to 4 may indicate negative autocorrelation.

**Note:** The interpretation of this statistic depends on observation order. A randomly split test set may not be suitable for meaningful time-series autocorrelation analysis.

**Operation 7: Check Homoscedasticity Using Breusch-Pagan Test**

```python
import statsmodels.api as sm

from statsmodels.stats.diagnostic import het_breuschpagan

X_train_sm = sm.add_constant(X_train)

ols_train = sm.OLS(
    y_train,
    X_train_sm
).fit()

bp_test = het_breuschpagan(
    ols_train.resid,
    ols_train.model.exog
)

bp_stat = bp_test[0]
bp_p_value = bp_test[1]

print("Breusch-Pagan Statistic:", round(bp_stat, 4))
print("Breusch-Pagan P-value:", round(bp_p_value, 4))

if bp_p_value > 0.05:
    print("No significant evidence of heteroscedasticity.")
else:
    print("Evidence of heteroscedasticity.")
```

**Explanation:**

- `het_breuschpagan()`: Tests whether residual variance is constant.
- Null hypothesis: Residual variance is constant.
- A p-value greater than 0.05 means no significant evidence of heteroscedasticity.
- A p-value less than or equal to 0.05 indicates evidence of heteroscedasticity.

**Regression Assumptions Summary:**

| Assumption | Diagnostic | Purpose |
|---|---|---|
| Linearity | Residual Plot | Checks for a linear relationship |
| Normality | Histogram and Q-Q Plot | Examines residual distribution |
| Homoscedasticity | Residual Plot and Breusch-Pagan Test | Checks constant error variance |
| Independence | Data context and Durbin-Watson | Examines residual dependence |

**Business Interpretation:**

- Residual analysis helps identify prediction patterns and errors.
- Regression diagnostics help assess whether a linear model is appropriate.
- Model assumptions should be evaluated using both plots and statistical tests.
- A diagnostic result should not be treated as proof that every assumption is satisfied.

## 4. Statistical Analysis Summary

Completed correlation and regression analysis using the Flipkart sales dataset.

**Operations Summary:**

| Statistical Operation | Function | Purpose |
|---|---|---|
| Numerical Column Selection | `select_dtypes()` | Selects numerical variables |
| Pearson Correlation | `pearsonr()` | Measures linear association |
| Spearman Correlation | `spearmanr()` | Measures monotonic association |
| Correlation Matrix | `corr()` | Calculates pairwise correlations |
| Pearson Heatmap | `sns.heatmap()` | Visualizes Pearson correlations |
| Spearman Heatmap | `sns.heatmap()` | Visualizes Spearman correlations |
| Scatter Matrix | `scatter_matrix()` | Displays pairwise relationships |
| Train-Test Split | `train_test_split()` | Splits model data |
| Linear Regression | `LinearRegression()` | Builds a regression model |
| Model Training | `fit()` | Trains the model |
| Prediction | `predict()` | Generates predicted values |
| R² Score | `r2_score()` | Measures explained variation |
| MAE | `mean_absolute_error()` | Measures average absolute error |
| RMSE | `mean_squared_error()` | Measures squared prediction error |
| Residual Calculation | Actual - Predicted | Calculates prediction errors |
| Shapiro-Wilk Test | `shapiro()` | Tests residual normality |
| Durbin-Watson | `durbin_watson()` | Checks first-order autocorrelation |
| Breusch-Pagan Test | `het_breuschpagan()` | Tests constant residual variance |

### Generated Outputs

| Output | Purpose |
|---|---|
| Pearson correlation matrix | Shows linear relationships |
| Spearman correlation matrix | Shows monotonic relationships |
| Pearson correlation heatmap | Visualizes Pearson correlations |
| Spearman correlation heatmap | Visualizes Spearman correlations |
| Scatter matrix | Displays pairwise numerical relationships |
| Linear regression plot | Shows actual observations and regression line |
| Actual vs predicted plot | Compares model predictions with actual values |
| Residual plot | Visualizes prediction errors |
| Residual distribution | Shows residual frequency distribution |
| Q-Q plot | Examines residual normality |
| Shapiro-Wilk results | Tests residual normality |
| Durbin-Watson result | Checks residual autocorrelation |
| Breusch-Pagan result | Tests residual variance |

### Data Processing Steps

1. Imported required Python libraries.
2. Loaded the Flipkart sales dataset.
3. Explored dataset structure and numerical columns.
4. Calculated Pearson correlation coefficients.
5. Calculated Spearman correlation coefficients.
6. Created Pearson correlation matrix.
7. Created Spearman correlation matrix.
8. Visualized Pearson correlation using a heatmap.
9. Visualized Spearman correlation using a heatmap.
10. Created a scatter matrix.
11. Selected Total Amount as the independent variable.
12. Selected Profit as the dependent variable.
13. Split data into training and testing sets.
14. Built a Simple Linear Regression model.
15. Trained the regression model.
16. Generated profit predictions.
17. Visualized the regression line.
18. Evaluated the model using R², MAE, and RMSE.
19. Compared actual and predicted profit values.
20. Calculated regression residuals.
21. Created residual visualizations.
22. Performed regression diagnostic tests.
23. Saved analysis results and visualizations.

## 5. Important Python Functions and Methods

| Function / Method | Description |
|---|---|
| `pd.read_csv()` | Loads CSV dataset |
| `df.head()` | Displays first records |
| `df.shape` | Returns dataset dimensions |
| `df.info()` | Displays dataset information |
| `select_dtypes()` | Selects columns by data type |
| `corr()` | Calculates correlation matrix |
| `pearsonr()` | Calculates Pearson correlation |
| `spearmanr()` | Calculates Spearman correlation |
| `sns.heatmap()` | Creates correlation heatmap |
| `scatter_matrix()` | Creates scatter matrix |
| `train_test_split()` | Splits training and testing data |
| `LinearRegression()` | Creates linear regression model |
| `fit()` | Trains regression model |
| `predict()` | Generates predictions |
| `coef_` | Returns regression coefficient |
| `intercept_` | Returns regression intercept |
| `r2_score()` | Calculates R² score |
| `mean_absolute_error()` | Calculates MAE |
| `mean_squared_error()` | Calculates MSE |
| `np.sqrt()` | Calculates square root |
| `np.argsort()` | Returns sorted indices |
| `shapiro()` | Performs normality test |
| `probplot()` | Creates Q-Q plot |
| `durbin_watson()` | Calculates Durbin-Watson statistic |
| `het_breuschpagan()` | Performs Breusch-Pagan test |
| `sns.scatterplot()` | Creates scatter plot |
| `sns.histplot()` | Creates histogram |
| `plt.axhline()` | Adds horizontal reference line |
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
git checkout -b feature/week-4-day-3
```

**Explanation:** Creates and switches to the Week 4 Day 3 feature branch.

### Step 3: Add Project Files

```bash
git add .
```

**Explanation:** Adds all new and modified files to the staging area.

### Step 4: Commit Changes

```bash
git commit -m "feat: correlation-regression week-4-day-3 complete"
```

**Explanation:** Saves the staged changes with a meaningful commit message.

### Step 5: Push to GitHub

```bash
git push -u origin feature/week-4-day-3
```

**Explanation:** Pushes the feature branch to the remote GitHub repository.

### Step 6: Create Pull Request

1. Open your GitHub repository.
2. Select Pull Requests.
3. Click New Pull Request.
4. Select base branch: `main`.
5. Select compare branch: `feature/week-4-day-3`.
6. Click Create Pull Request.
7. Add the PR title and description.
8. Submit the Pull Request for review.

## 7. Pull Request Details

**PR Title:**

Week 4 Day 3 - Regression Analysis

**PR Description:**

### Overview

Completed Week 4 Day 3 Regression Analysis practical tasks using Python and the Flipkart sales dataset.

### Tasks Completed

- Loaded and explored the Flipkart sales dataset.
- Selected numerical columns for statistical analysis.
- Calculated Pearson correlation coefficients.
- Calculated Spearman correlation coefficients.
- Created Pearson and Spearman correlation matrices.
- Visualized correlations using heatmaps.
- Created a scatter matrix.
- Built a Simple Linear Regression model using Scikit-learn.
- Split the dataset into training and testing sets.
- Generated profit predictions.
- Visualized the regression line.
- Evaluated model performance using R², MAE, and RMSE.
- Compared actual and predicted values.
- Calculated regression residuals.
- Created residual plots and distribution charts.
- Created a Q-Q plot.
- Performed Shapiro-Wilk normality testing.
- Calculated the Durbin-Watson statistic.
- Performed the Breusch-Pagan test.
- Saved analysis results and visualizations.
- Used Git and GitHub for version control.

### Deliverables

- `README.md`
- `Flipkart_Sales_Data(1).csv`
- `regression_analysis.ipynb`
- `pearson_correlation_heatmap.png`
- `spearman_correlation_heatmap.png`
- `scatter_matrix.png`
- `linear_regression_plot.png`
- `actual_vs_predicted.png`
- `residual_plot.png`
- `residual_distribution.png`
- `qq_plot.png`

### Learning Outcome

Learned how to apply correlation and regression analysis concepts to sales data using Python.

Practiced calculating Pearson and Spearman correlation coefficients, visualizing relationships between numerical variables, building a Simple Linear Regression model, and evaluating model performance using R², MAE, and RMSE.

Also learned how to calculate residuals and examine basic regression assumptions using statistical tests and visualizations.

Improved practical understanding of statistical analysis, predictive modeling, data visualization, and business interpretation.

**Status:** Ready for Review

## 8. Project Folder Structure

```text
week4/
│
└── Day3/
    │
    ├── README.md
    │
    ├── Rawdata/
    │   └── Flipkart_Sales_Data(1).csv
    │
    ├── Analysis/
    │   └── regression_analysis.ipynb
    │
    └── Visualizations/
        ├── pearson_correlation_heatmap.png
        ├── spearman_correlation_heatmap.png
        ├── scatter_matrix.png
        ├── linear_regression_plot.png
        ├── actual_vs_predicted.png
        ├── residual_plot.png
        ├── residual_distribution.png
        └── qq_plot.png
```

**Note:** Save the dataset, notebook, and generated charts in their respective folders. The file paths used in the notebook should match this folder structure.

## 9. Conclusion

This project helped me understand and apply correlation and regression analysis concepts using Python on a Flipkart sales dataset.

I learned how to calculate Pearson and Spearman correlation coefficients and visualize relationships between numerical variables using correlation heatmaps and scatter matrices.

I also built a Simple Linear Regression model using Scikit-learn to explore the relationship between total order amount and profit. I evaluated the model using R², MAE, and RMSE and compared actual and predicted values.

Additionally, I performed residual analysis and examined regression assumptions using residual plots, a Q-Q plot, the Shapiro-Wilk test, the Durbin-Watson statistic, and the Breusch-Pagan test.

These practical exercises improved my understanding of correlation, regression, predictive modeling, statistical evaluation, data visualization, and business reporting.

**Week 4 Day 3: Regression Analysis – Completed.**