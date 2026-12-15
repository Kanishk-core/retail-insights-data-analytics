# Retail Insights — Customer Shopping Behaviour Analysis

An end-to-end Data Analytics project exploring customer shopping behaviour, purchasing patterns, product performance and retail business insights using Python, Pandas, PostgreSQL, SQL and Microsoft Power BI.

**Author:** Kanishk Jaiswal  
**Project Type:** Data Analytics | BCA Minor Project

---

## Project Overview

Retail businesses generate large amounts of customer and shopping data. Analysing this information helps businesses understand purchasing behaviour, identify product trends and make better decisions.

Retail Insights focuses on analysing a dataset of 3,900 customer records to explore customer demographics, product categories, purchase amounts, discounts, ratings, subscriptions, shipping preferences and repeat-purchase segments.

The project follows an end-to-end data analytics workflow, transforming raw customer data into meaningful business insights through data preparation, exploratory analysis, SQL queries and interactive visualization.

## Project Objectives

- Inspect and understand the retail customer dataset.
- Clean and preprocess data using Python and Pandas.
- Perform Exploratory Data Analysis (EDA).
- Identify customer, product and purchasing patterns.
- Answer ten business-oriented questions using PostgreSQL and SQL.
- Develop an interactive Power BI dashboard.
- Present findings and evidence-based business recommendations.

## Technology Stack

| Technology | Purpose |
|---|---|
| Microsoft Excel | Initial data inspection and validation |
| Python | Data processing and analysis |
| Pandas | Data cleaning and manipulation |
| Matplotlib | Exploratory data visualizations |
| PostgreSQL | Relational database storage |
| SQL | Business-oriented data analysis |
| Microsoft Power BI | Interactive dashboard and reporting |

## Dataset Overview

The supplied dataset contains:

| Dataset Property | Value |
|---|---:|
| Customer records | 3,900 |
| Original columns | 18 |
| Distinct product items | 25 |
| Product categories | 4 |
| Customer locations | 50 |
| Missing review ratings | 37 |
| Exact duplicate rows | 0 |
| Purchase amount range | USD 20–100 |
| Mean purchase amount | USD 59.76 |

The dataset includes customer demographics, product information, purchase amounts, review ratings, discounts, subscriptions, shipping preferences, payment methods and purchase-frequency labels.

**Important:** Each row represents a customer's latest purchase in this sample, not a complete order-by-order transaction history. Therefore, recorded purchase-amount sums should not be interpreted as lifetime revenue or total historical sales.

## Project Workflow

### 1. Data Inspection

- Inspected the dataset structure and columns.
- Reviewed data types and data quality.
- Identified missing values and redundant fields.

### 2. Data Cleaning and Preprocessing — Python & Pandas

- Standardized column names using snake_case.
- Handled 37 missing review ratings using category-level median imputation.
- Removed `promo_code_used` because it duplicated `discount_applied` in the supplied dataset.
- Created `age_group` for demographic analysis.
- Created `purchase_frequency_days` for numerical frequency analysis.

The prepared analysis dataset contains 19 columns.

### 3. Exploratory Data Analysis — Pandas & Matplotlib

Created six exploratory visualizations:

1. Customer age distribution.
2. Customer records by gender.
3. Purchase amount distribution.
4. Average purchase amount by category.
5. Review rating distribution.
6. Customer records by purchase-frequency label.

### 4. SQL Business Analysis — PostgreSQL

Loaded the prepared dataset into the `retail_insights` database, in the `public.customer` table.

Implemented ten business-oriented SQL questions:

| No. | Business Question |
|---:|---|
| 1 | Recorded purchase amount by gender |
| 2 | Discount users spending at or above the overall average |
| 3 | Top five products by average review rating |
| 4 | Average purchase amount by shipping type |
| 5 | Subscription status comparison |
| 6 | Top five products by discount rate |
| 7 | Customer segmentation into New, Returning and Loyal |
| 8 | Top products within each category |
| 9 | Repeat buyers by subscription status |
| 10 | Recorded purchase amount by age group |

SQL concepts used include:

- GROUP BY and aggregate functions
- WHERE and HAVING
- Subqueries
- CASE expressions
- Common Table Expressions (CTEs)
- ROW_NUMBER()
- PARTITION BY
- ORDER BY and LIMIT

### 5. Interactive Power BI Dashboard

Connected Microsoft Power BI to PostgreSQL and developed a single-page interactive dashboard.

Dashboard components:

- Three KPI cards: customer count, average purchase amount and average review rating.
- Subscription-status donut chart.
- Recorded purchase amount and customer-record comparisons by category.
- Recorded purchase amount and customer-record comparisons by age group.
- Four slicer groups: subscription, gender, category and shipping type.

## Key Findings

Some important observations from the analysis:

- The dataset contains 2,652 male and 1,248 female customer records.
- Clothing is the largest product category, with 1,737 records.
- Mean recorded purchase amount is USD 59.76.
- Mean available raw review rating is 3.75 out of 5.
- There are 2,847 non-subscribers and 1,053 subscribers.
- Average recorded purchase amount is USD 59.87 for non-subscribers and USD 59.49 for subscribers.
- The Express shipping group has an average recorded purchase amount of USD 60.48, compared with USD 58.46 for Standard shipping.

These findings describe patterns in the supplied sample. They do not establish causation or prove individual customer spending behaviour over time.

## Business Recommendations

Based on the analysis:

1. **Subscription Engagement:** Test clearer subscription benefits and measure conversion.
2. **Customer Loyalty:** Use customer segments as a starting point for targeted engagement.
3. **Discount Management:** Evaluate discounts alongside product margins and profitability.
4. **Product Merchandising:** Consider product ratings and category activity when planning placement.
5. **Shipping Experience:** Compare delivery time, shipping cost and customer satisfaction.
6. **Targeted Marketing:** Test demographic-based campaigns through controlled experiments.

## Project Limitations

- The dataset is a customer-level snapshot rather than a complete transaction history.
- Purchase-amount sums are not lifetime revenue.
- 37 missing ratings were imputed using category-level medians.
- The dataset may not represent all retail businesses or time periods.
- Descriptive analysis does not establish causation or predict future behaviour.
- Product cost and profit information is not available.

## Future Scope

- Integrate transaction-level data over time.
- Include product cost and profit information.
- Automate data refresh and reporting.
- Explore predictive analytics and machine learning.
- Develop richer dashboard drill-through and customer segmentation.

## Dataset Attribution and Project Reference

The original customer shopping behavior dataset was obtained from the public GitHub repository by **Amlan Mohanty**.

- **Original Repository:** [Customer Trends Data Analysis — Amlan Mohanty](https://github.com/amlanmohanty1/customer-trends-data-analysis-SQL-Python-PowerBI)
- **Dataset:** `customer_shopping_behavior.csv`
- **Original License:** MIT, as stated in the source repository.

The original project and its associated learning tutorial served as a reference during the development of this project.

The data preparation, analytical workflow, SQL analysis, documentation and Power BI implementation presented in this repository reflect my own project work. The original dataset creator is credited for the supplied dataset and source material.

## Author

**Kanishk Jaiswal**

Bachelor of Computer Applications (BCA) — Computer Science  
Microtek College of Management and Technology  
Mahatma Gandhi Kashi Vidyapith, Varanasi

- GitHub: [Kanishk-core](https://github.com/Kanishk-core)
- LinkedIn: [Kanishk Jaiswal](https://www.linkedin.com/in/kanishk-jaiswal-5k/)

---

*This project demonstrates a practical end-to-end data analytics workflow, from raw customer data preparation to SQL-based business analysis and interactive Power BI reporting.*
