/*
Question: What are the most optimal skills for data engineers-balancing both demand and salary?
    - Create a ranking column that combines demand count and median salary to identify the most valuable skills .
    - Focus only on remote Data Engineer positions with specified annual salaries.
    - Why?
        - This approach highlights skills that balance market demand and financial reward. It weights core skills appropriately, rather than letting rare, outlier skills distort the results.

*/

select 
    sd.skills,
    round(median(jpf.salary_year_avg),1) as median_salary,
    count(jpf.salary_year_avg) as demand_count,
    ln(count(jpf.*)) as ln_median_count,
    Median(jpf.salary_year_avg) * count(jpf.salary_year_avg) as optimal_score
from
    job_postings_fact as jpf
    left join
    skills_job_dim as sjd
    on jpf.job_id = sjd.job_id
    left join
    skills_dim as sd
    on sjd.skill_id = sd.skill_id
where
    job_title_short = 'Data Engineer' and
    job_work_from_home = 'Yes' and 
    jpf.salary_year_avg is not null
group by
    sd.skills
having
    count(jpf.*) > 100
order by
    median_salary desc
limit 25;