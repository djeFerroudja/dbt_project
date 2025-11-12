SELECT
  product_id,
  product_name,
  category,
  SAFE_CAST(price AS FLOAT64) AS price
FROM {{ source('datalake', 'products_raw') }}
