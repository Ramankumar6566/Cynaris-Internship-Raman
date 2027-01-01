# Week 2 - Day 1: Data Visualization using Matplotlib and Seaborn

## Project Overview

This project focuses on data visualization using Python libraries such as Matplotlib and Seaborn. It covers creating different types of charts, applying Seaborn themes for publication-quality visualizations, annotating charts with titles, labels, and data callouts, and saving charts as high-resolution PNG images.

The project uses Coffee Sales data to understand sales trends, product-wise revenue, transaction patterns, sales distribution, and outliers through different visualizations.

**Learning Platform:** Cynaris Learning  
**Week:** 2  
**Day:** 1  
**Topic:** Data Visualization  
**Libraries:** Matplotlib and Seaborn  
**Dataset:** Coffee Sales Data

## 1. Learning Objectives

- Understand the fundamentals of data visualization.
- Learn Matplotlib and Seaborn libraries.
- Create Line Charts using Matplotlib and Seaborn.
- Create Bar Charts to compare product-wise sales.
- Create Scatter Plots to analyze transaction data.
- Create Histograms to understand data distribution.
- Create Box Plots to identify outliers.
- Apply Seaborn themes for publication-quality charts.
- Customize chart colors, fonts, titles, and layouts.
- Annotate charts with titles, labels, and data callouts.
- Add data labels and arrows to highlight important values.
- Save charts as high-resolution PNG images.
- Embed saved PNG images into Jupyter Notebook.
- Learn Git and GitHub workflow.

## 2. Dataset Information

**Dataset Name:** Coffee Sales Data

**File Name:** `coffee_sales.csv`

**Dataset Columns:**

| Column Name | Data Type | Description |
|---|---|---|
| date | DATE | Transaction date |
| datetime | DATETIME | Transaction date and time |
| cash_type | VARCHAR | Payment method (Cash/Card) |
| money | FLOAT | Transaction amount |
| coffee_name | VARCHAR | Name of the coffee product |

**Payment Methods:** Cash and Card.

## 3. Data Visualization Operations and Explanations

### Task 1: Import Libraries and Load Dataset

Loaded the Coffee Sales dataset using Pandas and imported Matplotlib and Seaborn for data visualization.

**Code:**

```python
import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns

# Load dataset
df = pd.read_csv("coffee_sales.csv")

# Convert date column
df['date'] = pd.to_datetime(df['date'])

# Display first five rows
df.head()
```

**Explanation:**

- `import pandas as pd`: Imports the Pandas library.
- `import matplotlib.pyplot as plt`: Imports Matplotlib for creating charts.
- `import seaborn as sns`: Imports Seaborn for statistical visualization.
- `read_csv()`: Loads data from a CSV file.
- `pd.to_datetime()`: Converts the date column into datetime format.
- `df.head()`: Displays the first five records.

### Task 2: Create Different Charts Using Matplotlib

Created five different visualizations to analyze Coffee Sales data.

**Operation 1: Line Chart – Sales Over Time**

A line chart is used to visualize changes in sales over time.

```python
daily_sales = df.groupby('date')['money'].sum().reset_index()

plt.figure(figsize=(10, 5))

plt.plot(
    daily_sales['date'],
    daily_sales['money'],
    marker='o'
)

plt.title("Coffee Sales Over Time")
plt.xlabel("Date")
plt.ylabel("Total Sales")

plt.xticks(rotation=45)
plt.grid(True)
plt.tight_layout()

plt.show()
```

**Explanation:**

- `groupby()`: Groups sales records by date.
- `sum()`: Calculates total daily sales.
- `plt.plot()`: Creates a line chart.
- `marker='o'`: Displays circular markers on data points.
- `plt.title()`: Adds a chart title.
- `plt.xlabel()`: Adds the X-axis label.
- `plt.ylabel()`: Adds the Y-axis label.

**Operation 2: Bar Chart – Sales by Coffee Name**

A bar chart is used to compare total sales across different coffee products.

```python
coffee_sales = df.groupby('coffee_name')['money'].sum().reset_index()

plt.figure(figsize=(10, 5))

plt.bar(
    coffee_sales['coffee_name'],
    coffee_sales['money']
)

plt.title("Total Sales by Coffee Type")
plt.xlabel("Coffee Name")
plt.ylabel("Total Sales")

plt.xticks(rotation=45)
plt.tight_layout()

plt.show()
```

