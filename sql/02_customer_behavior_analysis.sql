-- Q4: Average purchase amount by shipping type

SELECT
    shipping_type,
    ROUND(AVG(purchase_amount), 2) AS average_purchase_amount
FROM customer
WHERE shipping_type IN ('Standard', 'Express')
GROUP BY shipping_type;
-- Q5: Purchase behavior of subscribers vs non-subscribers

SELECT
    subscription_status,
    COUNT(customer_id) AS total_customers,
    ROUND(AVG(purchase_amount), 2) AS average_purchase_amount,
    SUM(purchase_amount) AS total_purchase_amount
FROM customer
GROUP BY subscription_status;

-- Q6: Top 5 products with the highest discount rate

SELECT
    item_purchased,
    ROUND(
        SUM(CASE
            WHEN discount_applied = 'Yes' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS discount_rate
FROM customer
GROUP BY item_purchased
ORDER BY discount_rate DESC
LIMIT 5;


-- Q7: Segment customers into New, Returning, and Loyal
with customer_type as (
select customer_id, previous_purchases,
CASE 
     WHEN previous_purchases = 1 THEN 'New'
	 WHEN previous_purchases BETWEEN 2 AND 10 THEN 'Returning'
	 ELSE 'Loyal'
	 END AS customer_segment
from customer 
)
select customer_segment, count(*) as "Number of Customers"
from customer_type
group by customer_segment ;