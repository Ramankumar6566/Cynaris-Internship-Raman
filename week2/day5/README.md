# Week 2 - Day 5: NumPy Array Operations & Statistical Analysis

## Project Overview

This project focuses on numerical computing and data analysis using Python NumPy. It covers creating and manipulating multidimensional arrays, performing vectorized operations, applying boolean masking and fancy indexing, calculating statistical measures, and comparing the performance of NumPy operations with traditional Python loops.

The project uses numerical and sales-related data to understand how NumPy arrays can be processed efficiently, analyzed statistically, and used for high-performance numerical calculations.

**Learning Platform:** Cynaris Learning  
**Week:** 2  
**Day:** 5  
**Topic:** NumPy Array Operations & Statistical Analysis  
**Library:** NumPy  
**Additional Libraries:** Matplotlib, Time

## 1. Learning Objectives

- Understand NumPy and its importance in numerical computing.
- Learn how to create 1D, 2D, and 3D arrays.
- Perform array manipulation using NumPy.
- Understand array dimensions, shape, and size.
- Learn array indexing and slicing.
- Perform vectorized arithmetic operations.
- Apply aggregation functions using NumPy.
- Understand row-wise and column-wise calculations using axis.
- Apply boolean masking to filter array elements.
- Perform fancy indexing to select specific elements.
- Use `np.where()` for conditional operations.
- Calculate statistical measures using NumPy.
- Understand mean, median, standard deviation, variance, and percentiles.
- Calculate correlation between numerical variables.
- Compare Python loops with NumPy vectorized operations.
- Measure execution time using Python's time module.
- Visualize performance comparison using Matplotlib.
- Learn Git and GitHub workflow.

## 2. Project Information

**Project Name:** NumPy Array Operations and Statistical Analysis

**Notebook Name:** `numpy_analysis.ipynb`

**Programming Language:** Python

**Libraries Used:**

| Library | Purpose |
|---|---|
| NumPy | Numerical computing and array operations |
| Matplotlib | Performance comparison visualization |
| Time | Measuring execution time |
| Statistics | Calculating median execution time |

**Data Used:**

- Numerical arrays
- Sales-related numerical data
- Student marks data
- One million randomly generated numerical values for performance testing

## 3. NumPy Operations and Explanations

### Task 1: Create and Manipulate 1D, 2D, and 3D Arrays

Created NumPy arrays with different dimensions and performed array manipulation operations.

**Operation 1: Import NumPy and Create Arrays**

**Code:**

```python
import numpy as np

# Create 1D array
arr_1d = np.array([10, 20, 30, 40, 50])

# Create 2D array
arr_2d = np.array([
    [10, 20, 30],
    [40, 50, 60]
])

# Create 3D array
arr_3d = np.array([
    [[1, 2, 3], [4, 5, 6]],
    [[7, 8, 9], [10, 11, 12]]
])

print("1D Array:\n", arr_1d)
print("2D Array:\n", arr_2d)
print("3D Array:\n", arr_3d)
```

**Explanation:**

- `import numpy as np`: Imports NumPy.
- `np.array()`: Creates a NumPy array.
- 1D array: Contains elements in a single dimension.
- 2D array: Contains rows and columns.
- 3D array: Contains multiple 2D arrays.

**Operation 2: Check Array Properties**

```python
print("Dimensions:", arr_2d.ndim)
print("Shape:", arr_2d.shape)
print("Size:", arr_2d.size)
print("Data Type:", arr_2d.dtype)
```

**Explanation:**

- `ndim`: Returns the number of dimensions.
- `shape`: Returns the size of each dimension.
- `size`: Returns the total number of elements.
- `dtype`: Returns the data type of array elements.

**Operation 3: Reshape an Array**

```python
numbers = np.arange(1, 13)

reshaped_array = numbers.reshape(3, 4)

print("Original Array:", numbers)
print("Reshaped Array:\n", reshaped_array)
```

**Explanation:**

- `np.arange()`: Creates a sequence of numbers.
- `reshape()`: Changes the shape of an array without changing its elements.
- `(3, 4)`: Creates an array with 3 rows and 4 columns.

**Operation 4: Indexing, Updating, and Sorting**

```python
arr = np.array([50, 20, 40, 10, 30])

print("First Element:", arr[0])
print("Last Element:", arr[-1])

# Update an element
arr[1] = 25

# Sort array
sorted_array = np.sort(arr)

print("Updated Array:", arr)
print("Sorted Array:", sorted_array)
```

