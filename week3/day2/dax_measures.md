# Week 3 - Day 2: DAX Measures Documentation for Blinkit Sales Dashboard

## 1. Project Overview

This project focuses on documenting the DAX (Data Analysis Expressions)
calculations used in the Blinkit Sales Analytics dashboard developed in
Microsoft Power BI. The objective is to calculate business KPIs, analyze
order performance, track year-to-date and cumulative sales, and evaluate
estimated profitability.

The documentation covers basic measures, conditional calculations using
`CALCULATE()`, time-intelligence calculations, running totals,
`EARLIER()`, calculated columns, and context transition.

**Project Type:** Data Analysis and Business Intelligence

**Tool:** Microsoft Power BI Desktop

**Main Table:** `Blinkit_Sales_Data`

**Deliverable:** `dax_measures.md`

> **Important:** Create the formulas under **Modeling → New measure**
> for measures and **Modeling → New column** for calculated columns. Do
> not create a measure as a column or vice versa.

------------------------------------------------------------------------

## 1. Basic KPI Measures

### 1.1 Total Sales

``` dax
Total Sales =
SUM(Blinkit_Sales_Data[Sales])
```

### 1.2 Total Revenue

``` dax
Total Revenue =
SUM(Blinkit_Sales_Data[Total_Amount])
```

### 1.3 Total Orders

``` dax
Total Orders =
DISTINCTCOUNT(Blinkit_Sales_Data[Order_ID])
```

### 1.4 Total Quantity

``` dax
Total Quantity =
SUM(Blinkit_Sales_Data[Quantity])
```

### 1.5 Total Delivery Fee

``` dax
Total Delivery Fee =
SUM(Blinkit_Sales_Data[Delivery_Fee])
```

### 1.6 Average Sales

``` dax
Average Sales =
AVERAGE(Blinkit_Sales_Data[Sales])
```

### 1.7 Average Rating

``` dax
Average Rating =
AVERAGE(Blinkit_Sales_Data[Rating])
```

### 1.8 Average Delivery Time

``` dax
Average Delivery Time =
AVERAGE(Blinkit_Sales_Data[Delivery_Time_Min])
```

------------------------------------------------------------------------

## 2. Order Status Measures

### 2.1 Delivered Orders

``` dax
Delivered Orders =
CALCULATE(
    [Total Orders],
    Blinkit_Sales_Data[Order_Status] = "Delivered"
)
```

### 2.2 Cancelled Orders

``` dax
Cancelled Orders =
CALCULATE(
    [Total Orders],
    Blinkit_Sales_Data[Order_Status] = "Cancelled"
)
```

### 2.3 Returned Orders

``` dax
Returned Orders =
CALCULATE(
    [Total Orders],
    Blinkit_Sales_Data[Order_Status] = "Returned"
)
```

### 2.4 Delivered Sales

``` dax
Delivered Sales =
CALCULATE(
    SUM(Blinkit_Sales_Data[Sales]),
    Blinkit_Sales_Data[Order_Status] = "Delivered"
)
```

------------------------------------------------------------------------

## 3. CALCULATE() Analysis Measures

### 3.1 Premium Customer Sales

``` dax
Premium Customer Sales =
CALCULATE(
    SUM(Blinkit_Sales_Data[Sales]),
    Blinkit_Sales_Data[Customer_Type] = "Premium"
)
```

### 3.2 Bengaluru Sales

``` dax
Bengaluru Sales =
CALCULATE(
    SUM(Blinkit_Sales_Data[Sales]),
    Blinkit_Sales_Data[City] = "Bengaluru"
)
```

### 3.3 High Rating Sales

``` dax
High Rating Sales =
CALCULATE(
    SUM(Blinkit_Sales_Data[Sales]),
    Blinkit_Sales_Data[Rating] >= 4
)
```

These measures use `CALCULATE()` to evaluate sales under a specified
filter. Other report filters and slicers can also affect the result,
subject to the filter context.

------------------------------------------------------------------------

## 4. Time Intelligence

### 4.1 YTD Sales

``` dax
YTD Sales =
CALCULATE(
    SUM(Blinkit_Sales_Data[Sales]),
    DATESYTD(Blinkit_Sales_Data[Order_Date])
)
```

**Use:** Year-to-date sales in a KPI card or time-based visual.

**Requirement:** Set `Order_Date` to the **Date** data type in Power BI.
This project uses the same data table for the calculation, as requested;
a dedicated Date table is a common production best practice.

