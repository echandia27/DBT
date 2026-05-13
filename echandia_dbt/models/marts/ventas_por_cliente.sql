SELECT 
    c.customer_id,
    c.customer_unique_id,
    c.customer_state,
    
    COUNT(DISTINCT o.order_id) AS total_ordenes,
    COUNT(i.order_item_id) AS total_items_comprados,
    SUM(i.price + i.freight_value) AS ingreso_total,
    SUM(i.price + i.freight_value) / NULLIF(COUNT(DISTINCT o.order_id), 0) AS ticket_promedio,
    
    MIN(o.order_purchase_timestamp) AS primer_compra,
    MAX(o.order_purchase_timestamp) AS ultima_compra
    
FROM {{ ref('stg_orders') }} o
INNER JOIN {{ ref('stg_order_items') }} i ON o.order_id = i.order_id
INNER JOIN {{ ref('stg_customers') }} c   ON o.customer_id = c.customer_id

WHERE o.order_status NOT IN ('canceled', 'unavailable')

GROUP BY 
    c.customer_id,
    c.customer_unique_id,
    c.customer_state