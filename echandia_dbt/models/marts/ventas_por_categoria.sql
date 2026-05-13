SELECT 
    p.product_category_name,
    
    COUNT(DISTINCT i.product_id) AS productos_distintos,
    COUNT(*) AS total_unidades_vendidas,
    SUM(i.price + i.freight_value) AS ingreso_total,
    COUNT(DISTINCT o.order_id) AS total_ordenes
    
FROM {{ ref('stg_order_items') }} i
LEFT JOIN {{ ref('stg_products') }} p ON i.product_id = p.product_id
INNER JOIN {{ ref('stg_orders') }} o ON i.order_id = o.order_id

WHERE o.order_status NOT IN ('canceled', 'unavailable')

GROUP BY 
    p.product_category_name