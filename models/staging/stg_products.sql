WITH
    source AS (
        SELECT * FROM {{ source('ecom', 'raw_products') }}
    )
    , renamed AS (
        SELECT
            sku AS product_id
            , name AS product_name
            , type AS product_type
            , description AS product_description
            , {{ cents_to_dollars('price') }} AS product_price
            , COALESCE(type = 'jaffle', false) AS is_food_item
            , COALESCE(type = 'beverage', false) AS is_drink_item
        FROM source
    )
SELECT * FROM renamed
