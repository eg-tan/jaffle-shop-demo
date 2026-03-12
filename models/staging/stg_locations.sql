WITH
    source AS (
        SELECT * FROM {{ source('ecom', 'raw_stores') }}
    )
    , renamed AS (
        SELECT
            id AS location_id
            , name AS location_name
            , tax_rate
            , {{ dbt.date_trunc('day', 'opened_at') }} AS opened_date
        FROM source
    )
SELECT * FROM renamed
