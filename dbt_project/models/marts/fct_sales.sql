{{ config(materialized='table') }}

select
    o.order_id,
    o.order_date,
    c.region,
    c.name as customer_name,
    p.product_name,
    o.quantity,
    p.price,
    (o.quantity * p.price) as total_amount
from {{ ref('stg_orders') }} o
join {{ ref('stg_customers') }} c on o.customer_id = c.customer_id
join {{ ref('stg_products') }} p on o.product_id = p.product_id