**Explanation:**

- Indexing: Accesses individual array elements.
- `arr[0]`: Accesses the first element.
- `arr[-1]`: Accesses the last element.
- Updating: Changes an existing element.
- `np.sort()`: Sorts array elements.

### Task 2: Perform Vectorized Operations and Aggregations

Performed arithmetic and mathematical operations directly on NumPy arrays without using traditional Python loops.

**Operation 1: Arithmetic Operations**

```python
a = np.array([10, 20, 30, 40])
b = np.array([2, 4, 5, 8])

print("Addition:", a + b)
print("Subtraction:", a - b)
print("Multiplication:", a * b)
print("Division:", a / b)
print("Power:", a ** 2)
```

**Explanation:**

- `+`: Adds corresponding elements.
- `-`: Subtracts corresponding elements.
- `*`: Multiplies corresponding elements.
- `/`: Divides corresponding elements.
- `**`: Performs power operations.

**Operation 2: Comparison Operations**

```python
numbers = np.array([10, 20, 30, 40, 50])

print(numbers > 25)
print(numbers == 30)
print(numbers < 40)
```

**Explanation:**

- `>`: Checks whether elements are greater than a value.
- `==`: Checks whether elements are equal to a value.
- `<`: Checks whether elements are smaller than a value.
- Returns Boolean values (`True` or `False`).

**Operation 3: Aggregation Functions**

```python
sales = np.array([
    [1000, 2000, 3000],
    [1500, 2500, 3500],
    [2000, 3000, 4000]
])

print("Total Sales:", np.sum(sales))
print("Average Sales:", np.mean(sales))
print("Maximum Sales:", np.max(sales))
print("Minimum Sales:", np.min(sales))
```

**Explanation:**

- `np.sum()`: Calculates the total.
- `np.mean()`: Calculates the average.
- `np.max()`: Returns the maximum value.
- `np.min()`: Returns the minimum value.

**Operation 4: Row-wise and Column-wise Aggregation**

```python
print("Column-wise Total:", np.sum(sales, axis=0))
print("Row-wise Total:", np.sum(sales, axis=1))

print("Column-wise Average:", np.mean(sales, axis=0))
print("Row-wise Average:", np.mean(sales, axis=1))
```

**Explanation:**

- `axis=0`: Performs calculations column-wise.
- `axis=1`: Performs calculations row-wise.
- `np.sum()`: Calculates totals.
- `np.mean()`: Calculates averages.

### Task 3: Apply Boolean Masking and Fancy Indexing

Used Boolean masking and fancy indexing to filter and select specific elements from NumPy arrays.

**Operation 1: Boolean Masking**

```python
marks = np.array([45, 78, 90, 32, 85, 60, 95])

# Select marks greater than 70
mask = marks > 70

print("Boolean Mask:", mask)
print("Filtered Marks:", marks[mask])
```

**Explanation:**

- `marks > 70`: Creates a Boolean condition.
- `mask`: Stores True and False values.
- `marks[mask]`: Returns only elements satisfying the condition.

**Operation 2: Multiple Conditions**

```python
marks = np.array([45, 78, 90, 32, 85, 60, 95])

# Marks between 60 and 90
filtered_marks = marks[
    (marks >= 60) & (marks <= 90)
]

print("Filtered Marks:", filtered_marks)
```

**Explanation:**

- `&`: Combines multiple conditions using AND.
- `|`: Combines conditions using OR.
- `~`: Reverses a Boolean condition.
- Parentheses are used around individual conditions.

**Operation 3: Fancy Indexing**

```python
numbers = np.array([10, 20, 30, 40, 50, 60])

selected_values = numbers[[0, 2, 4]]

print("Selected Elements:", selected_values)
```

**Explanation:**

- Fancy indexing selects specific elements using index positions.
- `[0, 2, 4]`: Selects elements at the given positions.
- Multiple elements can be selected in a single operation.

**Operation 4: 2D Array Fancy Indexing**

```python
data = np.array([
    [10, 20, 30],
    [40, 50, 60],
    [70, 80, 90]
])

selected_rows = data[[0, 2]]

print("Selected Rows:\n", selected_rows)
```

**Explanation:**

- `data[[0, 2]]`: Selects the first and third rows.
- Fancy indexing can be used with multidimensional arrays.

