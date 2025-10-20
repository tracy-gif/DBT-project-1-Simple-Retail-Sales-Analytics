select
  order_id :: INT as order_id,
  customer_id :: INT as customer_id,
  product_id :: INT as product_id,
  order_date,
  quantity,
  total_amount :: NUMERIC as total_amount
from {{ ref('orders') }} orders

