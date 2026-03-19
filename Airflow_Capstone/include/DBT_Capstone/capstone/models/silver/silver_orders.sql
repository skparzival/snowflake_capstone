select
    o_orderkey as order_id,
    o_custkey as customer_id,
    trim(o_orderstatus) as order_status,
    o_totalprice as total_price,
    {{ usd_inr('o_totalprice', 2) }} as total_price_inr,
    o_orderdate::date as ordered_date,
    trim(o_orderpriority) as order_priority,
    trim(o_clerk) as clerk,
    o_shippriority as ship_priority,
    trim(o_comment) as comments
from {{ source('src', 'orders') }}
where o_orderkey is not null