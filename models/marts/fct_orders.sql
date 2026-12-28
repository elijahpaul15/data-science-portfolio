{{ config(materialized='table') }}

with orders as (
    select * from {{ ref('stg_orders') }}
),

order_financials as (
    select
        order_id,
        count(order_item_id) as item_count,
        round(sum(sale_price), 2) as order_revenue,
        round(sum(item_cost), 2) as order_cost,
        round(sum(item_profit), 2) as order_profit
    from {{ ref('int_order_items_enriched') }}
    group by 1
)

select
    o.order_id,
    o.user_id,
    o.status,
    o.gender,
    o.created_at as order_created_at,
    o.shipped_at,
    o.delivered_at,
    o.returned_at,
    coalesce(f.item_count, 0) as item_count,
    coalesce(f.order_revenue, 0) as order_revenue,
    coalesce(f.order_cost, 0) as order_cost,
    coalesce(f.order_profit, 0) as order_profit
from orders o
left join order_financials f using (order_id)
