SELECT
    skills_dim.skill_id,
    skills_dim.skills,
    COUNT(skills_job_dim.job_id) AS demand_count,
    ROUND(AVG(job_postings_fact.salary_year_avg), 0) AS avg_salary_skill
FROM job_postings_fact
INNER JOIN skills_job_dim 
    ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim 
    ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_title_short = 'Data Analyst'
    AND salary_year_avg IS NOT NULL
    AND job_work_from_home = True
GROUP BY
    skills_dim.skill_id
HAVING
    COUNT(skills_job_dim.job_id) > 10
ORDER BY
    avg_salary_skill DESC,
    demand_count DESC
LIMIT 30;

/*
OBJECTIVE:
Identify the most optimal technical skills for remote
Data Analyst positions by evaluating both average annual
salary and skill demand.

This analysis identifies technical skills that combine
competitive compensation with measurable market demand
in remote Data Analyst opportunities.

By evaluating salary and demand simultaneously, the analysis
supports more informed career planning, skill prioritization,
and identification of potentially valuable technical
competencies in the remote job market.
*/