# Customer Churn Analysis Dashboard

## Project Overview

This project analyzes customer churn for a fictional telecom company. The goal is to identify churn patterns, high-risk customer segments, and potential revenue loss so the business can create better customer retention strategies.

The analysis was performed using MySQL for data preparation and analysis, and Power BI for dashboard visualization.

## Business Problem

Customer churn directly affects recurring revenue and long-term business growth. The company needs to understand which customer segments are more likely to churn, what factors contribute to churn, and which customers should be prioritized for retention campaigns.

## Objectives

- Calculate overall customer churn rate
- Identify churn patterns by contract type, tenure, payment method, and service usage
- Analyze estimated revenue loss from churned customers
- Identify high-risk customer segments
- Provide actionable business recommendations to reduce churn

## Tools Used

- MySQL
- Power BI
- CSV / Excel
- GitHub

## Dataset

The dataset used in this project is a synthetic customer churn dataset created for portfolio analysis. It contains customer demographic information, subscription details, service usage, billing information, and churn status.

Dataset summary:

- Total Customers: 1,000
- Churned Customers: 292
- Active Customers: 708
- Overall Churn Rate: 29.20%

## Project Structure

customer-churn-analysis/
- data/
  - raw_customer_churn.csv
  - cleaned_customer_churn.csv

- docs/
  - customer_churn_data_dictionary.md
  - sql_insights.md

- sql/
  - 01_create_database.sql
  - 02_create_table.sql
  - 03_check_raw_data.sql
  - 04_data_cleaning.sql
  - 05_export_cleaned_data.sql
  - 06_analysis_queries.sql

- dashboard/
  - customer_churn_dashboard.pbix
  - executive_overview.png
  - churn_drivers.png
  - customer_risk_segment.png

- README.md

## Dashboard Preview

### 1. Executive Overview

![Executive Overview](dashboard/executive_overview.png)

This page provides a high-level summary of customer churn, including total customers, churned customers, churn rate, estimated monthly revenue loss, churn by contract type, churn by tenure group, churn by monthly charge group, and churn distribution.

### 2. Churn Drivers

![Churn Drivers](dashboard/churn_drivers.png)

This page analyzes the main factors associated with churn, including payment method, internet service, tech support, online security, paperless billing, and senior citizen group.

### 3. Customer Risk Segment

![Customer Risk Segment](dashboard/customer_risk_segment.png)

This page identifies high-risk customer segments based on contract type, tenure group, payment method, internet service, monthly charge group, churn rate, and estimated revenue loss.

## SQL Workflow

The SQL process consists of the following steps:

1. Create the database
2. Create the raw customer churn table
3. Import the raw CSV dataset into MySQL
4. Check and validate imported data
5. Clean the data and create a cleaned table
6. Export the cleaned dataset
7. Run churn analysis queries

## Key Metrics

- Total Customers: 1,000
- Churned Customers: 292
- Active Customers: 708
- Churn Rate: 29.20%
- Estimated Monthly Revenue Loss: 23,291.03

## Key Insights

### 1. Overall Churn

The overall churn rate is 29.20%. This means that 292 out of 1,000 customers have churned.

### 2. Contract Type

Month-to-month customers have the highest churn rate at 42.05%. This indicates that customers with short-term contracts are more likely to leave compared to customers with one-year or two-year contracts.

### 3. Tenure Group

Customers with 0-12 months of tenure have the highest churn rate at 39.82%. This suggests that new customers are more vulnerable to churn during their early subscription period.

### 4. Payment Method

Customers using electronic check have the highest churn rate at 32.05%. This may indicate a potential issue with payment experience or customer profile associated with this payment method.

### 5. Internet Service

Fiber optic customers have the highest churn rate at 37.45%. This segment should be analyzed further to understand whether churn is related to pricing, service quality, or customer expectations.

### 6. Monthly Charge Group

Customers in the high monthly charge group have the highest churn rate at 35.97%. These customers also represent a significant portion of potential revenue loss.

### 7. High-Risk Segment

The highest-risk customer segment identified from the analysis is:

- Contract Type: Month-to-month
- Tenure Group: 0-12 Months
- Payment Method: Electronic check
- Internet Service: Fiber optic
- Monthly Charge Group: High
- Total Customers: 26
- Churned Customers: 23
- Churn Rate: 88.46%
- Estimated Monthly Revenue Loss: 2,059.79

This segment should be prioritized for retention campaigns.

## Business Recommendations

1. Create targeted retention campaigns for month-to-month customers.
2. Improve onboarding and customer engagement during the first 12 months.
3. Offer loyalty discounts or contract upgrade incentives to high-value customers.
4. Investigate customer experience issues among electronic check users.
5. Analyze fiber optic customer satisfaction to identify potential pricing or service quality issues.
6. Prioritize retention efforts for customers with high monthly charges because they contribute significantly to revenue loss.

## Files Included

### SQL Files

- 01_create_database.sql: Creates the customer churn database
- 02_create_table.sql: Creates the raw churn table
- 03_check_raw_data.sql: Checks imported raw data
- 04_data_cleaning.sql: Cleans the data and creates the cleaned table
- 05_export_cleaned_data.sql: Prepares cleaned data for export
- 06_analysis_queries.sql: Contains churn analysis queries

### Data Files

- raw_customer_churn.csv: Raw dataset
- cleaned_customer_churn.csv: Cleaned dataset used for Power BI

### Dashboard Files

- customer_churn_dashboard.pbix: Power BI dashboard file
- executive_overview.png: Dashboard page 1 screenshot
- churn_drivers.png: Dashboard page 2 screenshot
- customer_risk_segment.png: Dashboard page 3 screenshot

## Conclusion

This project shows how customer churn analysis can help a business understand customer behavior, identify churn drivers, estimate revenue loss, and prioritize high-risk customer segments for retention strategies.

The analysis found that churn is mainly concentrated among month-to-month customers, customers with low tenure, electronic check users, fiber optic users, and customers with high monthly charges.

## Author

Nadine Sayidina Phrastiwi