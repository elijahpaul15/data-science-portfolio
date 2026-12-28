{{ config(materialized='table') }}

select
    product_id,
    product_name,
    brand,
    category,
    department,
    sku,
    round(cost, 2) as cost,
    round(retail_price, 2) as retail_price,
    round(retail_price - cost, 2) as gross_margin,
    round(safe_divide(retail_price - cost, retail_price) * 100, 2) as gross_margin_pct
from {{ ref('stg_products') }}