**Operation 5: Use np.where()**

```python
marks = np.array([45, 78, 90, 32, 85, 60, 95])

result = np.where(marks >= 60, "Pass", "Fail")

print("Student Results:", result)
```

**Explanation:**

- `np.where()`: Applies a condition to array elements.
- `marks >= 60`: Checks the passing condition.
- `"Pass"`: Returned when the condition is True.
- `"Fail"`: Returned when the condition is False.

### Task 4: Perform Statistical Analysis Using NumPy

Calculated different statistical measures to understand numerical data and relationships between variables.

**Operation 1: Mean, Median, and Standard Deviation**

```python
sales = np.array([1000, 2000, 3000, 4000, 5000])

print("Mean:", np.mean(sales))
print("Median:", np.median(sales))
print("Standard Deviation:", np.std(sales))
```

**Explanation:**

- `np.mean()`: Calculates the average.
- `np.median()`: Returns the middle value.
- `np.std()`: Measures the spread of values around the mean.

**Operation 2: Variance and Percentile**

```python
sales = np.array([1000, 2000, 3000, 4000, 5000])

print("Variance:", np.var(sales))
print("25th Percentile:", np.percentile(sales, 25))
print("50th Percentile:", np.percentile(sales, 50))
print("75th Percentile:", np.percentile(sales, 75))
```

**Explanation:**

- `np.var()`: Measures the average squared deviation from the mean.
- `np.percentile()`: Calculates a value below which a given percentage of observations falls.
- 50th percentile represents the median.

**Operation 3: Minimum and Maximum Values**

```python
sales = np.array([1000, 2000, 3000, 4000, 5000])

print("Minimum:", np.min(sales))
print("Maximum:", np.max(sales))
print("Range:", np.max(sales) - np.min(sales))
```

**Explanation:**

- `np.min()`: Returns the smallest value.
- `np.max()`: Returns the largest value.
- Range: Calculates the difference between maximum and minimum values.

**Operation 4: Correlation Analysis**

```python
advertising = np.array([10, 20, 30, 40, 50])
sales = np.array([15, 25, 35, 45, 55])

correlation = np.corrcoef(advertising, sales)

print("Correlation Matrix:\n", correlation)
```

**Explanation:**

- `np.corrcoef()`: Calculates the correlation coefficient matrix.
- Positive correlation: Variables tend to increase together.
- Negative correlation: One variable tends to decrease when the other increases.
- Near-zero correlation: Indicates little or no linear relationship.
- Correlation does not necessarily mean causation.

### Task 5: Compare NumPy Performance with Python Loops

Compared the execution time of traditional Python loops with NumPy vectorized operations using one million numerical values.

**Operation 1: Import Required Libraries and Create Data**

```python
import numpy as np
import time
import statistics

# Generate one million random values
data = np.random.rand(1_000_000)

# Convert NumPy array into Python list
python_data = data.tolist()

print("Total Elements:", len(data))
```

**Explanation:**

- `np.random.rand()`: Generates random numerical values.
- `1_000_000`: Creates one million elements.
- `tolist()`: Converts a NumPy array into a Python list.
- `time`: Measures execution time.
- `statistics`: Helps calculate median execution time.

**Operation 2: Python Loop Performance**

```python
start_time = time.perf_counter()

python_result = []

for value in python_data:
    python_result.append(value * 2)

python_time = time.perf_counter() - start_time

print("Python Loop Time:", python_time)
```

**Explanation:**

- `time.perf_counter()`: Measures high-resolution execution time.
- `for`: Iterates through every element.
- `append()`: Adds calculated values to a new list.
- `python_time`: Stores total execution time.

**Operation 3: NumPy Vectorized Performance**

```python
start_time = time.perf_counter()

numpy_result = data * 2

numpy_time = time.perf_counter() - start_time

print("NumPy Execution Time:", numpy_time)
```

**Explanation:**

- `data * 2`: Multiplies every array element by 2.
- NumPy performs the operation without writing an explicit Python loop.
- `numpy_time`: Stores NumPy execution time.

**Operation 4: Compare Performance**

```python
speedup = python_time / numpy_time

print("Python Time:", python_time)
print("NumPy Time:", numpy_time)
print("Speedup:", speedup, "times faster")
```

**Explanation:**

