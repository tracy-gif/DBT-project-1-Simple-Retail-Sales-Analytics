select
    customer_id :: INT as customer_id,
    first_name,
    last_name,
    email,
    signup_date :: DATE as signup_date
from {{ ref('customers') }} customers