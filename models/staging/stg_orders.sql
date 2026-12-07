{{ config(materialized='view') }}
SELECT order_id, customer_id, order_status, order_purchase_timestamp
FROM {{ source('olist_dwh', 'orders') }}
WHERE order_status IS NOT NULL