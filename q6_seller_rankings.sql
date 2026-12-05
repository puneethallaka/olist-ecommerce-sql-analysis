WITH seller_rev AS (
  SELECT s.seller_state,
         SUM(i.price) AS revenue,
         COUNT(DISTINCT s.seller_id) AS sellers
  FROM olist_order_items_dataset i
  JOIN olist_orders_dataset o ON i.order_id = o.order_id
  JOIN olist_sellers_dataset s ON i.seller_id = s.seller_id
  WHERE o.order_status NOT IN ('canceled', 'unavailable')
    AND o.order_purchase_timestamp >= '2017-01-01'
    AND o.order_purchase_timestamp <  '2018-09-01'
  GROUP BY s.seller_state
)
SELECT seller_state,
       sellers,
       ROUND(revenue, 2) AS revenue,
       ROUND(100.0 * revenue / SUM(revenue) OVER (), 1) AS pct_of_revenue
FROM seller_rev
ORDER BY revenue DESC
LIMIT 5;