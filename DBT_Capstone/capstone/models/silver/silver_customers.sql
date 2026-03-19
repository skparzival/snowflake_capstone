select
    c_custkey as customer_id,
    trim(c_name) as customer_name,
    trim(c_address) as customer_address,
    c_nationkey as nation_id,
    trim(c_phone) as phone_number,
    c_acctbal as account_balance,
    trim(c_mktsegment) as market_segment,
    trim(c_comment) as comments
from {{ source('src', 'customers') }}
where c_custkey is not null