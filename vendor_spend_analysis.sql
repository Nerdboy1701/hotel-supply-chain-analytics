SELECT
  vendor,
  COUNT(order_id) AS total_orders,
  --Calculates exact total money spent per supplier
  SUM(quantity_ordered * unit_cost) AS total_spend,
  --Tracks the average item cost from each vendor
  ROUND(AVG(unit_cost), 2) AS avg_item_cost
FROM fb_purchasing
GROUP BY vendor
ORDER BY total_spend DESC;
