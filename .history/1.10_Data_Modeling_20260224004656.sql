select
    job_id,
    job_tilte_short,
    salary_year_avg,
    company_id
from
    job
where
    salary_year_avg > 100000