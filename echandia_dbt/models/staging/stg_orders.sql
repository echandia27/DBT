-- STAGING: Limpieza técnica de órdenes
-- Convertimos textos a fechas reales y vacíos a NULLs

WITH source AS (
    SELECT * FROM {{ source('olist_raw', 'raw_orders') }}
),

cleaned AS (
    SELECT
        order_id,
        customer_id,
        order_status,
        
        -- Transformaciones técnicas
        NULLIF(order_purchase_timestamp, '')::TIMESTAMP AS order_purchase_timestamp,
        NULLIF(order_approved_at, '')::TIMESTAMP AS order_approved_at,
        NULLIF(order_delivered_carrier_date, '')::TIMESTAMP AS order_delivered_carrier_date,
        NULLIF(order_delivered_customer_date, '')::TIMESTAMP AS order_delivered_customer_date,
        NULLIF(order_estimated_delivery_date, '')::TIMESTAMP AS order_estimated_delivery_date
        
    FROM source
)

SELECT * FROM cleaned