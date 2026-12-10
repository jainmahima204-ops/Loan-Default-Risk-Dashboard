# Loan Default Risk Analysis

## Project Overview

This project focuses on analyzing loan default risk using SQL and Microsoft Power BI. The objective is to identify patterns in borrower characteristics, loan purposes, credit scores, debt-to-income (DTI) ratios, and employment status that may influence loan defaults.

The project combines SQL-based data analysis with an interactive Power BI dashboard to generate meaningful business insights and support data-driven lending decisions.

## Tools & Technologies

- Microsoft Excel – Data Sources
- MySQL – Data Querying and Analysis
- Power BI – Data Visualization and Dashboard Development
- DAX – KPI Calculations
- Power Query – Data Transformation
- GitHub – Project Documentation and Version Control

## Dataset Information

The project uses three Excel data sources:

1. loan_applications.xlsx
2. borrower_profiles.xlsx
3. financial_loan.xlsx

These datasets contain information related to loan applications, borrower profiles, and financial loan details.

## SQL Analysis

SQL was used to perform exploratory data analysis and investigate key factors associated with loan defaults.

Key SQL operations include:

- SELECT statements
- Aggregate Functions (SUM, COUNT, AVG, MIN, MAX)
- JOIN operations
- CASE statements
- GROUP BY and ORDER BY
- Data categorization and default rate calculations

### Business Questions Explored Using SQL

1. What is the overall loan default rate?
2. How does the default rate vary across credit score ranges?
3. Is there a relationship between DTI ratio and loan default risk?
4. Which loan purposes have the highest default rates?
5. Does the average loan amount differ between defaulted and non-defaulted loans?
6. How does employment status affect loan default risk?
7. How do years of employment affect default risk?

## Power BI Dashboard KPIs

- Total Loans: 601
- Total Defaults: 146
- Default Percentage: 24%
- Average CIBIL Score: 705
- Average Income: 64.47K
- Average Loan Amount: 22.15K

## Key Business Insights

1. Wedding loans have the highest default rate at 32%.
2. Borrowers with a DTI ratio of 80–100 show the highest default rate at 36%.
3. Part-time employees have the highest default rate at 28%.
4. The 520–599 credit score bucket has the highest default rate.
5. Higher DTI ratios are associated with increased loan default risk.
6. The dashboard compares average loan amounts between defaulted and non-defaulted customers.

## Dashboard Features

- Loan Default KPIs
- Default Rate by Loan Purpose
- Default Rate by DTI Ratio
- Default Rate by Employment Status
- Default Rate by Credit Score
- Default Rate by Employment Year
- Default Rate by Average Loan Amount

## Project Folder Structure

- Data/ – Excel source files
- SQL/ – SQL queries used for analysis
- Dashboard/ – Power BI dashboard file
- Screenshots/ – Dashboard screenshots
- README.md – Project documentation

## Conclusion

This project demonstrates the use of SQL and Power BI to analyze loan default patterns, identify borrower risk factors, and transform raw data into meaningful business insights.

It showcases practical skills in data querying, data analysis, data transformation, KPI development, and business intelligence reporting.

## Author

Mahima
