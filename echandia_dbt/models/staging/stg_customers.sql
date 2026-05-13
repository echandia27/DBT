WITH source AS (
    SELECT * FROM {{ source('olist_raw', 'raw_customers') }}
),

cleaned AS (
    SELECT
        customer_id,
        customer_unique_id,
        LTRIM(RTRIM(customer_zip_code_prefix)) AS customer_zip_code_prefix,
        LTRIM(RTRIM(customer_city)) AS customer_city,
        UPPER(LTRIM(RTRIM(customer_state))) AS customer_state
    FROM source
)

SELECT * FROM cleaned