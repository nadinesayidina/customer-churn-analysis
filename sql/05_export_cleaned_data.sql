USE customer_churn_analysis;

-- Check cleaned table exists
SHOW TABLES;

-- Check cleaned data total rows
SELECT COUNT(*) AS total_rows
FROM cleaned_customer_churn;

-- Preview cleaned data
SELECT *
FROM cleaned_customer_churn
LIMIT 10;

-- Export-ready cleaned data query
SELECT
    customer_id,
    gender,
    senior_citizen,
    senior_citizen_group,
    partner,
    dependents,
    tenure,
    tenure_group,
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
    monthly_charge_group,
    total_charges,
    churn,
    churn_flag
FROM cleaned_customer_churn;