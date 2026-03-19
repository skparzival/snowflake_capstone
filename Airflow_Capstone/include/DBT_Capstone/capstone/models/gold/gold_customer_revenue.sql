{{ config(materialized='table') }}
select
    c.customer_id,
    c.customer_name,
    c.market_segment,
    c.nation_id,
    count(o.order_id)       as total_orders,
    sum(o.total_price)    as total_price
from {{ ref('silver_customers') }} c
join {{ ref('silver_orders') }}    o
  on c.customer_id = o.customer_id
group by
    c.customer_id,
    c.customer_name,
    c.market_segment,
    c.nation_id
order by total_price desc