### 4.2 Running Total Sales (Measure)

``` dax
Running Total Sales =
VAR CurrentDate =
    MAX(Blinkit_Sales_Data[Order_Date])
RETURN
CALCULATE(
    [Total Sales],
    FILTER(
        ALLSELECTED(Blinkit_Sales_Data[Order_Date]),
        Blinkit_Sales_Data[Order_Date] <= CurrentDate
    )
)
```

**Use:** Cumulative sales over the selected date range. This measure
respects the selected date range and other applicable slicers.

------------------------------------------------------------------------

## 5. Estimated Profit and Profit Margin

> **Data limitation:** The dataset does not contain an actual
> product-cost column. The following calculation assumes estimated
> product cost is 70% of `Item_MRP × Quantity`. This is a training
> assumption only; it is not actual Blinkit cost or actual company
> profit. Keep the word **Estimated** in report labels.

### 5.1 Estimated Product Cost (Calculated Column)

``` dax
Estimated Product Cost =
Blinkit_Sales_Data[Item_MRP] *
Blinkit_Sales_Data[Quantity] * 0.70
```

### 5.2 Estimated Profit (Calculated Column)

``` dax
Estimated Profit =
Blinkit_Sales_Data[Sales] -
Blinkit_Sales_Data[Estimated Product Cost]
```

### 5.3 Profit Margin % (Calculated Column)

``` dax
Profit Margin % =
DIVIDE(
    Blinkit_Sales_Data[Estimated Profit],
    Blinkit_Sales_Data[Sales],
    0
) * 100
```

### 5.4 Estimated Profit (Measure)

``` dax
Estimated Profit =
SUM(Blinkit_Sales_Data[Estimated Profit])
```

### 5.5 Profit Margin % (Measure)

``` dax
Profit Margin % =
DIVIDE(
    [Estimated Profit],
    [Total Sales],
    0
) * 100
```

**Important for visuals:** Use the **Profit Margin % measure**, not
`SUM(Profit Margin %)` from the calculated column. Summing percentages
is generally not meaningful. The measure calculates the overall weighted
margin as total estimated profit divided by total sales.

------------------------------------------------------------------------

## 6. Running Total Using EARLIER() (Calculated Column)

This calculated column was discussed to demonstrate `EARLIER()` and row
context. It accumulates sales by date and uses `Order_ID` as a
tie-breaker for rows on the same date.

``` dax
Running Total EARLIER =
SUMX(
    FILTER(
        ALL(Blinkit_Sales_Data),
        Blinkit_Sales_Data[Order_Date]
            < EARLIER(Blinkit_Sales_Data[Order_Date])
        ||
        (
            Blinkit_Sales_Data[Order_Date]
                = EARLIER(Blinkit_Sales_Data[Order_Date])
            &&
            Blinkit_Sales_Data[Order_ID]
                <= EARLIER(Blinkit_Sales_Data[Order_ID])
        )
    ),
    Blinkit_Sales_Data[Sales]
)
```

**Note:** This is a calculated column, not a measure. It is a learning
example for `EARLIER()`. For interactive dashboard running totals, use
the `Running Total Sales` measure above.

------------------------------------------------------------------------

## 7. Context Transition Example (Calculated Column)

This calculated column demonstrates how `CALCULATE()` converts the
current row context into filter context and calculates the total sales
for that row's city.

``` dax
City Total Sales =
CALCULATE(
    SUM(Blinkit_Sales_Data[Sales]),
    ALLEXCEPT(
        Blinkit_Sales_Data,
        Blinkit_Sales_Data[City]
    )
)
```

The same city total will appear on each row belonging to that city. This
is mainly a learning/example column; use the `Total Sales` measure with
`City` on a chart axis for normal city-wise dashboard analysis.

------------------------------------------------------------------------

## 8. Dashboard Visual Field Mapping

  ---------------------------------------------------------------------
  Dashboard visual / KPI             Field or measure
  ---------------------------------- ----------------------------------
  Total Sales KPI                    `[Total Sales]`

  Total Orders KPI                   `[Total Orders]`

  YTD Sales KPI / trend              `[YTD Sales]`

  Running sales trend / tooltip      `[Running Total Sales]`

  Average Rating KPI                 `[Average Rating]`

  Average Delivery Time KPI          `[Average Delivery Time]`

  City-wise Sales                    Axis: `City`; Values:
                                     `[Total Sales]`

  Category-wise Sales                Legend/Axis: `Item_Type`; Values:
                                     `[Total Sales]`

  Order Status Analysis              Axis/Legend: `Order_Status`;
                                     Values: `[Total Orders]`

  Customer Type Analysis             Axis: `Customer_Type`; Values:
                                     `[Total Sales]`

  Delivery Performance               Delivery category field; Values:
                                     `[Total Orders]` and
                                     `[Average Delivery Time]`

  Profit Analysis by City            Axis: `City`; Values:
                                     `[Estimated Profit]` and
                                     `[Profit Margin %]`
  ---------------------------------------------------------------------

