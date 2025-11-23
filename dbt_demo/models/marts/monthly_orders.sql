WITH source AS (
    SELECT 
      order_id,
      {{ month_trunc('order_date') }} as order_month,
      status
    FROM {{ ref('stg_orders') }}
),
renamed AS (
    SELECT
      order_month,
      COUNT(order_id)
    FROM source
    GROUP BY order_month
    ORDER BY order_month
)

SELECT * FROM renamed
