WITH source AS (
    SELECT * FROM {{ source('olist_raw', 'raw_order_items') }}
),

cleaned AS (
    SELECT
        order_id,
        NULLIF(order_item_id, '')::INTEGER AS order_item_id,
        product_id,
        seller_id,
        NULLIF(shipping_limit_date, '')::TIMESTAMP AS shipping_limit_date,
        NULLIF(price, '')::NUMERIC(10,2) AS price,
        NULLIF(freight_value, '')::NUMERIC(10,2) AS freight_value
    FROM source
)

SELECT * FROM cleaned