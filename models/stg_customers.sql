SELECT
  customer_id,
  INITCAP(first_name) AS first_name,
  INITCAP(last_name) AS last_name,
  country,
  DATE(signup_date) AS signup_date
FROM {{ source('datalake', 'customers_raw') }}