- `python_time`: Execution time of Python loop.
- `numpy_time`: Execution time of NumPy operation.
- `speedup`: Calculates the relative performance difference.
- Actual execution time depends on the computer and environment.

**Operation 5: Validate Results**

```python
print(
    "Results Match:",
    np.allclose(python_result, numpy_result)
)
```

**Explanation:**

- `np.allclose()`: Checks whether two numerical arrays contain approximately equal values.
- Returns `True` when the results match within the default tolerance.

**Operation 6: Repeat Benchmark and Calculate Median**

```python
python_times = []
numpy_times = []

for i in range(5):

    start = time.perf_counter()

    python_result = []

    for value in python_data:
        python_result.append(value * 2)

    python_times.append(time.perf_counter() - start)

    start = time.perf_counter()

    numpy_result = data * 2

    numpy_times.append(time.perf_counter() - start)

python_median = statistics.median(python_times)
numpy_median = statistics.median(numpy_times)

print("Python Median Time:", python_median)
print("NumPy Median Time:", numpy_median)

print("Speedup:", python_median / numpy_median)
```

**Explanation:**

- Repeats both operations five times.
- Stores execution times in separate lists.
- `statistics.median()`: Calculates the median execution time.
- Median helps reduce the influence of unusually high or low timing measurements.

**Operation 7: Visualize Performance Comparison**

```python
import matplotlib.pyplot as plt

methods = ["Python Loop", "NumPy"]
execution_times = [python_median, numpy_median]

plt.bar(methods, execution_times)

plt.title("Python vs NumPy Performance")
plt.xlabel("Method")
plt.ylabel("Execution Time (Seconds)")

plt.show()
```

**Explanation:**

- `plt.bar()`: Creates a bar chart.
- `methods`: Contains the comparison labels.
- `execution_times`: Contains measured execution times.
- `plt.title()`: Adds a chart title.
- `plt.xlabel()`: Labels the X-axis.
- `plt.ylabel()`: Labels the Y-axis.
- `plt.show()`: Displays the chart.

## 4. NumPy Operations and Analysis Summary

Completed different numerical computing and statistical analysis operations using NumPy.

**Operations Summary:**

| Operation | Function | Purpose |
|---|---|---|
| Array Creation | `np.array()` | Creates NumPy arrays |
| Array Sequence | `np.arange()` | Generates numerical sequences |
| Dimensions | `ndim` | Returns array dimensions |
| Shape | `shape` | Returns array structure |
| Size | `size` | Returns total elements |
| Reshaping | `reshape()` | Changes array shape |
| Sorting | `np.sort()` | Sorts array elements |
| Vectorization | Arithmetic operators | Performs element-wise calculations |
| Aggregation | `np.sum()` | Calculates total |
| Average | `np.mean()` | Calculates average |
| Boolean Masking | Boolean conditions | Filters array elements |
| Fancy Indexing | Index lists | Selects specific elements |
| Conditional Selection | `np.where()` | Applies conditional operations |
| Median | `np.median()` | Calculates middle value |
| Standard Deviation | `np.std()` | Measures data spread |
| Variance | `np.var()` | Measures data variability |
| Percentile | `np.percentile()` | Calculates percentile values |
| Correlation | `np.corrcoef()` | Measures linear relationship |
| Performance | `time.perf_counter()` | Measures execution time |
| Visualization | `plt.bar()` | Compares execution times |

### Generated Output

| Output | Purpose |
|---|---|
| NumPy arrays | Stores numerical data |
| Filtered arrays | Stores selected elements |
| Statistical results | Stores calculated statistical measures |
| Performance comparison | Compares Python and NumPy execution times |
| Performance chart | Visualizes execution-time differences |

### Data Processing Steps

1. Imported NumPy and other required libraries.
2. Created 1D, 2D, and 3D arrays.
3. Explored array properties and manipulation.
4. Performed vectorized arithmetic operations.
5. Applied aggregation functions.
6. Practiced Boolean masking and fancy indexing.
7. Calculated statistical measures.
8. Performed correlation analysis.
9. Compared Python loops with NumPy vectorization.
10. Visualized execution-time comparison.

## 5. Important NumPy Functions and Methods

