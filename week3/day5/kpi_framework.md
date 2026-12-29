# Flipkart Retail Sales KPI Framework

**Project:** Flipkart Sales Performance Analysis\
**Business Type:** Retail / E-commerce\
**Dataset:** `Flipkart_Sales_Data.csv`\
**Reporting Period:** 2025 sample dataset

## 1. Project Objective

This KPI framework defines ten key performance indicators (KPIs) to
monitor sales, profitability, order fulfilment, returns, discounts and
delivery performance. Each KPI includes its formula, business owner,
reporting frequency and illustrative target.

> **Note:** Targets in this document are proposed assignment targets,
> not official Flipkart corporate targets. The formulas should be
> implemented consistently with the dataset and the business definition
> agreed by stakeholders.

## 2. KPI Definitions

  ------------------------------------------------------------------------------------------
             No. KPI            Formula              Owner        Frequency   Illustrative
                                                                              Target
  -------------- -------------- -------------------- ------------ ----------- --------------
               1 Total Sales    Sum of               Sales        Daily /     ≥ ₹3,00,000
                                `Total_Amount_INR`   Manager      Monthly     per month
                                for Delivered orders                          

               2 Total Profit   Sum of `Profit_INR`  Finance      Monthly     ≥ ₹60,000 per
                                for Delivered orders Manager                  month

               3 Profit Margin  (Total Profit ÷      Finance      Monthly     ≥ 20%
                 %              Total Sales) × 100   Manager                  

               4 Average Order  Total Sales ÷ Number Sales        Weekly      ≥ ₹15,000
                 Value (AOV)    of Delivered Orders  Manager                  

               5 Order          (Delivered Orders ÷  Operations   Daily       ≥ 85%
                 Completion     Total Orders) × 100  Manager                  
                 Rate                                                         

               6 Cancellation   (Cancelled Orders ÷  Operations   Daily       ≤ 5%
                 Rate           Total Orders) × 100  Manager                  

               7 Return Rate    (Returned Orders ÷   Customer     Weekly      ≤ 5%
                                Total Orders) × 100  Service                  
                                                     Manager                  

               8 Average        Average of           Marketing    Weekly      ≤ 15%
                 Discount %     `Discount_Percent`   Manager                  
                                for the selected                              
                                order population                              

               9 On-Time        (Delivered orders    Logistics    Daily       ≥ 95%
                 Delivery Rate  where actual         Manager                  
                                delivery days ≤                               
                                estimated delivery                            
                                days ÷ Delivered                              
                                Orders) × 100                                 

              10 Average        Average of           Logistics    Weekly      ≤ 5 days
                 Delivery Time  (`Delivery_Date` −   Manager                  
                                `Order_Date`) in                              
                                days for Delivered                            
                                orders                                        
  ------------------------------------------------------------------------------------------

### KPI Calculation Notes

-   **Total Orders:** Distinct count of `Order_ID`, including all order
    statuses.
-   **Delivered Orders:** Distinct count of orders where
    `Order_Status = "Delivered"`.
-   **Cancelled Orders:** Distinct count of orders where
    `Order_Status = "Cancelled"`.
-   **Returned Orders:** Distinct count of orders where
    `Order_Status = "Returned"`.
-   **Actual delivery days:** Difference between `Delivery_Date` and
    `Order_Date`. Exclude blank delivery dates.
-   For revenue and profit reporting, use delivered orders unless a KPI
    definition explicitly states otherwise.
-   Calculate rates using the same filter context and clearly disclose
    whether the denominator includes all orders or only delivered
    orders.

## 3. Leading vs. Lagging Indicator Classification

### Leading Indicators

Leading indicators provide early signals that may influence future
business outcomes. They help managers take preventive or corrective
action.

  -----------------------------------------------------------------------
  KPI                                 Reason for Classification
  ----------------------------------- -----------------------------------
  Cancellation Rate                   A rising rate can warn of future
                                      lost sales and fulfilment issues.

  Return Rate                         Increasing returns can signal
                                      product, quality or expectation
                                      problems.

  Average Discount %                  Discount decisions can influence
                                      future demand and margins.

  On-Time Delivery Rate               Delivery performance can influence
                                      future customer satisfaction and
                                      repeat purchases.

  Average Delivery Time               Longer delivery times can create
                                      future customer dissatisfaction.
  -----------------------------------------------------------------------

### Lagging Indicators

Lagging indicators measure results that have already occurred.

  -----------------------------------------------------------------------
  KPI                                 Reason for Classification
  ----------------------------------- -----------------------------------
  Total Sales                         Measures revenue from completed,
                                      delivered orders.

  Total Profit                        Measures profit already generated.

  Profit Margin %                     Measures realised profitability.

  Average Order Value (AOV)           Measures the average value of
                                      completed orders.

  Order Completion Rate               Measures the share of orders that
                                      were successfully delivered.
  -----------------------------------------------------------------------

## 4. Dashboard Requirements

**Dashboard title:** Flipkart Sales Performance Analysis

### KPI Cards

Display these ten cards: 1. Total Sales 2. Total Profit 3. Profit Margin
% 4. Average Order Value 5. Delivered Orders 6. Cancellation Rate % 7.
Return Rate % 8. Average Discount % 9. On-Time Delivery % 10. Average
Delivery Days

