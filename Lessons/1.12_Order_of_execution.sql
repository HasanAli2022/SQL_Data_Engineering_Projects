explain
select 
    cd.name as company_name,
    jpf.job_title_short,
    count(jpf.job_id) as job_count
from
    job_postings_fact jpf
    left join company_dim cd 
    on jpf.company_id = cd.company_id
where jpf.job_country = 'United States'
group by cd.name
having count(jpf.job_id) > 3000
order by job_count desc
limit 10;

explain analyze
select 
    cd.name as company_name,
    count(jpf.job_id) as job_count
from
    job_postings_fact jpf
    left join company_dim cd 
    on jpf.company_id = cd.company_id
where jpf.job_country = 'United States'
group by cd.name
having count(jpf.job_id) > 3000
order by job_count desc
limit 10;