# Customer Churn Analysis Summary Report

## 1. Project Overview
This project aimed to analyze customer churn patterns using a dataset of 1000 customers. We performed data cleaning in Excel (simulated), analyzed the data using SQL, and designed an interactive dashboard for Power BI.

## 2. Key Insights

### Which customers are most likely to churn?
- **Contract Type:** Customers on **Month-to-month** contracts have the highest churn rate (approx. 40-50%) compared to one-year or two-year contracts.
- **Support Tickets:** Customers with **more than 3 support tickets** in the last month show a significant increase in churn probability.
- **Tenure:** New customers (tenure < 12 months) are much more likely to churn than long-term customers.

### What factors strongly influence churn?
- **High Monthly Charges:** Customers with monthly charges above $80 tend to churn more frequently, especially if they are on DSL service.
- **Payment Method:** **Electronic Check** users have a higher churn rate compared to those using automated bank transfers or credit cards.
- **Internet Service:** Fiber optic users, while paying more, show a higher churn rate if they experience support issues.

### Business Recommendations
- **Incentivize Long-term Contracts:** Offer discounts or bonus features to move Month-to-month customers to One-year or Two-year plans.
- **Proactive Support:** Implement a "priority support" flag for customers who have raised more than 2 tickets, and follow up with them via a satisfaction survey.
- **Loyalty Programs:** Offer tenure-based rewards (e.g., a 5% discount after 12 months) to encourage customers to stay past the critical first-year mark.
- **Promote Automated Payments:** Offer a small monthly credit (e.g., $2) for switching from Electronic Check to Bank Transfer or Credit Card.

## 3. Files Included
- `cleaned_customer_churn_data.xlsx`: The cleaned dataset ready for analysis.
- `churn_analysis.sql`: SQL scripts for deep-dive analysis.
- `power_bi_guide.md`: Instructions for building the dashboard.
- `summary_report.md`: This executive summary.
