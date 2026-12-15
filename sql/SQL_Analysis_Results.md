# SQL Analysis Results – Retail Insights

## Overview

This document presents the results obtained by executing the 10 SQL business analysis queries using PostgreSQL.

**Database:** `retail_insights`  
**Table:** `customer`  
**Total Records:** 3,900  
**DBMS:** PostgreSQL

---

## Q1. Total Purchase Amount by Gender

**Objective:** Calculate the total recorded purchase amount for male and female customers.

| Gender | Total Purchase Amount |
|---|---:|
| Female | 75,191 |
| Male | 157,890 |

**Insight:** Male customers account for a higher sum of recorded purchase amounts than female customers in this dataset.

---

## Q2. Discount Users with Above-Average Purchases

**Objective:** Identify customers who used discounts and made purchases equal to or greater than the overall average purchase amount.

**Result:** The query successfully returned customer IDs and their recorded purchase amounts for all customers who satisfied both conditions:

- Applied a discount (`discount_applied = 'Yes'`).
- Made a purchase equal to or greater than the overall average purchase amount.

**Insight:** The results identify customers who made relatively high-value recorded purchases while using discounts.

---

## Q3. Top 5 Products by Average Review Rating

**Objective:** Identify the five products with the highest average review ratings.

| Product | Average Rating |
|---|---:|
| Gloves | 3.86 |
| Sandals | 3.84 |
| Boots | 3.82 |
| Hat | 3.80 |
| Skirt | 3.78 |

**Insight:** Gloves achieved the highest average review rating among the five products returned.

---

## Q4. Average Purchase Amount by Shipping Type

**Objective:** Compare average purchase amounts for Standard and Express shipping.

| Shipping Type | Average Purchase Amount |
|---|---:|
| Standard | 58.46 |
| Express | 60.48 |

**Insight:** Express shipping records show an average purchase amount 2.02 higher than Standard shipping records.

---

## Q5. Purchase Behaviour of Subscribers vs Non-Subscribers

**Objective:** Compare customer count, average purchase amount, and total recorded purchase amount by subscription status.

| Subscription Status | Total Customers | Average Purchase Amount | Total Purchase Amount |
|---|---:|---:|---:|
| No | 2,847 | 59.87 | 170,436 |
| Yes | 1,053 | 59.49 | 62,645 |

**Insight:** Non-subscribers have a slightly higher average purchase amount. Their total purchase amount is also higher, alongside their larger customer count.

---

## Q6. Top 5 Products by Discount Rate

**Objective:** Identify the five products with the highest percentage of discounted records.

| Product | Discount Rate (%) |
|---|---:|
| Hat | 50.00 |
| Sneakers | 49.66 |
| Coat | 49.07 |
| Sweater | 48.17 |
| Pants | 47.37 |

**Insight:** Hat has the highest discount rate among the five products returned.

---

## Q7. Customer Segmentation

**Objective:** Divide customers into New, Returning, and Loyal segments based on previous purchases.

| Customer Segment | Number of Customers |
|---|---:|
| Loyal | 3,116 |
| Returning | 701 |
| New | 83 |
| **Total** | **3,900** |

**Segmentation Rules:**

- **New:** Exactly 1 previous purchase.
- **Returning:** Between 2 and 10 previous purchases.
- **Loyal:** All other values, including 0, according to the SQL classification logic.

**Insight:** The Loyal segment contains the largest number of customer records.

---

## Q8. Top 3 Most Purchased Products Within Each Category

**Objective:** Identify the three highest-ranked products in each category based on the number of customer records.

| Rank | Category | Product | Total Records |
|---:|---|---|---:|
| 1 | Accessories | Jewelry | 171 |
| 2 | Accessories | Sunglasses | 161 |
| 3 | Accessories | Belt | 161 |
| 1 | Clothing | Blouse | 171 |
| 2 | Clothing | Pants | 171 |
| 3 | Clothing | Shirt | 169 |
| 1 | Footwear | Sandals | 160 |
| 2 | Footwear | Shoes | 150 |
| 3 | Footwear | Sneakers | 145 |
| 1 | Outerwear | Jacket | 163 |
| 2 | Outerwear | Coat | 161 |

**Insight:** Jewelry ranks first in Accessories, Blouse ranks first in Clothing, Sandals ranks first in Footwear, and Jacket ranks first in Outerwear.

**Note:** The Q8 query was executed and verified in PostgreSQL. Only two products were returned for Outerwear in the grouped results, so only two rows appear for that category.

---

## Q9. Repeat Buyers by Subscription Status

**Objective:** Count customers with more than five previous purchases, grouped by subscription status.

| Subscription Status | Repeat Buyers |
|---|---:|
| No | 2,518 |
| Yes | 958 |
| **Total** | **3,476** |

**Insight:** The query identifies 3,476 repeat-buyer records. Of these, 2,518 belong to non-subscribers and 958 belong to subscribers.

---

## Q10. Purchase Amount Contribution by Age Group

**Objective:** Calculate the total recorded purchase amount for each age group.

| Age Group | Total Purchase Amount |
|---|---:|
| Young Adult | 62,143 |
| Middle-aged | 59,197 |
| Adult | 55,978 |
| Senior | 55,763 |

**Insight:** Young Adults contribute the highest sum of recorded purchase amounts among the age groups.

---

## Overall Conclusion

The SQL analysis examines customer purchasing patterns, product ratings, discount usage, shipping preferences, subscription behaviour, customer segmentation, repeat buyers, and age-group contributions.

The results provide insights into the recorded customer purchase data and demonstrate the use of PostgreSQL features, including aggregate functions, subqueries, CASE statements, Common Table Expressions (CTEs), and window functions.

## Important Data Limitation

The dataset contains one recorded purchase per customer. Therefore:

- Total purchase amounts represent sums of recorded purchase amounts, not lifetime customer spending or total business revenue.
- Counts in the analysis represent customer records rather than a complete history of individual transactions.
- The results describe the available dataset and do not establish causation between customer characteristics and purchasing behaviour.