**Explanation:**

- `groupby('coffee_name')`: Groups records by coffee product.
- `sum()`: Calculates total sales for each product.
- `plt.bar()`: Creates a bar chart.
- `plt.xticks()`: Rotates product names for readability.

**Operation 3: Scatter Plot – Transaction Analysis**

A scatter plot is used to analyze individual transaction amounts.

```python
plt.figure(figsize=(10, 5))

plt.scatter(
    df.index,
    df['money']
)

plt.title("Coffee Sales Scatter Plot")
plt.xlabel("Transaction Number")
plt.ylabel("Money")

plt.grid(True)
plt.show()
```

**Explanation:**

- `plt.scatter()`: Creates a scatter plot.
- `df.index`: Represents transaction numbers.
- `df['money']`: Represents transaction amounts.
- Each point represents an individual transaction.

**Operation 4: Histogram – Sales Distribution**

A histogram displays the frequency distribution of transaction amounts.

```python
plt.figure(figsize=(10, 5))

plt.hist(
    df['money'],
    bins=10,
    edgecolor='black'
)

plt.title("Coffee Sales Distribution")
plt.xlabel("Money")
plt.ylabel("Frequency")

plt.show()
```

**Explanation:**

- `plt.hist()`: Creates a histogram.
- `bins=10`: Divides values into ten intervals.
- `edgecolor='black'`: Adds borders around histogram bars.
- Helps understand how transaction amounts are distributed.

**Operation 5: Box Plot – Sales Distribution**

A box plot is used to understand sales distribution and identify potential outliers.

```python
plt.figure(figsize=(8, 5))

plt.boxplot(df['money'])

plt.title("Coffee Sales Box Plot")
plt.ylabel("Money")

plt.show()
```

**Explanation:**

- `plt.boxplot()`: Creates a box plot.
- Displays the median, quartiles, and potential outliers.
- Helps understand the spread of transaction amounts.

### Task 3: Apply Seaborn Themes for Publication-Quality Charts

Applied different Seaborn themes to improve the appearance and readability of visualizations.

**Operation 1: Apply Seaborn Theme**

```python
sns.set_theme(
    style="whitegrid",
    palette="deep",
    font_scale=1.2
)

plt.rcParams["figure.figsize"] = (10, 5)

print("Seaborn theme applied successfully!")
```

**Explanation:**

- `sns.set_theme()`: Customizes the overall appearance of charts.
- `style="whitegrid"`: Applies a white background with grid lines.
- `palette="deep"`: Applies an attractive color palette.
- `font_scale=1.2`: Increases font size.
- `plt.rcParams`: Customizes Matplotlib default settings.

**Operation 2: Explore Different Seaborn Styles**

```python
sns.set_theme(style="whitegrid")

sns.set_theme(style="darkgrid")

sns.set_theme(style="white")

sns.set_theme(style="dark")

sns.set_theme(style="ticks")
```

**Explanation:**

- `whitegrid`: White background with grid lines.
- `darkgrid`: Dark background with grid lines.
- `white`: Clean white background.
- `dark`: Dark background.
- `ticks`: White background with axis ticks.

**Operation 3: Create Seaborn Line Plot**

```python
daily_sales = df.groupby('date')['money'].sum().reset_index()

sns.set_theme(style="whitegrid", palette="deep")

plt.figure(figsize=(10, 5))

sns.lineplot(
    data=daily_sales,
    x='date',
    y='money',
    marker='o'
)

plt.title("Daily Coffee Sales Trend")
plt.xlabel("Date")
plt.ylabel("Total Sales")

plt.xticks(rotation=45)
plt.tight_layout()
plt.show()
```

**Operation 4: Create Seaborn Bar Plot**

```python
coffee_sales = df.groupby('coffee_name')['money'].sum().reset_index()

plt.figure(figsize=(10, 5))

sns.barplot(
    data=coffee_sales,
    x='coffee_name',
    y='money',
    hue='coffee_name',
    legend=False,
    errorbar=None
)

plt.title("Total Sales by Coffee Type")
plt.xlabel("Coffee Name")
plt.ylabel("Total Sales")

plt.xticks(rotation=45)
plt.tight_layout()
plt.show()
```

