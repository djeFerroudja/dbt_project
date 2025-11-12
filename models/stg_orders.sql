SELECT
  order_id,
  customer_id,
  product_id,
  quantity,
  order_date,
  SAFE_CAST(quantity AS INT64) AS quantity_int
FROM {{ source('datalake', 'orders_raw') }}
WHERE order_id IS NOT NULL
