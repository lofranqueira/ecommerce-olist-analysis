SELECT
    c.customer_state AS state,

    COUNT(*) AS total_orders,

    ROUND(
        AVG(
            EXTRACT(EPOCH FROM (
                o.order_delivered_customer_date
                - o.order_purchase_timestamp
            )) / 86400
        )::numeric,
        2
    ) AS average_delivery_days,

    COUNT(*) FILTER (
        WHERE o.order_delivered_customer_date >
              o.order_estimated_delivery_date
    ) AS delayed_orders,

    ROUND(
        COUNT(*) FILTER (
            WHERE o.order_delivered_customer_date >
                  o.order_estimated_delivery_date
        ) * 100.0 / COUNT(*),
        2
    ) AS delayed_percentage

FROM olist_orders o

INNER JOIN olist_customers c
    ON o.customer_id = c.customer_id

WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
  AND o.order_estimated_delivery_date IS NOT NULL

GROUP BY c.customer_state

HAVING COUNT(*) >= 500

ORDER BY delayed_percentage DESC;