**Delivery Category:** The screenshot shows delivery categories (for
example, Slow/Fast), but the exact calculated-column rule or threshold
was not provided in the project details available for this document. Use
the same `Delivery Category` field/rule already present in your PBIX; do
not assume a new threshold without confirming it.

------------------------------------------------------------------------

## 9. DAX Concepts Used

-   **SUM()** -- adds numeric values in the current filter context.
-   **AVERAGE()** -- calculates the arithmetic average.
-   **DISTINCTCOUNT()** -- counts unique order IDs.
-   **CALCULATE()** -- evaluates an expression after modifying filter
    context.
-   **DATESYTD()** -- returns dates from the beginning of the year
    through the current date context.
-   **FILTER()** -- returns a filtered table.
-   **ALLSELECTED()** -- removes the visual's current date point while
    retaining external selections such as slicers.
-   **SUMX()** -- iterates over a table and evaluates an expression row
    by row.
-   **EARLIER()** -- refers to an earlier row context, commonly used in
    calculated columns.
-   **DIVIDE()** -- performs safe division and allows an alternate
    result when the denominator is zero.
-   **VAR / RETURN** -- stores and returns an intermediate calculation.
-   **ALLEXCEPT()** -- removes filters from a table except for the
    specified columns.

### Row Context, Filter Context and Context Transition

-   **Row context:** evaluates an expression for the current row,
    commonly in a calculated column or iterator such as `SUMX()`.
-   **Filter context:** filters applied by slicers, visual axes,
    page/report filters, or DAX filter expressions.
-   **Context transition:** `CALCULATE()` can convert an existing row
    context into filter context.

------------------------------------------------------------------------

## 10. Validation Checklist

-   [ ] Confirm the model table is named `Blinkit_Sales_Data`.
-   [ ] Confirm `Order_Date` has the Date data type.
-   [ ] Create measures using **New measure**.
-   [ ] Create calculated columns using **New column**.
-   [ ] Check that `[Total Orders]` counts distinct `Order_ID` values.
-   [ ] Check YTD results against the selected year and date range.
-   [ ] Check running total increases cumulatively over dates.
-   [ ] Use `[Profit Margin %]` measure in visuals; do not sum row-level
    percentages.
-   [ ] Label cost-based profit and margin as estimated.
-   [ ] Test slicer interactions across all visuals.

------------------------------------------------------------------------

**Project:** Blinkit Sales & Performance Analysis using Power BI\
**Tool:** Microsoft Power BI Desktop\
**File:** `dax_measures.md`

------------------------------------------------------------------------

## 11. Week 3 -- Day 2: Git & GitHub Workflow

**Task:** Document the DAX measures used in the Blinkit Sales Analytics
Power BI dashboard and push the documentation to GitHub.

### 11.1 Suggested project folder structure

``` text
Blinkit-Sales-Analytics/
│
├── data/
│   └── Blinkit_Sales_Data_200_Rows.csv
│
├── dax_measures.md
├── README.md
└── blinkit_sales_dashboard.pbix
```

> Keep the actual `.pbix` file in the project only if it is available
> and your repository size policy allows it. Do not create an empty
> placeholder file.

### 11.2 Open the project folder in VS Code

Open the terminal in the project folder:

``` bash
cd path/to/Blinkit-Sales-Analytics
```

If this folder is already a Git repository, continue with the commands
below. If it is not yet connected to GitHub, first clone your existing
repository or initialize and connect it to the correct remote
repository.

### 11.3 Pull the latest changes

``` bash
git pull origin main
```

This downloads and merges the latest changes from the remote `main`
branch. If your project uses a different default branch, replace `main`
with that branch name.

### 11.4 Check Git status

``` bash
git status
```

This shows modified, new, deleted and untracked files.

### 11.5 Create and switch to the Week 3 Day 2 branch

``` bash
git checkout -b feature/week-3-day-2
```

If the branch already exists locally:

``` bash
git checkout feature/week-3-day-2
```

