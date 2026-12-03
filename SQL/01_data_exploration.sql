
-- Confirm database and schema
SELECT current_database(), current_schema();

-- Confirm table exists
SELECT table_catalog, table_schema, table_name
FROM information_schema.tables
WHERE table_name = 'telco_churn';

-- Total and unique customers
SELECT COUNT(*) AS total_customers,
       COUNT(DISTINCT customerid) AS unique_customers
FROM telco_churn;

SELECT COUNT(*) FROM telco_churn;

-- Churn distribution
SELECT churn, COUNT(*) AS customer_count
FROM telco_churn
GROUP BY churn;

-- Missing or blank values
SELECT
    COUNT(*) FILTER (WHERE customerid IS NULL OR TRIM(customerid) = '') AS customerid_missing,
    COUNT(*) FILTER (WHERE gender IS NULL OR TRIM(gender) = '') AS gender_missing,
    COUNT(*) FILTER (WHERE tenure IS NULL) AS tenure_missing,
    COUNT(*) FILTER (WHERE monthlycharges IS NULL) AS monthlycharges_missing,
    COUNT(*) FILTER (WHERE totalcharges IS NULL OR TRIM(totalcharges) = '') AS totalcharges_missing,
    COUNT(*) FILTER (WHERE churn IS NULL OR TRIM(churn) = '') AS churn_missing
FROM telco_churn;

-- Inspect missing TotalCharges rows
SELECT customerid, tenure, monthlycharges, totalcharges, churn
FROM telco_churn
WHERE totalcharges IS NULL OR TRIM(totalcharges) = '';

-- One-time schema change: skip if column already exists
ALTER TABLE telco_churn
ADD COLUMN totalcharges_clean NUMERIC(10,2);

-- Populate cleaned TotalCharges; blank values are converted to zero
UPDATE telco_churn
SET totalcharges_clean =
    CASE
        WHEN TRIM(totalcharges) = '' THEN 0
        ELSE TRIM(totalcharges)::NUMERIC
    END;

-- Validate cleaned column
SELECT
    COUNT(*) AS total_customers,
    COUNT(totalcharges_clean) AS cleaned_totalcharges,
    COUNT(*) FILTER (WHERE totalcharges_clean = 0) AS zero_totalcharges
FROM telco_churn;

-- Check remaining NULLs
SELECT customerid, tenure, monthlycharges, totalcharges, totalcharges_clean
FROM telco_churn
WHERE totalcharges_clean IS NULL;

-- Set remaining NULL cleaned charges to zero for tenure-zero customers
UPDATE telco_churn
SET totalcharges_clean = 0
WHERE totalcharges_clean IS NULL AND tenure = 0;

-- Check duplicate customer IDs
SELECT customerid, COUNT(*) AS record_count
FROM telco_churn
GROUP BY customerid
HAVING COUNT(*) > 1;
