select
    jpf.*,
    cd.*
from 
    job_postings_fact as jpf
    left join
    company_dim as cd
where
    jfp.company_id = cd.company_id

limit 10;