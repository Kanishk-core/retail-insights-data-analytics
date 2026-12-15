
# Retail Insights — Data Preprocessing

## 1. Introduction

Data preprocessing is an important stage of the Retail Insights project. It prepares the customer shopping dataset for exploratory data analysis, SQL analysis, and Power BI dashboard development.

## 2. Original Dataset

- Dataset name: `customer_shopping_behavior.csv`
- Total records: 3,900
- Original columns: 18
- Data format: CSV

## 3. Data Inspection

The dataset was inspected to understand:
- Number of rows and columns.
- Column names and data types.
- Missing values.
- Duplicate records.
- Data consistency.

## 4. Missing Value Treatment

- The original dataset contained 37 missing values in the `review_rating` column.
- Missing ratings were imputed using the median review rating of the corresponding product category.
- Category-level median imputation was used to retain records while considering differences between product categories.

## 5. Duplicate Record Check

- Exact duplicate records were checked during preprocessing.
- No exact duplicate rows were reported in the project analysis.

## 6. Redundant Column Removal

- The `promo_code_used` column was removed.
- Its information overlapped with the `discount_applied` column.
- Removing the redundant column helped avoid unnecessary duplication of information.

## 7. Additional Feature Engineering

Two additional columns were created for analysis:

| Column | Purpose |
|---|---|
| `age_group` | Groups customers into age-based segments |
| `purchase_frequency_days` | Represents purchase frequency in a numerical day-based format |

## 8. Prepared Dataset

The prepared dataset contains:
- 3,900 customer records.
- 19 columns.
- Customer, product, purchase, demographic, and shopping preference information.

## 9. Result

The preprocessing stage produced a prepared dataset suitable for exploratory analysis, database import, SQL queries, and Power BI reporting.

## 10. Important Data Limitation

Each row represents a customer record rather than a complete transaction history. Therefore, the analysis describes the available customer records and should not be interpreted as a complete history of customer transactions.
