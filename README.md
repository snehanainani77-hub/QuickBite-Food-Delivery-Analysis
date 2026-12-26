# QuickBite – Food Delivery Operations & Customer Analytics

## Project Overview

This project focuses on analysing food delivery operations and customer behaviour for QuickBite, a food delivery platform.

The objective was to examine delivery performance, order cancellations, customer retention, restaurant performance and revenue trends to identify operational challenges and opportunities for improvement.

The analysis was performed using Python, SQL and Microsoft Excel.

## Tools & Technologies

- **Python:** Pandas, NumPy, Matplotlib, Seaborn
- **SQL:** MySQL
- **Microsoft Excel:** Data analysis, PivotTables, KPI summaries and charts
- **Jupyter Notebook:** Data cleaning and exploratory analysis

## Datasets

The project uses four datasets:

- Orders
- Customers
- Restaurants
- Riders

The original orders dataset contains 14,673 records. After cleaning and adding derived fields, the cleaned dataset contains 14,673 rows and 21 columns.

## Project Workflow

1. **Data Cleaning and Preparation**
   - Examined missing values and inconsistent records.
   - Reviewed delivery timestamps and order statuses.
   - Created derived fields such as order month, order hour, delivery duration and late-delivery indicator.
   - Calculated net revenue.

2. **Exploratory Data Analysis**
   - Analysed order distribution and delivery durations.
   - Examined cancellation patterns across cities.
   - Compared late-delivery rates across rider vehicle types.
   - Evaluated customer ratings across delivery-delay categories.

3. **SQL Analysis**
   - Calculated cancellation and late-delivery rates.
   - Analysed city-wise and hourly delivery performance.
   - Examined restaurant performance.
   - Compared repeat-customer behaviour across delivery and coupon categories.
   - Used LEFT JOINs to combine operational and master datasets.

4. **Excel Analysis**
   - Created KPI summaries and PivotTables.
   - Developed charts for monthly revenue, order status, city distribution, cancellation patterns and delivery performance.

5. **Customer Cohort Analysis**
   - Grouped customers by their first delivered order month.
   - Calculated monthly retention.
   - Compared repeat-customer rates based on first-order delivery experience and coupon usage.

## Key Findings

| Metric | Result |
|---|---:|
| Total Orders | 14,673 |
| Delivered Orders | 13,436 |
| Cancelled Orders | 1,237 |
| Cancellation Rate | 8.43% |
| Average Delivery Time | 33.44 minutes |
| Late Delivery Rate | 43.20% |
| Total Net Revenue | ₹83,28,312 |
| Average Order Value | ₹619.85 |

### Operational Insights

- Chennai recorded the highest city-level cancellation rate at approximately 9.42%.
- Cycle deliveries had a late-delivery rate of 73.09%, considerably higher than bike and EV scooter deliveries.
- Customer ratings declined as delivery delays increased:
  - On-time deliveries: 4.47
  - 1–15 minutes late: 3.88
  - More than 15 minutes late: 2.65
- Evening delivery hours showed higher late-delivery rates across several cities.
- Rider unavailability was the most frequently recorded cancellation reason.

### Customer Retention Insights

- Customers whose first delivered order was on time had an 81.63% repeat rate.
- Customers whose first delivered order was late had a 68.22% repeat rate.
- Customers with no coupon on their first delivered order had a 78.07% repeat rate.
- Customers using QUICK50 on their first delivered order had a 70.73% repeat rate.

These findings indicate associations in customer behaviour and do not establish causation.

## Project Deliverables

The repository contains:

- Python notebook with data cleaning and analysis.
- Cleaned orders dataset.
- Excel workbook with KPI summaries, PivotTables and visualisations.
- SQL database setup and analysis queries.
- Data audit summary.
- Final project process report.

## Recommendations

1. Review rider allocation and delivery capacity, particularly for cycle-based deliveries.
2. Investigate peak-hour operational bottlenecks to improve on-time delivery performance.
3. Examine cancellation patterns in Chennai and rider-unavailability issues across cities.
4. Improve the customer delivery experience, as longer delays are associated with lower ratings and repeat rates.

## Conclusion

The project provided an opportunity to work through a complete data analytics workflow, from data preparation and validation to SQL querying, Excel reporting and customer cohort analysis.

The findings highlight areas where improvements in delivery operations and customer experience could support better business performance.

---

**Project:** QuickBite – Project 2  
**Prepared by:** Sneha Nainani  
**Programme:** LogicByte Data Analytics Internship – Batch 011
