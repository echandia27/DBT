WITH source AS (
    SELECT * FROM {{ source('olist_raw', 'raw_products') }}
),

cleaned AS (
    SELECT
        product_id,
        COALESCE(NULLIF(product_category_name, ''), 'SIN_CATEGORIA') AS product_category_name,
        COALESCE(NULLIF(product_name_lenght, ''), '0')::INTEGER AS product_name_lenght,
        COALESCE(NULLIF(product_description_lenght, ''), '0')::INTEGER AS product_description_lenght,
        COALESCE(NULLIF(product_photos_qty, ''), '0')::INTEGER AS product_photos_qty,
        COALESCE(NULLIF(product_weight_g, ''), '0')::NUMERIC(10,2) AS product_weight_g,
        COALESCE(NULLIF(product_length_cm, ''), '0')::NUMERIC(10,2) AS product_length_cm,
        COALESCE(NULLIF(product_height_cm, ''), '0')::NUMERIC(10,2) AS product_height_cm,
        COALESCE(NULLIF(product_width_cm, ''), '0')::NUMERIC(10,2) AS product_width_cm
    FROM source
)

SELECT * FROM cleaned