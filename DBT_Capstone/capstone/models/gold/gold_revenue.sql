select
    order_id,
    customer_id,
    order_status,
    total_price,
    ordered_date,
    order_priority,
    clerk,
    ship_priority,
    comments
from {{ ref('silver_orders') }}

{% if is_incremental() %}
  where ordered_date > (select max(ordered_date) from {{ this }})
{% endif %}