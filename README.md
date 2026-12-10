
# Loan Default Risk Analysis | SQL, Power BI, DAX

## Project Overview

This project analyzes loan default risk using MySQL and Microsoft Power BI. It finds which borrower and loan details (credit score, debt-to-income ratio, loan purpose, employment status and years of employment) are linked to loan defaults. The results are shown in an interactive dashboard with recommendations for safer lending.

## Dashboard Preview

![Loan Default Risk Dashboard](Dashboard_Overview.png)

## Quick Facts

- Total loan applications analyzed: 601
- Total defaults: 146
- Overall default rate: 24%
- Average CIBIL score: 705
- Average income: 64.47K
- Average loan amount: 22.15K

## Objective

To find the main factors behind loan defaults and suggest simple approval rules that reduce lending risk.

## Tools and Technologies

- MySQL: data querying and analysis
- Power BI: dashboard and data visualization
- DAX: KPI and measure calculations
- Power Query: data cleaning and transformation
- Microsoft Excel: source data preparation
- GitHub: project documentation

## Skills Demonstrated

- SQL: JOIN, CASE WHEN, GROUP BY, ORDER BY, SUM, COUNT, AVG, MIN, MAX
- Data cleaning and transformation
- Data modeling with three related tables
- DAX measures and KPI development
- Dashboard design and data visualization
- Exploratory data analysis and business insights

## Dataset

The source data was prepared in Excel. CSV copies are included in this repository. The tables are connected using the borrower_id column.

- loan_applications.csv: loan amount, loan purpose, DTI ratio and default status
- borrower_profiles.csv: credit score, employment status and years employed
- financial_loan.csv: additional loan information

## Files in This Repository

- README.md: project documentation
- loan_default_risk_analysis.sql: all SQL queries
- LOAN DEFAULT RISK ANALYSIS SQL PART.docx: SQL queries with results
- Loan_Default_Risk_Dashboard.pbix: Power BI dashboard file
- Loan_Default_Dashboard.png: dashboard screenshot
- loan_applications.csv, borrower_profiles.csv, financial_loan.csv: datasets

## Questions Answered Using SQL

1. What is the overall loan default rate?
2. How does the default rate change across credit score ranges?
3. Is there a relationship between DTI ratio and default risk?
4. Which loan purposes have the highest default rates?
5. Does the average loan amount differ between defaulted and non-defaulted loans?
6. How does employment status affect default risk?
7. How do years of employment affect default risk?

## Power BI Dashboard

DAX measures created: Total Loan, Total Default, Default Percentage, Average Income, Average Loan Amount.

The dashboard includes:

- KPI cards for loans, defaults, default percent, CIBIL score, income and loan amount
- Default rate by loan purpose
- Default rate by DTI ratio
- Default rate by employment status
- Default rate by credit score range
- Default rate by years of employment
- Default rate by average loan amount

## Key Insights

- Wedding loans have the highest default rate at 32%.
- Default rate jumps from 25% (DTI 40-59) to 36% (DTI 60 and above).
- The 520-599 credit score band has the highest default rate.
- Part-time employees have the highest default rate among employment types at 28%.
- Borrowers with less than 2 years of employment default more often.
- Average loan amount is similar for defaulted and non-defaulted loans, so it is a weak predictor on its own.

## Business Recommendations

1. Set a maximum DTI cutoff of 50% for loan approval.
2. Apply stricter checks to borrowers with a credit score of 520-599.
3. Review wedding loans more closely because of their high default rate.
4. Set a minimum employment tenure for approval.
5. Do not judge risk by loan amount alone. Combine it with DTI, credit score and employment details.

## Data Dictionary

- borrower_id: unique borrower ID used to join tables
- loan_id: unique loan ID
- loan_amount: amount of the loan
- loan_purpose: reason for the loan
- dti_ratio: debt-to-income ratio
- interest_rate: interest rate of the loan
- defaulted: 1 means defaulted, 0 means not defaulted
- credit_score: borrower CIBIL score
- employment_status: full-time, part-time, self-employed, contract or retired
- years_employed: years the borrower has been employed

## How to Use This Project

1. Download or clone this repository.
2. Open Loan_Default_Risk_Dashboard.pbix in Power BI Desktop to explore the dashboard.
3. To rerun the analysis, import the three CSV files into MySQL and run loan_default_risk_analysis.sql.

## Limitations and Next Steps

- The dataset has only 601 records, so results may not apply to larger portfolios.
- The findings show patterns, not proof of cause.
- Next step: build a default prediction model in Python.
- Next step: add filters (slicers) and a risk score to the dashboard.

## Author

Mahima
Aspiring Data Analyst | SQL, Power BI, DAX, Excel
LinkedIn: https://www.linkedin.com/in/mahima-jain-29a35a2b1/

