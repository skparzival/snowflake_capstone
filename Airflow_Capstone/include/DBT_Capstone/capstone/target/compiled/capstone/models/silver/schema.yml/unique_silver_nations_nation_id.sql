
    
    

select
    nation_id as unique_field,
    count(*) as n_records

from cap_db.silver.silver_nations
where nation_id is not null
group by nation_id
having count(*) > 1


