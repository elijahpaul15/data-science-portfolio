{{ config(materialized='table') }}

with users as (
    select * from {{ ref('stg_users') }}
),

customer_orders as (
    select
        user_id,
        count(distinct order_id) as total_orders,
        count(order_item_id) as total_items_purchased,
        round(sum(sale_price), 2) as lifetime_spend,
        round(sum(item_profit), 2) as lifetime_profit,
        min(created_at) as first_order_at,
        max(created_at) as last_order_at
    from {{ ref('int_order_items_enriched') }}
    where status not in ('Cancelled', 'Returned')
    group by 1
)

select
    u.user_id,
    u.first_name,
    u.last_name,
    u.email,
    u.age,
    u.gender,
    u.city,
    u.state,
    u.country,
    u.traffic_source,
    u.created_at as customer_since,
    coalesce(o.total_orders, 0) as total_orders,
    coalesce(o.total_items_purchased, 0) as total_items_purchased,
    coalesce(o.lifetime_spend, 0) as lifetime_spend,
    coalesce(o.lifetime_profit, 0) as lifetime_profit,
    o.first_order_at,
    o.last_order_at
from users u
left join customer_orders o using (user_id)