| Function / Method | Description |
|---|---|
| `np.array()` | Creates NumPy arrays |
| `np.arange()` | Creates a numerical sequence |
| `np.random.rand()` | Generates random values |
| `ndim` | Returns dimensions |
| `shape` | Returns array shape |
| `size` | Returns total elements |
| `dtype` | Returns data type |
| `reshape()` | Changes array shape |
| `np.sort()` | Sorts array elements |
| `np.sum()` | Calculates sum |
| `np.mean()` | Calculates average |
| `np.max()` | Returns maximum value |
| `np.min()` | Returns minimum value |
| `np.median()` | Calculates median |
| `np.std()` | Calculates standard deviation |
| `np.var()` | Calculates variance |
| `np.percentile()` | Calculates percentiles |
| `np.corrcoef()` | Calculates correlation |
| `np.where()` | Performs conditional selection |
| `np.allclose()` | Compares numerical results |
| `tolist()` | Converts array into a Python list |

## 6. Git and GitHub Workflow

Used Git and GitHub for version control, project management, and submitting the completed internship tasks.

### Step 1: Check Git Status

```bash
git status
```

**Explanation:** Checks modified, untracked, and staged files in the repository.

### Step 2: Create Feature Branch

```bash
git checkout -b feature/week-2-day-5
```

**Explanation:** Creates a new feature branch for Week 2 Day 5 tasks and switches to it.

### Step 3: Add Project Files

```bash
git add .
```

**Explanation:** Adds all new and modified project files to the staging area.

### Step 4: Commit Changes

```bash
git commit -m "feat: numpy-array-operations-statistical-analysis week-2-day-5"
```

**Explanation:** Saves the staged changes with a meaningful commit message.

### Step 5: Push to GitHub

```bash
git push -u origin feature/week-2-day-5
```

**Explanation:** Pushes the feature branch and its commits to the remote GitHub repository.

### Step 6: Create Pull Request

1. Open your GitHub repository.
2. Select Pull Requests.
3. Click New Pull Request.
4. Select the base branch: `main`.
5. Select the compare branch: `feature/week-2-day-5`.
6. Click Create Pull Request.
7. Add the PR title and description.
8. Submit the Pull Request for review.

## 7. Pull Request Details

**PR Title:**

Week 2 Day 5 - NumPy Array Operations and Statistical Analysis

**PR Description:**

### Overview

Completed Week 2 Day 5 NumPy Array Operations and Statistical Analysis practical tasks using Python NumPy.

### Tasks Completed

- Created and manipulated 1D, 2D, and 3D NumPy arrays.
- Explored array dimensions, shape, size, and data types.
- Practiced array indexing, updating, sorting, and reshaping.
- Performed vectorized arithmetic and comparison operations.
- Applied aggregation functions using NumPy.
- Practiced row-wise and column-wise calculations using axis.
- Applied Boolean masking and fancy indexing.
- Used `np.where()` for conditional selection.
- Calculated mean, median, standard deviation, and variance.
- Performed percentile and correlation analysis.
- Compared Python loops with NumPy vectorized operations.
- Measured execution time using `time.perf_counter()`.
- Repeated performance tests and calculated median execution times.
- Visualized performance comparison using Matplotlib.
- Used Git and GitHub for version control and project submission.

### Deliverables

- `README.md`
- `numpy_analysis.ipynb`
- NumPy array operation examples
- Statistical analysis examples
- Python vs NumPy performance comparison
- Performance comparison chart (if saved)

### Learning Outcome

Learned how to create, manipulate, and analyze multidimensional arrays using NumPy. Practiced vectorized operations, Boolean masking, fancy indexing, statistical calculations, and correlation analysis.

Also improved practical understanding of numerical computing and performance optimization by comparing traditional Python loops with NumPy vectorized operations.

**Status:** Ready for Review

## 8. Project Folder Structure

```text
week2/
│
├── 
│
└── day5/
    ├── README.md
    ├── numpy_analysis.ipynb
    └── performance_comparison.png
```

**Note:** Save the performance chart as `performance_comparison.png` only if you export it from your notebook. The notebook and README are the main project files.

## 9. Conclusion

This project helped me understand numerical computing and statistical analysis using Python NumPy. I learned how to create and manipulate multidimensional arrays, perform vectorized operations, apply Boolean masking and fancy indexing, and calculate important statistical measures.

I also practiced correlation analysis and compared the performance of traditional Python loops with NumPy vectorized operations using one million numerical values.

These operations improved my understanding of efficient numerical data processing, statistical analysis, and performance optimization using Python.

**Week 2 Day 5: NumPy Array Operations & Statistical Analysis – Completed.**