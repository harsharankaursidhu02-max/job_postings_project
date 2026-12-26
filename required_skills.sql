--relating the skills needed for the Data Analyst roles
SELECT 
    job_postings_fact.job_title_short,
    job_postings_fact.job_id,
    job_postings_fact.salary_year_avg,
    job_postings_fact.job_location,
    skills_job_dim.skill_id,
    skills_dim.skills
FROM job_postings_fact
INNER JOIN skills_job_dim 
    ON skills_job_dim.job_id=job_postings_fact.job_id
INNER JOIN skills_dim 
    ON skills_job_dim.skill_id=skills_dim.skill_id
WHERE 
    job_title_short LIKE '%Data%Analyst%';