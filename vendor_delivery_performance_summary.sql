SELECT 
    vendor,
    COUNT(order_id) AS total_shipments,
    -- Tracks orders that are completely missing an actual delivery date
    COUNT(CASE WHEN order_status = 'Backordered' THEN 1 END) AS total_backorders,
    -- Calculates the average variance between expected and actual delivery dates
    ROUND(AVG(actual_delivery - expected_delivery), 1) AS avg_days_delayed
FROM fb_purchasing
GROUP BY vendor
ORDER BY avg_days_delayed DESC;

