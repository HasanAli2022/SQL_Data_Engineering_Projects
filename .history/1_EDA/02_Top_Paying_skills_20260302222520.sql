/*
Question: What are the highest-paying skills for data engineers?
- calculate the median salary for each skill required in data engineer positions?
- focus on remote positions with specified salaries.
- include skill frequency to idntify both salary and demand.
- why?
    - Helps identify which skills command the highest compensation while also showing how common those skills are, provideing a more complete picture for skill development priorities.
    - the median is used instead of the average to reduce the impact of outlier salaries.
*/
select 
    sd.skills,
    round(median(jpf.salary_year_avg),1) as median_salary,
    count(jpf.*) as skill_frequency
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
    job_work_from_home = 'Yes'
group by
    sd.skills
having
    count(jpf.*) > 100
order by
    median_salary desc
limit 25;

/* Results:


*/