**Explanation:**

- `sns.barplot()`: Creates a statistical bar chart.
- `hue`: Applies colors based on categories.
- `errorbar=None`: Removes error bars.
- `legend=False`: Hides the unnecessary legend.

### Task 4: Annotate Charts with Titles, Labels, and Data Callouts

Added titles, axis labels, data labels, annotations, and arrows to highlight important information in visualizations.

**Operation 1: Add Chart Titles and Axis Labels**

```python
plt.figure(figsize=(10, 5))

sns.histplot(data=df, x='money', bins=10)

plt.title("Coffee Sales Distribution", fontsize=16)
plt.xlabel("Transaction Amount")
plt.ylabel("Frequency")

plt.show()
```

**Operation 2: Add Data Labels to Bar Chart**

```python
coffee_sales = df.groupby('coffee_name')['money'].sum().reset_index()

plt.figure(figsize=(10, 5))

ax = sns.barplot(
    data=coffee_sales,
    x='coffee_name',
    y='money',
    hue='coffee_name',
    legend=False,
    errorbar=None
)

plt.title("Total Sales by Coffee Type")
plt.xlabel("Coffee Name")
plt.ylabel("Total Sales")

for container in ax.containers:
    ax.bar_label(container, fmt='%.1f', padding=3)

plt.xticks(rotation=45)
plt.tight_layout()
plt.show()
```

**Explanation:**

- `ax.containers`: Accesses bar containers.
- `ax.bar_label()`: Displays values on bars.
- `fmt='%.1f'`: Formats values to one decimal place.
- `padding=3`: Adds space between bars and labels.

**Operation 3: Add Annotations and Arrow Callouts**

```python
daily_sales = df.groupby('date')['money'].sum().reset_index()

plt.figure(figsize=(10, 5))

plt.plot(
    daily_sales['date'],
    daily_sales['money'],
    marker='o'
)

max_point = daily_sales.loc[
    daily_sales['money'].idxmax()
]

plt.annotate(
    f"Highest Sales: {max_point['money']:.2f}",
    xy=(max_point['date'], max_point['money']),
    xytext=(20, 25),
    textcoords='offset points',
    arrowprops=dict(arrowstyle='->', color='red'),
    color='red'
)

plt.title("Daily Coffee Sales Trend")
plt.xlabel("Date")
plt.ylabel("Total Sales")

plt.xticks(rotation=45)
plt.tight_layout()
plt.show()
```

**Explanation:**

- `plt.annotate()`: Adds annotations to charts.
- `xy`: Specifies the data point to highlight.
- `xytext`: Specifies the text position.
- `arrowprops`: Customizes the arrow.
- `idxmax()`: Finds the index of the maximum sales value.

**Operation 4: Highlight Mean and Median Values**

```python
plt.figure(figsize=(10, 5))

sns.histplot(
    data=df,
    x='money',
    bins=10,
    kde=True
)

mean_value = df['money'].mean()
median_value = df['money'].median()

plt.axvline(
    mean_value,
    color='red',
    linestyle='--',
    label=f'Mean: {mean_value:.2f}'
)

plt.axvline(
    median_value,
    color='green',
    linestyle='--',
    label=f'Median: {median_value:.2f}'
)

plt.title("Coffee Sales Distribution")
plt.xlabel("Money")
plt.ylabel("Frequency")

plt.legend()
plt.show()
```

**Explanation:**

- `mean()`: Calculates average transaction amount.
- `median()`: Calculates the middle transaction amount.
- `plt.axvline()`: Adds a vertical reference line.
- `plt.legend()`: Displays chart labels.

### Task 5: Save Charts as PNG and Embed in Jupyter Notebook

Saved all five visualizations as high-resolution PNG images and displayed them inside Jupyter Notebook.

**Operation 1: Save Line Chart as PNG**

```python
daily_sales = df.groupby('date')['money'].sum().reset_index()

plt.figure(figsize=(10, 5))

sns.lineplot(
    data=daily_sales,
    x='date',
    y='money',
    marker='o'
)

plt.title("Daily Coffee Sales Trend")
plt.xlabel("Date")
plt.ylabel("Total Sales")

plt.xticks(rotation=45)
plt.tight_layout()

plt.savefig("line_chart.png", dpi=300, bbox_inches="tight")

plt.show()
```

