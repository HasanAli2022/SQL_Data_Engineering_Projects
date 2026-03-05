/* 
Question: What are the most in-demand skills for data engineers?
- Identify the top 10 in-demand skills for data engineers.
- Focus on remote job postings.
- Why? Retrieve the top 10 skills with the highest demand in the remote job market for data engineers providing insights into the most valuable skills for data engineers seeking remote opportunities.
*/
select 
    sd.skills,
    count(jpf.*) as demand_count
from 
    job_postings_fact as jpf
    inner join skills_job_dim as sjd
        on jpf.job_id = sjd.job_id
    inner join skills_dim as sd
        on sjd.skill_id = sd.skill_id
where 
    jpf.job_title_short ='Data Engineer'
    and
    jpf.job_work_from_home = true
group by 
    sd.skills
order by 
    demand_count desc
limit 10;

/*
