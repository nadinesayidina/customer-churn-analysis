USE customer_churn_analysis;

-- 1. Overall churn rate
SELECT
    COUNT(*) AS total_customers,
    SUM(churn_flag) AS churned_customers,
    COUNT(*) - SUM(churn_flag) AS active_customers,
    ROUND(SUM(churn_flag) / COUNT(*) * 100, 2) AS churn_rate_percentage
FROM cleaned_customer_churn;

-- 2. Churn by contract type
SELECT
    contract,
    COUNT(*) AS total_customers,
    SUM(churn_flag) AS churned_customers,
    ROUND(SUM(churn_flag) / COUNT(*) * 100, 2) AS churn_rate_percentage
FROM cleaned_customer_churn
GROUP BY contract
ORDER BY churn_rate_percentage DESC;

-- 3. Churn by tenure group
SELECT
    tenure_group,
    COUNT(*) AS total_customers,
    SUM(churn_flag) AS churned_customers,
    ROUND(SUM(churn_flag) / COUNT(*) * 100, 2) AS churn_rate_percentage
FROM cleaned_customer_churn
GROUP BY tenure_group
ORDER BY churn_rate_percentage DESC;

-- 4. Churn by payment method
SELECT
    payment_method,
    COUNT(*) AS total_customers,
    SUM(churn_flag) AS churned_customers,
    ROUND(SUM(churn_flag) / COUNT(*) * 100, 2) AS churn_rate_percentage
FROM cleaned_customer_churn
GROUP BY payment_method
ORDER BY churn_rate_percentage DESC;

-- 5. Churn by internet service
SELECT
    internet_service,
    COUNT(*) AS total_customers,
    SUM(churn_flag) AS churned_customers,
    ROUND(SUM(churn_flag) / COUNT(*) * 100, 2) AS churn_rate_percentage
FROM cleaned_customer_churn
GROUP BY internet_service
ORDER BY churn_rate_percentage DESC;

-- 6. Churn by monthly charge group
SELECT
    monthly_charge_group,
    COUNT(*) AS total_customers,
    SUM(churn_flag) AS churned_customers,
    ROUND(SUM(churn_flag) / COUNT(*) * 100, 2) AS churn_rate_percentage
FROM cleaned_customer_churn
GROUP BY monthly_charge_group
ORDER BY churn_rate_percentage DESC;

-- 7. Estimated monthly revenue loss
SELECT
    ROUND(SUM(monthly_charges), 2) AS estimated_monthly_revenue_loss
FROM cleaned_customer_churn
WHERE churn = 'Yes';

-- 8. Revenue loss by contract
SELECT
    contract,
    COUNT(*) AS churned_customers,
    ROUND(SUM(monthly_charges), 2) AS estimated_monthly_revenue_loss
FROM cleaned_customer_churn
WHERE churn = 'Yes'
GROUP BY contract
ORDER BY estimated_monthly_revenue_loss DESC;

-- 9. Revenue loss by payment method
SELECT
    payment_method,
    COUNT(*) AS churned_customers,
    ROUND(SUM(monthly_charges), 2) AS estimated_monthly_revenue_loss
FROM cleaned_customer_churn
WHERE churn = 'Yes'
GROUP BY payment_method
ORDER BY estimated_monthly_revenue_loss DESC;

-- 10. High-risk customer segment
SELECT
    contract,
    tenure_group,
    payment_method,
    internet_service,
    monthly_charge_group,
    COUNT(*) AS total_customers,
    SUM(churn_flag) AS churned_customers,
    ROUND(SUM(churn_flag) / COUNT(*) * 100, 2) AS churn_rate_percentage,
    ROUND(SUM(CASE WHEN churn = 'Yes' THEN monthly_charges ELSE 0 END), 2) AS estimated_monthly_revenue_loss
FROM cleaned_customer_churn
GROUP BY
    contract,
    tenure_group,
    payment_method,
    internet_service,
    monthly_charge_group
HAVING total_customers >= 10
ORDER BY churn_rate_percentage DESC, estimated_monthly_revenue_loss DESC;