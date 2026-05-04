# Power BI Dashboard Implementation Guide

Follow these steps to create the Customer Churn Dashboard using the `cleaned_customer_churn_data.xlsx` file.

## 1. Data Import
- Open Power BI Desktop.
- Click **Get Data** > **Excel workbook**.
- Select `cleaned_customer_churn_data.xlsx`.
- Select the **Cleaned Data** sheet and click **Load**.

## 2. KPI Cards
Create the following measures (New Measure):
- `Total Customers = COUNT('Cleaned Data'[Customer ID])`
- `Churn Rate = DIVIDE(SUM('Cleaned Data'[Churn Flag]), [Total Customers])`
- `Revenue Lost = SUMX(FILTER('Cleaned Data', 'Cleaned Data'[Churn] = "Yes"), 'Cleaned Data'[Monthly Charges])`

**Visuals:**
- Add three **Card** visuals and drag each measure onto them.

## 3. Visualizations

### Churn by Contract Type (Bar Chart)
- **Visual:** Clustered Column Chart.
- **Axis (X):** `Contract Type`.
- **Values (Y):** `Churn Rate` (or `Churn Flag` set to Average).
- **Format:** Set data labels to ON.

### Churn by Tenure (Histogram/Line)
- **Visual:** Area Chart or Line Chart.
- **Axis:** `Tenure`.
- **Values:** `Churn Rate`.
- **Insight:** Observe how churn decreases as tenure increases.

### Monthly Charges vs Churn (Scatter Plot)
- **Visual:** Scatter Chart.
- **X Axis:** `Monthly Charges`.
- **Y Axis:** `Total Charges`.
- **Legend:** `Churn`.
- **Insight:** See if higher monthly charges correlate with churn.

### Churn by Payment Method (Pie Chart)
- **Visual:** Pie Chart.
- **Legend:** `Payment Method`.
- **Values:** `Churn Flag` (Sum).

## 4. Filters (Slicers)
Add three **Slicer** visuals for:
- `Gender`
- `Contract Type`
- `Internet Service Type`

## 5. Design Tips
- Use a dark theme for a premium feel (**View** > **Themes** > **Solar** or **Innovate**).
- Add a Title: "Customer Churn Analysis Dashboard".
- Use consistent colors: Red for Churn "Yes", Blue/Green for Churn "No".
