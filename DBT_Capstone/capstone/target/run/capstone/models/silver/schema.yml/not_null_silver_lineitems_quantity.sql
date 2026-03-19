
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select quantity
from cap_db.silver.silver_lineitems
where quantity is null



  
  
      
    ) dbt_internal_test