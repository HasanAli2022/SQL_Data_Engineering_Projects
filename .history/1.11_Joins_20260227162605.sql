select
    jpf.*,
from 
    job_postings_fact as jfp
    left join
    company_dim as cd
where
    jfp.company_id = cd.company_id

limit 10;