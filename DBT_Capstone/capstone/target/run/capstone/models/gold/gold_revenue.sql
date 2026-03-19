
  
    

create or replace transient table cap_db.gold.gold_revenue
    
    
    
    as (select
    order_id,
    customer_id,
    order_status,
    total_price,
    ordered_date,
    order_priority,
    clerk,
    ship_priority,
    comments
from cap_db.silver.silver_orders


    )
;


  