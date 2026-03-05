explain
select 
    cd.name as company_name,
    count(jpf.job_id) as job_count
from
    company_details cd