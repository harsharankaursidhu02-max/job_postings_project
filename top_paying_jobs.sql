--listing the top paying jobs related to data analyst
SELECT 
    job_postings_fact.job_title_short,
    job_postings_fact.company_id,
    job_postings_fact.salary_year_avg,
    job_postings_fact.job_location,
    company_dim.company_id,
    company_dim.name
FROM job_postings_fact
LEFT JOIN company_dim
    ON company_dim.company_id=job_postings_fact.company_id
WHERE
    job_title_short LIKE '%Data%Analyst%' 
    AND salary_year_avg is not NULL
ORDER BY
    salary_year_avg desc;

--listing the average salary provided by these top companies
SELECT 
    company_dim.name,
    AVG(job_postings_fact.salary_year_avg) AS avg_salary_company
FROM job_postings_fact
LEFT JOIN company_dim 
    ON company_dim.company_id = job_postings_fact.company_id
WHERE 
    job_title_short LIKE '%Data%Analyst%' 
    AND salary_year_avg IS NOT NULL
GROUP BY 
    company_dim.name
ORDER BY 
    avg_salary_company DESC
LIMIT 20;













