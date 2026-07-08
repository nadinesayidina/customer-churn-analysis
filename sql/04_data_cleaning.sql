USE customer_churn_analysis;

DROP TABLE IF EXISTS cleaned_customer_churn;

CREATE TABLE cleaned_customer_churn AS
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

    CASE
        WHEN total_charges IS NULL THEN 0
        WHEN TRIM(total_charges) = '' THEN 0
        ELSE CAST(total_charges AS DECIMAL(10,2))
    END AS total_charges,

    churn,

    CASE
        WHEN churn = 'Yes' THEN 1
        ELSE 0
    END AS churn_flag,

    CASE
        WHEN tenure <= 12 THEN '0-12 Months'
        WHEN tenure <= 24 THEN '13-24 Months'
        WHEN tenure <= 48 THEN '25-48 Months'
        ELSE '49+ Months'
    END AS tenure_group,

    CASE
        WHEN monthly_charges < 35 THEN 'Low'
        WHEN monthly_charges < 70 THEN 'Medium'
        ELSE 'High'
    END AS monthly_charge_group,

    CASE
        WHEN senior_citizen = 1 THEN 'Senior Citizen'
        ELSE 'Non-Senior Citizen'
    END AS senior_citizen_group
FROM telco_customer_churn;