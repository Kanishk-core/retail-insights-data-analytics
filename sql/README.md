# SQL Analysis – Retail Insights

## Overview

This folder contains the SQL queries used to analyze customer shopping behavior and identify meaningful business insights from the retail dataset.

The analysis was performed using PostgreSQL on the `customer` table in the `retail_insights` database.

## SQL Files

| File | Queries | Description |
|---|---|---|
| `01_basic_analysis.sql` | Q1–Q3 | Purchase amount by gender, discount users with above-average purchases, and highest-rated products |
| `02_customer_behavior_analysis.sql` | Q4–Q7 | Shipping analysis, subscription behavior, discount rates, and customer segmentation |
| `03_advanced_analysis.sql` | Q8–Q10 | Product ranking by category, repeat buyers, and purchase amount by age group |

## Business Questions

1. What is the total recorded purchase amount for male and female customers?
2. Which customers used discounts but spent at least the average purchase amount?
3. Which five products have the highest average review ratings?
4. What is the average purchase amount by shipping type?
5. How does purchase behavior differ between subscribers and non-subscribers?
6. Which five products have the highest discount rates?
7. How many customers belong to New, Returning, and Loyal segments?
8. What are the top three most purchased products within each category?
9. How many repeat buyers are subscribers and non-subscribers?
10. What is the recorded purchase amount contribution by age group?

## Database Information

- **Database:** `retail_insights`
- **DBMS:** PostgreSQL
- **Table:** `customer`
- **Records:** 3,900
- **SQL Queries:** 10

## SQL Concepts Used

- SELECT, WHERE, and GROUP BY
- Aggregate functions: `SUM()`, `AVG()`, `COUNT()`
- ORDER BY and LIMIT
- CASE statements
- Subqueries
- Common Table Expressions (CTEs)
- Window functions: `ROW_NUMBER()`
- Type casting and `ROUND()`

## Analysis Assumptions and Limitations

- The dataset contains one recorded purchase per customer. Purchase amount totals represent the sum of recorded purchases in this dataset, not customers' lifetime spending or total business revenue.
- In Q7, customers with 1 previous purchase are classified as **New**, those with 2–10 as **Returning**, and all other values as **Loyal**, according to the SQL classification logic.
- In Q8, `ROW_NUMBER()` ranks products within each category based on purchase count. Products with tied counts may receive different rankings.
- In Q9, repeat buyers are defined as customers with more than 5 previous purchases.

## Note

The SQL queries are organized into basic, customer behavior, and advanced analysis to make the project easier to understand and maintain.