### 11.6 Add the DAX documentation

Make sure `dax_measures.md` is saved inside the project folder, then
stage it:

``` bash
git add dax_measures.md
```

To stage all intended project changes:

``` bash
git add .
```

Review staged changes before committing:

``` bash
git status
git diff --cached
```

### 11.7 Commit the changes

``` bash
git commit -m "docs: add Blinkit Power BI DAX measures for week 3 day 2"
```

### 11.8 Push the branch to GitHub

``` bash
git push -u origin feature/week-3-day-2
```

The `-u` option sets the upstream branch, so future pushes and pulls can
usually use the shorter commands.

### 11.9 Pull and push after future updates

Before starting new work:

``` bash
git pull
```

After editing and saving files:

``` bash
git add .
git commit -m "docs: update Blinkit dashboard documentation"
git push
```

### 11.10 Verify the GitHub upload

1.  Open your GitHub repository.
2.  Select the `feature/week-3-day-2` branch.
3.  Confirm that `dax_measures.md` is visible.
4.  Open the file and check that the DAX code blocks and headings render
    correctly.
5.  Create a Pull Request from `feature/week-3-day-2` into `main` if
    your internship workflow requires a PR.
6.  Add a clear PR title and description, then submit it.

**Important:** A successful local commit does not mean the file has been
pushed. Confirm the file is visible on GitHub after running `git push`.

------------------------------------------------------------------------

## 12. Week 3 -- Day 2: Internship Submission Notes

### What did you work on today?

Worked on documenting the DAX calculations used in the Blinkit Sales
Analytics Power BI dashboard. Created `dax_measures.md` containing KPI
measures, order-status calculations, CALCULATE examples, YTD Sales,
Running Total, EARLIER(), estimated profit, profit margin, and context
transition. Also documented the dashboard visual-to-measure mapping,
validation checklist, and Git/GitHub workflow. Prepared the changes for
GitHub commit and push.

### Tools / Technologies Used

-   Microsoft Power BI Desktop
-   DAX (Data Analysis Expressions)
-   Git
-   GitHub
-   Visual Studio Code
-   Markdown (`.md`)

### Challenges / Blockers

-   Organising measures and calculated columns separately to avoid
    confusion.
-   Understanding filter context, row context and context transition.
-   Ensuring YTD and running-total calculations use the correct date
    column.
-   Documenting estimated profit carefully because the dataset does not
    contain an actual product-cost field.
-   Verifying the correct Git branch and remote repository before
    pushing changes.

### Pull Request Description

**Title:** `Week 3 Day 2: Document Blinkit Power BI DAX Measures`

**Description:**

``` markdown
## What did I work on?
- Documented the DAX measures used in the Blinkit Sales Analytics dashboard.
- Added basic KPI and order-status measures.
- Added CALCULATE(), YTD Sales and Running Total examples.
- Documented EARLIER() and context transition examples.
- Added estimated profit and profit margin calculations with their assumptions.
- Added dashboard visual mapping and a validation checklist.
- Included Git and GitHub commands for pull, branch, commit and push.

## File Added
- dax_measures.md

## Tools Used
- Power BI Desktop
- DAX
- Git
- GitHub
- Markdown

## Validation
- Reviewed measure and calculated-column formulas.
- Checked the table and column names against the project dataset.
- Documented the estimated-cost assumption.
- Verified the Git status before committing.
```

### Suggested commit message

``` bash
git commit -m "docs: add Blinkit Power BI DAX measures for week 3 day 2"
```

### Completion Checklist

-   [ ] DAX measures documented in `dax_measures.md`
-   [ ] Measures and calculated columns clearly separated
-   [ ] Date column data type checked
-   [ ] Estimated profit assumption documented
-   [ ] `git pull` completed successfully
-   [ ] Correct feature branch selected
-   [ ] Changes staged and reviewed
-   [ ] Commit created successfully
-   [ ] Feature branch pushed to GitHub
-   [ ] File verified on GitHub
-   [ ] Pull Request created, if required by the internship

------------------------------------------------------------------------

## 11. Dashboard Visual Mapping

