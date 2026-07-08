USE customer_churn_analysis;

-- Check total imported rows
SELECT COUNT(*) AS total_rows
FROM telco_customer_churn;

-- Preview raw imported data
SELECT *
FROM telco_customer_churn
LIMIT 10;

-- Check churn distribution
SELECT
    churn,
    COUNT(*) AS total_customers
FROM telco_customer_churn
GROUP BY churn;

-- Check blank total_charges values
SELECT COUNT(*) AS blank_total_charges
FROM telco_customer_churn
WHERE TRIM(total_charges) = '';

-- Export-ready raw data query
SELECT
    customer_id,
    gender,
    senior_citizen,
    partner,
    dependents,
    tenure,
    phone_service,
    multiple_lines,
    internet_service,
    online_security,
    online_backup,
    device_protection,
    tech_support,
    streaming_tv,
    streaming_movies,
    contract,
    paperless_billing,
    payment_method,
    monthly_charges,
    total_charges,
    churn
FROM telco_customer_churn;