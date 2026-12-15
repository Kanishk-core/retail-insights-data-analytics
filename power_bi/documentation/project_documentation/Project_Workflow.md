
# Retail Insights — Project Workflow

## 1. Project Overview

Retail Insights is a customer shopping behavior analytics project. It uses data analysis and visualization techniques to explore customer records, purchasing patterns, product categories, and customer preferences.

## 2. Project Workflow

The project follows these major stages:

### Stage 1: Dataset Collection
- Obtained the customer shopping behavior dataset in CSV format.
- Loaded the dataset for analysis.
- Examined its rows, columns, and data types.

### Stage 2: Data Cleaning and Preprocessing
- Inspected missing values.
- Checked for duplicate records.
- Handled missing review ratings using category-level median values.
- Removed the redundant `promo_code_used` column because its information overlapped with `discount_applied`.
- Prepared the dataset for further analysis.

### Stage 3: Exploratory Data Analysis (EDA)
- Used Python and Pandas to explore the dataset.
- Applied Matplotlib to create visualizations.
- Examined customer age, gender, purchase amounts, product categories, review ratings, and purchase frequency.

### Stage 4: Database Management
- Set up PostgreSQL.
- Created the `retail_insights` database.
- Imported the prepared customer data into the `customer` table.

### Stage 5: SQL Analysis
- Wrote SQL queries to analyze customer shopping behavior.
- Examined purchase amounts, product ratings, discounts, subscriptions, shipping preferences, and customer segments.
- Used aggregation, filtering, grouping, CASE expressions, and window functions.

### Stage 6: Power BI Dashboard
- Connected Power BI to the PostgreSQL database.
- Developed KPI cards and charts.
- Added interactive slicers to explore customer data.
- Created a dashboard for presenting analytical findings.

### Stage 7: Documentation and Reporting
- Prepared project analysis documentation.
- Created a project presentation.
- Organized project files and code in GitHub.

## 3. Tools and Technologies

| Tool | Purpose |
|---|---|
| Python | Data analysis |
| Pandas | Data manipulation and preprocessing |
| Matplotlib | Data visualization |
| PostgreSQL | Database management |
| SQL | Data querying and analysis |
| Power BI | Interactive dashboard development |
| Jupyter Notebook | Exploratory analysis |
| VS Code | Development environment |
| Git and GitHub | Version control and project hosting |

## 4. Project Output

The project produces:
- A cleaned customer shopping dataset.
- Exploratory data analysis and visualizations.
- SQL analysis results.
- An interactive Power BI dashboard.
- Project documentation and presentation.

## 5. Dataset Scope and Limitations

- The dataset contains 3,900 customer records.
- Each row represents a customer record, not a complete transaction history.
- Analysis reflects the information available in the supplied dataset.
- Purchase amount totals should not be interpreted as lifetime customer revenue.