The following measures are mapped to the Blinkit dashboard visuals.

  -----------------------------------------------------------------------
  Dashboard Visual / KPI              Fields / Measures
  ----------------------------------- -----------------------------------
  Total Sales KPI                     `[Total Sales]`

  Total Orders KPI                    `[Total Orders]`

  YTD Sales KPI / Trend               `[YTD Sales]`

  Running Total                       `[Running Total Sales]`

  Average Rating KPI                  `[Average Rating]`

  Average Delivery Time KPI           `[Average Delivery Time]`

  City-wise Sales                     Axis: `City`; Values:
                                      `[Total Sales]`

  Category-wise Sales                 Axis: `Item_Type`; Values:
                                      `[Total Sales]`

  Order Status Analysis               Axis: `Order_Status`; Values:
                                      `[Total Orders]`

  Customer Analysis                   Axis: `Customer_Type`; Values:
                                      `[Total Sales]`

  Delivery Performance                Delivery category; `[Total Orders]`
                                      and `[Average Delivery Time]`

  Profit Analysis by City             Axis: `City`; `[Estimated Profit]`
                                      and `[Profit Margin %]`
  -----------------------------------------------------------------------

**Note:** Use the `Profit Margin %` measure in visuals. Do not use `SUM`
of the row-level percentage column. The screenshot includes delivery
categories, but the exact category threshold is not specified here; use
the existing field/rule in the PBIX.

## 12. Tools & Technologies Used

  Tool / Technology            Purpose
  ---------------------------- ------------------------------------------------------
  Microsoft Power BI Desktop   Dashboard development
  DAX                          KPI and business calculations
  Power Query                  Data import and transformation
  Data Modeling                Organizing fields and relationships where applicable
  CSV                          Source dataset
  Visual Studio Code           Editing Markdown documentation
  Git                          Version control
  GitHub                       Repository hosting and internship submission
  Markdown                     DAX documentation

## 13. Git and GitHub Workflow

Git and GitHub are used to track documentation changes and submit the
Week 3 Day 2 work.

### Step 1: Open the Project Folder

Open the Blinkit project folder in VS Code and open its integrated
terminal.

``` bash
cd path/to/Blinkit-Sales-Analytics
```

Replace the example path with the actual local repository path.

### Step 2: Check the Current Branch and Working Tree

``` bash
git status
git branch
```

**Explanation:** Checks the current branch and shows modified,
untracked, or staged files.

### Step 3: Pull the Latest Changes

``` bash
git pull origin main
```

**Explanation:** Downloads and merges the latest changes from the remote
`main` branch before starting work. If the repository uses another
default branch, replace `main` with its actual branch name.

### Step 4: Create and Switch to the Feature Branch

``` bash
git checkout -b feature/week-3-day-2
```

**Explanation:** Creates a separate branch for Week 3 Day 2
documentation.

If the branch already exists locally, use:

``` bash
git checkout feature/week-3-day-2
```

### Step 5: Add the Documentation File

``` bash
git add dax_measures.md
```

To stage all intended changes for this task:

``` bash
git add .
```

### Step 6: Review Staged Changes

``` bash
git status
git diff --cached
```

**Explanation:** Confirms which files will be included in the commit and
reviews the staged changes.

### Step 7: Commit the Changes

``` bash
git commit -m "docs: add Blinkit DAX measures week-3-day-2"
```

**Explanation:** Saves the staged documentation changes with a
descriptive commit message.

### Step 8: Push the Feature Branch to GitHub

``` bash
git push -u origin feature/week-3-day-2
```

**Explanation:** Publishes the feature branch to the remote GitHub
repository and sets its upstream tracking branch.

### Step 9: Pull and Push Future Updates

Before starting later work:

``` bash
git pull
```

After editing files:

``` bash
git add .
git commit -m "docs: update Blinkit dashboard DAX documentation"
git push
```

### Step 10: Verify the GitHub Upload

1.  Open the GitHub repository.
2.  Select the `feature/week-3-day-2` branch.
3.  Confirm that `dax_measures.md` is visible.
4.  Open the file and verify that headings and DAX code blocks render
    correctly.
5.  Create a Pull Request from `feature/week-3-day-2` into `main`, if
    required by the internship workflow.

**Important:** A successful local commit does not mean the file has been
uploaded. Verify the file on GitHub after pushing.

## 14. Pull Request Details

**PR Title:**

Week 3 Day 2 - DAX Measures Documentation for Blinkit Sales Dashboard

**PR Description:**

### Overview

Completed Week 3 Day 2 documentation for the Blinkit Sales Analytics
Power BI dashboard. Documented the DAX measures and calculated columns
used for KPI reporting, sales analysis, order-status analysis, time
intelligence, and estimated profitability.

### Tasks Completed

-   Documented basic KPI measures such as Total Sales, Total Revenue,
    Total Orders, and Total Quantity.