### Recommended Charts

  -----------------------------------------------------------------------
  Visual                  Fields / Measure        Purpose
  ----------------------- ----------------------- -----------------------
  Monthly Sales Trend     Month of `Order_Date`   Track sales movement
                          and Total Sales         over time

  Profit by Category      `Category` and Total    Compare category
                          Profit                  profitability

  Orders by Status        `Order_Status` and      Understand delivered,
                          count of `Order_ID`     cancelled and returned
                                                  orders

  Sales by City           `City` and Total Sales  Compare geographic
                                                  performance

  Top 10 Products by      `Product_Name` and      Identify leading
  Sales                   Total Sales             products
  -----------------------------------------------------------------------

### Recommended Slicers

-   `Order_Date`
-   `City`
-   `Category`
-   `Gender`
-   `Payment_Method`
-   `Sales_Channel`

## 5. Sample DAX Measures

Assumed Power BI table name: `Flipkart_Sales_Data`.

``` dax
Total Orders =
DISTINCTCOUNT(Flipkart_Sales_Data[Order_ID])
```

``` dax
Delivered Orders =
CALCULATE(
    [Total Orders],
    Flipkart_Sales_Data[Order_Status] = "Delivered"
)
```

``` dax
Total Sales =
CALCULATE(
    SUM(Flipkart_Sales_Data[Total_Amount_INR]),
    Flipkart_Sales_Data[Order_Status] = "Delivered"
)
```

``` dax
Total Profit =
CALCULATE(
    SUM(Flipkart_Sales_Data[Profit_INR]),
    Flipkart_Sales_Data[Order_Status] = "Delivered"
)
```

``` dax
Profit Margin % =
DIVIDE([Total Profit], [Total Sales], 0)
```

Format `Profit Margin %` as Percentage in Power BI. Do not multiply by
100 when using Percentage formatting.

``` dax
Average Order Value =
DIVIDE([Total Sales], [Delivered Orders], 0)
```

``` dax
Cancelled Orders =
CALCULATE(
    [Total Orders],
    Flipkart_Sales_Data[Order_Status] = "Cancelled"
)
```

``` dax
Cancellation Rate % =
DIVIDE([Cancelled Orders], [Total Orders], 0)
```

``` dax
Returned Orders =
CALCULATE(
    [Total Orders],
    Flipkart_Sales_Data[Order_Status] = "Returned"
)
```

``` dax
Return Rate % =
DIVIDE([Returned Orders], [Total Orders], 0)
```

``` dax
Average Discount % =
AVERAGE(Flipkart_Sales_Data[Discount_Percent]) / 100
```

Format the discount measure as Percentage. This version averages the
discount across the currently selected rows; if the business wants
delivered-orders-only discount, add a Delivered status filter.

``` dax
Average Delivery Days =
AVERAGEX(
    FILTER(
        Flipkart_Sales_Data,
        Flipkart_Sales_Data[Order_Status] = "Delivered"
            && NOT ISBLANK(Flipkart_Sales_Data[Delivery_Date])
    ),
    DATEDIFF(
        Flipkart_Sales_Data[Order_Date],
        Flipkart_Sales_Data[Delivery_Date],
        DAY
    )
)
```

For the on-time delivery measure, create a calculated column or use an
equivalent row-level filter that compares actual delivery days with
`Estimated_Delivery_Days`. Ensure date columns are typed as Date.

## 6. KPI Narrative: Trends and Anomalies

The supplied dashboard screenshot shows Bengaluru selected in the City
slicer. Its displayed values therefore represent the Bengaluru-filtered
view, not the complete dataset.

In that view, Total Sales are ₹223.75K and Total Profit is ₹41.64K, with
a Profit Margin of 18.61%. The margin is below the illustrative 20%
target. Average Order Value is ₹18.65K and 12 delivered orders are
displayed.

The order-status visual shows 18 orders: 12 delivered (66.67%), 4
returned (22.22%) and 2 cancelled (11.11%). The return rate and
cancellation rate exceed their illustrative targets of 5%, making them
important areas for investigation.

Delivery performance is positive in the filtered view: On-Time Delivery
is 100% and Average Delivery Days are 4.25. The average discount is
11.94%, within the illustrative ceiling of 15%.

The dashboard's category chart shows Electronics leading sales in the
displayed view. The Top 10 Products chart ranks Laptop first. These
patterns can guide product and category reviews, but should be validated
against the unfiltered dataset before making broad business conclusions.

### Recommended Actions

-   Investigate return reasons, product quality and differences between
    product descriptions and customer expectations.
-   Review cancellation causes, including stock availability, payment
    failures and order confirmation.
-   Examine low-margin products, shipping costs and discount levels.
-   Maintain delivery performance and validate the metric using actual
    delivery records.
-   Clear all slicers before reporting overall business results; label
    filtered screenshots with the selected segment.

## 7. Conclusion

This framework combines leading and lagging indicators to give managers
a balanced view of business health. Leading indicators provide early
warnings, while lagging indicators measure realised outcomes. Monitoring
all ten KPIs together supports better decisions about sales growth,
profitability, order fulfilment, customer experience and delivery
operations.

**Tools:** Microsoft Power BI, DAX, Excel and CSV dataset.
