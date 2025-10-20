with customer_data as (
    select * from {{ref('stage_customers')}}
),

product_data as (
    select * from {{ref('stage_products')}}
),

order_data as (
    select * from {{ref('stage_orders')}}
)

select
    o.order_id,
    o.order_date,
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email,
    p.product_id,
    p.product_name,
    p.category,
    o.quantity,
    o.total_amount,
    round(o.total_amount / o.quantity, 2) as price_per_unit
from order_data o
left join customer_data c on o.customer_id = c.customer_id
left join product_data p on o.product_id = p.product_id