-   Added Average Rating and Average Delivery Time measures.
-   Documented Delivered, Cancelled, and Returned Orders calculations.
-   Added `CALCULATE()` examples for customer, city, and rating-based
    sales analysis.
-   Created the YTD Sales calculation using `DATESYTD()`.
-   Documented the Running Total Sales measure.
-   Added the `EARLIER()` running-total calculated column example.
-   Documented estimated product cost, estimated profit, and profit
    margin calculations.
-   Explained row context, filter context, and context transition.
-   Added dashboard visual-to-measure mapping.
-   Added DAX validation checklist.
-   Documented Git and GitHub pull, branch, add, commit, and push
    workflow.

### Files Added / Updated

-   `dax_measures.md`

### Tools Used

-   Microsoft Power BI Desktop
-   DAX
-   Git
-   GitHub
-   Visual Studio Code
-   Markdown

### Learning Outcome

Improved practical understanding of DAX measures, calculated columns,
filter context, row context, context transition, time intelligence, and
cumulative calculations. Also practiced documenting Power BI
calculations and managing project files with Git and GitHub.

**Status:** Ready for Review

## 15. Internship Submission Details

### What did you work on today?

Worked on documenting the DAX calculations used in the Blinkit Sales
Analytics Power BI dashboard. Created `dax_measures.md` with basic KPI
measures, order-status calculations, `CALCULATE()` examples, YTD Sales,
Running Total, `EARLIER()`, estimated profit, profit margin, and context
transition. Also documented dashboard visual mapping, validation steps,
and Git/GitHub commands for version control and submission.

### Tools / Technologies Used

-   Microsoft Power BI Desktop
-   DAX (Data Analysis Expressions)
-   Git
-   GitHub
-   Visual Studio Code
-   Markdown

### Challenges / Blockers

-   Separating measures from calculated columns correctly.
-   Understanding row context, filter context, and context transition.
-   Applying date-based calculations using the correct Date column.
-   Calculating a running total while respecting slicer selections.
-   Documenting estimated profit carefully because the dataset does not
    contain an actual product-cost field.
-   Verifying the correct Git branch and remote repository before
    pushing changes.

## 16. Suggested Project Folder Structure

``` text
Blinkit-Sales-Analytics/
│
├── data/
│   └── Blinkit_Sales_Data_200_Rows.csv
│
├── dax_measures.md
├── README.md
└── blinkit_sales_dashboard.pbix
```

**Note:** Include the `.pbix` file only if it exists in your project
folder and is suitable for your repository. Adjust folder and file names
to match your actual GitHub repository.

## 17. Completion Checklist

-   [ ] Basic KPI measures documented.
-   [ ] Order-status measures documented.
-   [ ] `CALCULATE()` examples documented.
-   [ ] YTD Sales formula documented.
-   [ ] Running Total measure documented.
-   [ ] `EARLIER()` calculated column documented.
-   [ ] Estimated Profit and Profit Margin formulas documented.
-   [ ] Context transition example documented.
-   [ ] Dashboard visual mapping completed.
-   [ ] DAX formulas reviewed against the Power BI model.
-   [ ] `git pull` completed successfully.
-   [ ] Feature branch created or selected.
-   [ ] Changes staged and reviewed.
-   [ ] Commit created successfully.
-   [ ] Feature branch pushed to GitHub.
-   [ ] File verified on GitHub.
-   [ ] Pull Request created, if required.

## 18. Conclusion

This task helped me organize and document the DAX calculations used in
the Blinkit Sales Analytics dashboard. I practiced creating measures for
sales, revenue, orders, delivery, and customer analysis, and learned how
to use `CALCULATE()`, `DATESYTD()`, `FILTER()`, `ALLSELECTED()`,
`SUMX()`, `EARLIER()`, and `DIVIDE()`.

I also improved my understanding of calculated columns, row context,
filter context, and context transition. The documentation connects each
calculation to its dashboard use and includes validation notes for
accurate reporting.

Additionally, I practiced Git and GitHub workflows to manage the
documentation, create a feature branch, commit changes, push the branch,
and prepare a Pull Request.

**Week 3 Day 2: DAX Measures Documentation -- Completed.**

------------------------------------------------------------------------

## Author

 

**Project:** Blinkit Sales & Performance Analysis using Power BI

**Focus Area:** Data Analysis & Business Intelligence

**Technology:** Microsoft Power BI, DAX, Power Query, Git & GitHub
