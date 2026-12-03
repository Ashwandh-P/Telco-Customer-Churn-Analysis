/*
Telco Customer Churn Analysis
02 - Churn analysis
*/

-- Overall churn rate
SELECT
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    ROUND(100.0 * COUNT(*) FILTER (WHERE churn = 'Yes') / NULLIF(COUNT(*), 0), 2) AS churn_rate
FROM telco_churn;

-- Churn by contract
SELECT
    contract,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    ROUND(100.0 * COUNT(*) FILTER (WHERE churn = 'Yes') / NULLIF(COUNT(*), 0), 2) AS churn_rate
FROM telco_churn
GROUP BY contract
ORDER BY churn_rate DESC;

-- Churn by internet service
SELECT
    internetservice,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    ROUND(100.0 * COUNT(*) FILTER (WHERE churn = 'Yes') / NULLIF(COUNT(*), 0), 2) AS churn_rate
FROM telco_churn
GROUP BY internetservice
ORDER BY churn_rate DESC;

-- Churn by payment method
SELECT
    paymentmethod,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    ROUND(100.0 * COUNT(*) FILTER (WHERE churn = 'Yes') / NULLIF(COUNT(*), 0), 2) AS churn_rate
FROM telco_churn
GROUP BY paymentmethod
ORDER BY churn_rate DESC;

-- Churn by tenure group
SELECT
    tenure_group,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    ROUND(100.0 * COUNT(*) FILTER (WHERE churn = 'Yes') / NULLIF(COUNT(*), 0), 2) AS churn_rate
FROM telco_churn
GROUP BY tenure_group
ORDER BY churn_rate DESC;

-- Churn by contract and payment method
SELECT
    contract, paymentmethod,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    ROUND(100.0 * COUNT(*) FILTER (WHERE churn = 'Yes') / NULLIF(COUNT(*), 0), 2) AS churn_rate
FROM telco_churn
GROUP BY contract, paymentmethod
ORDER BY churn_rate DESC;

-- Higher-risk contract/payment groups (at least 100 customers)
SELECT
    contract, paymentmethod,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    ROUND(100.0 * COUNT(*) FILTER (WHERE churn = 'Yes') / NULLIF(COUNT(*), 0), 2) AS churn_rate
FROM telco_churn
GROUP BY contract, paymentmethod
HAVING COUNT(*) >= 100
   AND 100.0 * COUNT(*) FILTER (WHERE churn = 'Yes') / NULLIF(COUNT(*), 0) > 26.53
ORDER BY churn_rate DESC;

-- Churn by contract and tenure group
SELECT
    contract, tenure_group,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    ROUND(100.0 * COUNT(*) FILTER (WHERE churn = 'Yes') / NULLIF(COUNT(*), 0), 2) AS churn_rate
FROM telco_churn
GROUP BY contract, tenure_group
ORDER BY churn_rate DESC;

-- Churn by monthly-charge group
-- Confirm the column is named m_chargegroup in your table.
SELECT
    m_chargegroup,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    ROUND(100.0 * COUNT(*) FILTER (WHERE churn = 'Yes') / NULLIF(COUNT(*), 0), 2) AS churn_rate,
    ROUND(AVG(monthlycharges), 2) AS avg_monthly_charge
FROM telco_churn
GROUP BY m_chargegroup
ORDER BY churn_rate DESC;
