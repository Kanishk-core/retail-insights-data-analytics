
# Power BI Dashboard — KPIs and DAX Measures

## 1. Dashboard KPIs

The dashboard uses Key Performance Indicators (KPIs) to provide a quick overview of customer shopping behavior.

| KPI | Description |
|---|---|
| Total Customers | Total number of customer records in the dataset |
| Average Purchase Amount | Average purchase amount across customer records |
| Total Purchase Amount | Sum of purchase amounts in the dataset |
| Average Review Rating | Average customer review rating |
| Subscriber Count | Number of customers with an active subscription |

## 2. DAX Measures

The following are example DAX measures for calculating the KPIs. Confirm that the table and column names match your Power BI model before using them.

### Total Customers
```dax
Total Customers =
COUNTROWS('customer')
```

### Average Purchase Amount
```dax
Average Purchase Amount =
AVERAGE('customer'[purchase_amount])
```

### Total Purchase Amount
```dax
Total Purchase Amount =
SUM('customer'[purchase_amount])
```

### Average Review Rating
```dax
Average Review Rating =
AVERAGE('customer'[review_rating])
```

### Subscriber Count
```dax
Subscriber Count =
CALCULATE(
    COUNTROWS('customer'),
    'customer'[subscription_status] = "Yes"
)
```

## 3. Notes

- These measures are calculated from the customer dataset imported into Power BI.
- Report slicers and filters can affect the displayed KPI values.
- The dataset contains 3,900 customer records.
- Purchase amounts represent the values recorded in the dataset; they should not be interpreted as lifetime customer revenue.
