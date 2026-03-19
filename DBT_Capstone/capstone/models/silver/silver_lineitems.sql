select
    l_orderkey as order_id,
    l_partkey as part_id,
    l_suppkey as supplier_id,
    l_linenumber as line_number,
    l_quantity as quantity,
    l_extendedprice as extended_price,
    l_discount as discount_rate,
    l_tax as tax_rate,
    trim(l_returnflag) as return_flag,
    trim(l_linestatus) as line_status,
    l_shipdate::date as ship_date,
    l_commitdate::date as commit_date,
    l_receiptdate::date as receipt_date,
    trim(l_shipinstruct) as ship_instructions,
    trim(l_shipmode)  as ship_mode,
    trim(l_comment) as comments
from {{ source('src', 'lineitems') }}
where l_orderkey is not null