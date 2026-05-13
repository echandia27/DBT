SELECT 
    i.product_id,
    p.product_category_name,
    
    COUNT(*) AS total_unidades_vendidas,
    SUM(i.price + i.freight_value) AS ingreso_total,
    SUM(i.price) / NULLIF(COUNT(*), 0) AS precio_promedio,
    SUM(i.freight_value) / NULLIF(COUNT(*), 0) AS flete_promedio
    
FROM {{ ref('stg_order_items') }} i
LEFT JOIN {{ ref('stg_products') }} p ON i.product_id = p.product_id
INNER JOIN {{ ref('stg_orders') }} o ON i.order_id = o.order_id

WHERE o.order_status NOT IN ('canceled', 'unavailable')

GROUP BY 
    i.product_id,
    p.product_category_name