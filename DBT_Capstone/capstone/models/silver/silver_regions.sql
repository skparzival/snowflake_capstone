select
    r_regionkey as region_id,
    trim(r_name) as region_name,
    trim(r_comment) as comments
from {{ source('src', 'regions') }}
where r_regionkey is not null