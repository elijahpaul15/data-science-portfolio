select
    oi.order_item_id,
    oi.order_id,
    oi.user_id,
    oi.product_id,
    oi.status,
    oi.created_at,
    oi.shipped_at,
    oi.delivered_at,
    oi.returned_at,
    p.product_name,
    p.brand,
    p.category,
    p.department,
    oi.sale_price,
    p.cost as item_cost,
    round(oi.sale_price - p.cost, 2) as item_profit
from {{ ref('stg_order_items') }} oi
left join {{ ref('stg_products') }} p
    on oi.product_id = p.product_id
