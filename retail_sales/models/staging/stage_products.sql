select
    product_id :: INT as product_id,
    product_name,
    category,
    price :: NUMERIC as price,
    stock_quantity :: INT as stock_quantity 
from {{ ref('products') }} products