select
    order_id,
    user_id,
    status,
    gender,
    created_at,
    returned_at,
    shipped_at,
    delivered_at,
    num_of_item as num_of_items
from {{ source('thelook_ecommerce', 'orders') }}
