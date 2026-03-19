
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select account_balance
from cap_db.silver.silver_customers
where account_balance is null



  
  
      
    ) dbt_internal_test