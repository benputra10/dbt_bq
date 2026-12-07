{{ config(materialized='table') }}
SELECT
  bulan,
  COUNT(DISTINCT order_id) AS total_order,
  SUM(total_sales_per_order) AS total_sales
FROM {{ ref('int_orders_per_order') }}
WHERE order_status = 'delivered'
  AND bulan BETWEEN DATE('2017-01-01') AND DATE('2018-12-01')
GROUP BY bulan
ORDER BY bulan