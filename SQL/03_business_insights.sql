/*
Telco Customer Churn Analysis
03 - Business insights and segment analysis

These queries describe associations in the dataset; they do not prove causation.
*/

-- Focus segment: month-to-month, 0-1 Year tenure, electronic check
SELECT
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    ROUND(100.0 * COUNT(*) FILTER (WHERE churn = 'Yes') / NULLIF(COUNT(*), 0), 2) AS churn_rate,
    ROUND(AVG(monthlycharges), 2) AS avg_monthly_charge,
    ROUND(AVG(totalcharges_clean), 2) AS avg_total_charges
FROM telco_churn
WHERE contract = 'Month-to-month'
  AND tenure_group = '0-1 Year'
  AND paymentmethod = 'Electronic check';

-- Focus segment: churn rate and customer counts
SELECT
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    ROUND(100.0 * COUNT(*) FILTER (WHERE churn = 'Yes') / NULLIF(COUNT(*), 0), 2) AS churn_rate
FROM telco_churn
WHERE contract = 'Month-to-month'
  AND tenure_group = '0-1 Year'
  AND paymentmethod = 'Electronic check';

-- Compare contract, tenure and payment-method combinations
-- Only groups with at least 100 customers
SELECT
    contract, tenure_group, paymentmethod,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    ROUND(100.0 * COUNT(*) FILTER (WHERE churn = 'Yes') / NULLIF(COUNT(*), 0), 2) AS churn_rate
FROM telco_churn
GROUP BY contract, tenure_group, paymentmethod
HAVING COUNT(*) >= 100
ORDER BY churn_rate DESC;
