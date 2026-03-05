select
    job_id,
    job_title_short,
    salary_year_avg,
    company_id
from
    job_postings_fact
limit 10;

select
    company_id,
    company_name,
    company_size,
    company_industry