WITH orders_enriched AS (
  SELECT
    o.order_id,
    o.customer_id,
    o.product_id,
    o.quantity_int,
    p.price,
    o.quantity_int * p.price AS total_amount
  FROM {{ ref('stg_orders') }} AS o
  JOIN {{ ref('stg_products') }} AS p
    ON o.product_id = p.product_id
)

SELECT
  c.customer_id,
  CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
  c.country,
  SUM(o.total_amount) AS total_spent,
  COUNT(DISTINCT o.order_id) AS nb_orders
FROM {{ ref('stg_customers') }} AS c
LEFT JOIN orders_enriched AS o
  ON c.customer_id = o.customer_id
GROUP BY 1, 2, 3
