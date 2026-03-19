select
    n_nationkey as nation_id,
    trim(n_name) as nation_name,
    n_regionkey as region_id,
    trim(n_comment) as comments
from {{ source('src', 'nations') }}
where n_nationkey is not null