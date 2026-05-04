-- Customer Churn Analysis Queries

-- 1. Total number of customers
SELECT COUNT("Customer ID") AS Total_Customers 
FROM customers;

-- 2. Churn rate (%)
SELECT 
    ROUND(CAST(SUM("Churn Flag") AS DECIMAL) / COUNT(*) * 100, 2) AS Churn_Rate_Percentage
FROM customers;

-- 3. Average monthly charges for churned vs retained customers
SELECT 
    Churn, 
    ROUND(AVG("Monthly Charges"), 2) AS Avg_Monthly_Charges
FROM customers
GROUP BY Churn;

-- 4. Churn based on Contract Type
SELECT 
    "Contract Type", 
    COUNT(*) AS Total_Customers,
    SUM("Churn Flag") AS Churned_Customers,
    ROUND(CAST(SUM("Churn Flag") AS DECIMAL) / COUNT(*) * 100, 2) AS Churn_Rate
FROM customers
GROUP BY "Contract Type"
ORDER BY Churn_Rate DESC;

-- 5. Churn based on Tenure groups
SELECT 
    CASE 
        WHEN Tenure <= 12 THEN '0-1 Year'
        WHEN Tenure <= 24 THEN '1-2 Years'
        WHEN Tenure <= 48 THEN '2-4 Years'
        ELSE 'Over 4 Years'
    END AS Tenure_Group,
    COUNT(*) AS Total_Customers,
    SUM("Churn Flag") AS Churned_Customers,
    ROUND(CAST(SUM("Churn Flag") AS DECIMAL) / COUNT(*) * 100, 2) AS Churn_Rate
FROM customers
GROUP BY Tenure_Group
ORDER BY MIN(Tenure);

-- 6. Churn based on Payment Method
SELECT 
    "Payment Method", 
    COUNT(*) AS Total_Customers,
    SUM("Churn Flag") AS Churned_Customers,
    ROUND(CAST(SUM("Churn Flag") AS DECIMAL) / COUNT(*) * 100, 2) AS Churn_Rate
FROM customers
GROUP BY "Payment Method"
ORDER BY Churn_Rate DESC;

-- 7. Customers with highest churn probability (Simulation using Window Function)
-- Here we rank customers by their Monthly Charges and Support Tickets as indicators
SELECT 
    "Customer ID", 
    "Monthly Charges", 
    "Support Tickets Count",
    RANK() OVER (ORDER BY "Support Tickets Count" DESC, "Monthly Charges" DESC) AS Churn_Probability_Rank
FROM customers
WHERE Churn = 'No' -- Focus on existing customers at risk
LIMIT 10;

-- 8. Example of JOIN (Hypothetical: Joining with a Service table)
-- SELECT c."Customer ID", c.Churn, s."Internet Service Type"
-- FROM customers c
-- JOIN services s ON c."Customer ID" = s."Customer ID";