**Operation 2: Save Bar Chart as PNG**

```python
coffee_sales = df.groupby('coffee_name')['money'].sum().reset_index()

plt.figure(figsize=(10, 5))

sns.barplot(
    data=coffee_sales,
    x='coffee_name',
    y='money',
    hue='coffee_name',
    legend=False,
    errorbar=None
)

plt.title("Total Sales by Coffee Type")
plt.xlabel("Coffee Name")
plt.ylabel("Total Sales")

plt.xticks(rotation=45)
plt.tight_layout()

plt.savefig("bar_chart.png", dpi=300, bbox_inches="tight")

plt.show()
```

**Operation 3: Save Scatter Plot as PNG**

```python
plt.figure(figsize=(10, 5))

sns.scatterplot(
    data=df,
    x='date',
    y='money',
    hue='cash_type',
    s=100
)

plt.title("Coffee Transaction Analysis")
plt.xlabel("Date")
plt.ylabel("Money")

plt.xticks(rotation=45)
plt.tight_layout()

plt.savefig("scatter_chart.png", dpi=300, bbox_inches="tight")

plt.show()
```

**Operation 4: Save Histogram as PNG**

```python
plt.figure(figsize=(10, 5))

sns.histplot(
    data=df,
    x='money',
    bins=10,
    kde=True
)

plt.title("Coffee Sales Distribution")
plt.xlabel("Money")
plt.ylabel("Frequency")

plt.tight_layout()

plt.savefig("histogram.png", dpi=300, bbox_inches="tight")

plt.show()
```

**Operation 5: Save Box Plot as PNG**

```python
plt.figure(figsize=(10, 5))

sns.boxplot(
    data=df,
    x='coffee_name',
    y='money'
)

plt.title("Coffee Sales Distribution by Product")
plt.xlabel("Coffee Name")
plt.ylabel("Money")

plt.xticks(rotation=45)
plt.tight_layout()

plt.savefig("boxplot.png", dpi=300, bbox_inches="tight")

plt.show()
```

**Operation 6: Embed Saved PNG Images in Jupyter Notebook**

```python
from IPython.display import Image, display

display(Image(filename="line_chart.png"))
display(Image(filename="bar_chart.png"))
display(Image(filename="scatter_chart.png"))
display(Image(filename="histogram.png"))
display(Image(filename="boxplot.png"))
```

**Explanation:**

- `IPython.display`: Imports functions for displaying images in Jupyter Notebook.
- `Image()`: Loads saved PNG images.
- `display()`: Displays images directly inside the notebook.

**Operation 7: Create a Separate Folder for Charts**

```python
import os

os.makedirs("Coffee_Sales_Charts", exist_ok=True)

print("Chart folder created successfully!")
```

**Explanation:**

- `os.makedirs()`: Creates a directory.
- `exist_ok=True`: Prevents an error if the folder already exists.
- Charts can be organized in one separate folder.

## 4. Chart Export and Visualization Summary

Created and saved five different visualizations using Matplotlib and Seaborn.

**Generated Chart Files:**

| Chart Name | Output File | Purpose |
|---|---|---|
| Line Chart | line_chart.png | Daily sales trends |
| Bar Chart | bar_chart.png | Product-wise sales comparison |
| Scatter Plot | scatter_chart.png | Transaction analysis |
| Histogram | histogram.png | Sales amount distribution |
| Box Plot | boxplot.png | Sales distribution and outliers |

### PNG Export Steps

1. Create a chart using Matplotlib or Seaborn.
2. Add chart titles and axis labels.
3. Customize chart appearance and annotations.
4. Save the chart using `plt.savefig()`.
5. Use 300 DPI for high-resolution images.
6. Organize PNG files into a separate folder.
7. Embed saved images into Jupyter Notebook.
8. Verify the exported images.

## 5. Important Functions and Methods

