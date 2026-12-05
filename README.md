# Olist E-Commerce SQL Analysis

Analysis of ~100k orders from the Olist Brazilian e-commerce dataset
(Kaggle: https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce ) using SQLite. Period analysed: Jan 2017 - Aug 2018
(months with very low volume excluded to avoid distorted growth rates).
Cancelled and unavailable orders excluded from revenue.

## Questions and findings

1. **Monthly revenue trend** (q1_monthly_revenue.sql): Revenue grew through 2017,
   with the sharpest jump in Nov 2017 (+52%), likely Black Friday.
2. **Top categories** (q2_top_categories.sql): The top 10 categories generate 62.4%
   of revenue, led by health & beauty, watches & gifts, bed/bath/table.
3. **Delivery performance** (q3_delivery_performance.sql): 8.1% of orders arrived
   after the estimated date (7,822 of 96k+). Worst: Alagoas (24%), Maranhao (19.6%).
   Best: Rondonia (2.9%).
4. **Delivery vs reviews** (q4_delivery_vs_reviews.sql): Late orders average 2.57
   stars vs 4.30 on time; 54% of late orders get 1-2 stars vs 9.2%.
5. **Repeat customers** (q5_repeat_customers.sql): Only 3.0% of 94,707 customers
   ordered more than once (customer_unique_id used, not customer_id).
6. **Seller concentration** (q6_seller_rankings.sql): Sao Paulo sellers account for
   64.4% of revenue; the top 5 states for 91.9%.

## Method notes
- "Late" = delivered after the estimated date; estimates may be padded.
- Review analysis only includes orders with a review.
- Findings show associations, not proven causes.

## Skills
Joins, CTEs, window functions (LAG, RANK, PARTITION BY), CASE, aggregation.
