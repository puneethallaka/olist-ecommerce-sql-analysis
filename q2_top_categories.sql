WITH cat AS (
  SELECT COALESCE(t.product_category_name_english,
                  p.product_category_name, 'unknown') AS category,
         ROUND(SUM(i.price), 2) AS revenue
  FROM olist_order_items_dataset i
  JOIN olist_orders_dataset o ON i.order_id = o.order_id
  JOIN olist_products_dataset p ON i.product_id = p.product_id
  LEFT JOIN product_category_name_translation t
         ON p.product_category_name = t.product_category_name
  WHERE o.order_status NOT IN ('canceled', 'unavailable')
    AND o.order_purchase_timestamp >= '2017-01-01'
    AND o.order_purchase_timestamp <  '2018-09-01'
  GROUP BY category
)
SELECT category,
       revenue,
       ROUND(100.0 * revenue / SUM(revenue) OVER (), 1) AS pct_of_total,
       ROUND(100.0 * SUM(revenue) OVER (ORDER BY revenue DESC)
             / SUM(revenue) OVER (), 1) AS cumulative_pct
FROM cat
ORDER BY revenue DESC
LIMIT 10;