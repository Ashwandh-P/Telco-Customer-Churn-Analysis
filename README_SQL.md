# Telco Customer Churn Analysis — SQL

Three SQL scripts recovered and organised from the query history supplied for this project.

- `01_data_exploration.sql`: database checks, row counts, missing values, duplicate checks, and TotalCharges cleaning.
- `02_churn_analysis.sql`: overall churn and comparisons by contract, internet service, payment method, tenure, and monthly-charge group.
- `03_business_insights.sql`: focused segment analysis and multi-dimensional comparisons.

## Before running
- Connect to the `postgres` database and confirm `public.telco_churn` exists.
- The `ALTER TABLE ... ADD COLUMN totalcharges_clean` statement is a one-time operation. Skip it if the column already exists.
- Confirm the monthly-charge grouping column is named `m_chargegroup`.
- Do not upload database passwords or credential-bearing connection strings to GitHub.

## Cleaning note
The recovered SQL converts blank `TotalCharges` values to zero and sets remaining NULL cleaned values to zero for tenure-zero customers. Document and justify this treatment in the project report.