| Function | Description |
|---|---|
| `plt.figure()` | Creates a new figure |
| `plt.plot()` | Creates a line chart |
| `plt.bar()` | Creates a bar chart |
| `plt.scatter()` | Creates a scatter plot |
| `plt.hist()` | Creates a histogram |
| `plt.boxplot()` | Creates a box plot |
| `sns.set_theme()` | Applies Seaborn themes |
| `sns.lineplot()` | Creates a Seaborn line plot |
| `sns.barplot()` | Creates a Seaborn bar plot |
| `sns.scatterplot()` | Creates a Seaborn scatter plot |
| `sns.histplot()` | Creates a Seaborn histogram |
| `sns.boxplot()` | Creates a Seaborn box plot |
| `plt.annotate()` | Adds annotations and callouts |
| `plt.text()` | Adds text inside a chart |
| `plt.savefig()` | Saves charts as image files |
| `plt.show()` | Displays charts |
| `display()` | Displays images in Jupyter Notebook |

## 6. Git and GitHub Workflow

Used Git and GitHub for version control, project management, and submitting the completed internship tasks.

### Step 1: Check Git Status

```bash
git status
```

**Explanation:** Checks modified, untracked, and staged files in the repository.

### Step 2: Create Feature Branch

```bash
git checkout -b feature/week-2-day-1
```

**Explanation:** Creates a new feature branch for Week 2 Day 1 tasks and switches to it.

### Step 3: Add Project Files

```bash
git add .
```

**Explanation:** Adds all new and modified project files to the staging area.

### Step 4: Commit Changes

```bash
git commit -m "feat: data-visualization week-2-day-1 complete"
```

**Explanation:** Saves the staged changes with a meaningful commit message.

### Step 5: Push to GitHub

```bash
git push -u origin feature/week-2-day-1
```

**Explanation:** Pushes the feature branch and its commits to the remote GitHub repository.

### Step 6: Create Pull Request

1. Open your GitHub repository.
2. Select Pull Requests.
3. Click New Pull Request.
4. Select the base branch: `main`.
5. Select the compare branch: `feature/week-2-day-1`.
6. Click Create Pull Request.
7. Add the PR title and description.
8. Submit the Pull Request for review.

## 7. Pull Request Details

**PR Title:**

Week 2 Day 1 - Data Visualization using Matplotlib and Seaborn

**PR Description:**

### Overview

Completed Week 2 Day 1 Data Visualization practical tasks using Python, Matplotlib, and Seaborn with the Coffee Sales dataset.

### Tasks Completed

- Loaded and explored the Coffee Sales dataset using Pandas.
- Created Line, Bar, Scatter, Histogram, and Box Plot visualizations.
- Applied Seaborn themes for publication-quality charts.
- Practiced different visualization styles and color palettes.
- Added chart titles, axis labels, data labels, and annotations.
- Used arrows and callouts to highlight important data points.
- Highlighted mean and median values.
- Saved all charts as high-resolution PNG images.
- Embedded saved PNG images into Jupyter Notebook.
- Organized visualization files into a separate folder.
- Used Git and GitHub for version control and project submission.

### Deliverables

- `coffee_sales.csv`
- `data_visualisation.ipynb`
- `README.md`
- `Coffee_Sales_Charts/`
- `line_chart.png`
- `bar_chart.png`
- `scatter_chart.png`
- `histogram.png`
- `boxplot.png`

### Learning Outcome

Learned how to create professional data visualizations using Matplotlib and Seaborn. Practiced chart customization, Seaborn themes, annotations, data labels, and exporting high-resolution charts as PNG images. Also improved practical understanding of presenting data through visualizations and managing projects using Git and GitHub.

**Status:** Ready for Review

## 8. Project Folder Structure

```text
week2/
│
└── Day1/
    │
    ├── README.md
    ├── coffee_sales.csv
    ├── data_visualisation.ipynb
    │
    └── Coffee_Sales_Charts/
        ├── line_chart.png
        ├── bar_chart.png
        ├── scatter_chart.png
        ├── histogram.png
        └── boxplot.png
```

## 9. Conclusion

This project helped me understand practical data visualization using Python Matplotlib and Seaborn. I learned how to create different types of charts, apply professional visualization themes, customize chart layouts, add titles and labels, highlight important data points using annotations, and save charts as high-resolution PNG images.

I also learned how to embed saved visualizations into Jupyter Notebook and organize project files for GitHub submission.

**Week 2 Day 1: Data Visualization using Matplotlib and Seaborn – Completed.**