WITH demand_skills AS (
    SELECT
        jp.job_title_short,
        sd.skills
    FROM job_postings_fact AS jp
    LEFT JOIN skills_job_dim AS sj
        ON sj.job_id = jp.job_id
    LEFT JOIN skills_dim AS sd
        ON sd.skill_id = sj.skill_id
    WHERE
        jp.job_title_short LIKE '%Data%Analyst%'
)
SELECT
    skills,
    COUNT(skills) AS skill_count
FROM demand_skills
GROUP BY
    skills
ORDER BY
    skill_count DESC;

/*
OBJECTIVE:
Identify the most frequently requested skills
across Data Analyst job postings.

This analysis provides insight into the technical competencies
most frequently represented in Data Analyst job requirements.
The findings help identify core industry skill expectations
and support informed decisions regarding professional
development and technical skill prioritization.
*/