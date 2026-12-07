{{ config(materialized="table") }}
select
    o.order_id,
    o.order_status,
    date_trunc(o.order_purchase_timestamp, month) as bulan,
    sum(p.payment_value) as total_sales_per_order
from {{ ref("stg_orders") }} o
join {{ source("olist_dwh", "payments") }} p on o.order_id = p.order_id
group by o.order_id, o.order_status, bulan
