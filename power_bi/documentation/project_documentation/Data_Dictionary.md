
# Retail Insights — Data Dictionary

## 1. Introduction

This document describes the columns available in the prepared customer shopping behavior dataset. It explains the purpose of each field and its role in the Retail Insights project.

## 2. Dataset Information

| Attribute | Details |
|---|---|
| Dataset name | customer_shopping_behavior.csv |
| Total records | 3,900 |
| Total columns | 19 |
| File format | CSV |
| Main database table | customer |

## 3. Column Descriptions

| Column Name | Description |
|---|---|
| `customer_id` | Identifier associated with a customer record |
| `age` | Age of the customer |
| `gender` | Gender recorded for the customer |
| `item_purchased` | Product purchased by the customer |
| `category` | Category to which the purchased product belongs |
| `purchase_amount` | Recorded purchase amount |
| `location` | Customer location |
| `size` | Size of the purchased product |
| `color` | Color of the purchased product |
| `season` | Season associated with the purchase record |
| `review_rating` | Customer rating associated with the product |
| `subscription_status` | Indicates whether the customer has a subscription |
| `shipping_type` | Shipping method selected by the customer |
| `discount_applied` | Indicates whether a discount was applied |
| `previous_purchases` | Number of previous purchases recorded |
| `payment_method` | Payment method used |
| `frequency_of_purchases` | Recorded purchase frequency category |
| `age_group` | Derived age-based customer segment |
| `purchase_frequency_days` | Numerical day-based representation of purchase frequency |

## 4. Data Preparation Notes

- The original dataset contained 18 columns.
- The `promo_code_used` column was removed because its information overlapped with `discount_applied`.
- The original dataset contained 37 missing values in `review_rating`.
- Missing review ratings were handled using category-level median imputation.
- Two additional analytical columns, `age_group` and `purchase_frequency_days`, were created.
- The prepared dataset contains 19 columns and 3,900 records.

## 5. Usage in the Project

The dataset columns support several analytical activities:

- Customer demographic analysis using age, gender, and location.
- Product and category analysis using item and category fields.
- Purchase analysis using purchase amount and previous purchases.
- Customer preference analysis using size, color, season, and payment method.
- Subscription and discount analysis.
- Review rating and purchase frequency analysis.

## 6. Data Scope and Limitations

Each row represents a customer record in the supplied dataset, not a complete transaction history. Therefore, the dataset should not be interpreted as a full record of every transaction made by each customer.
