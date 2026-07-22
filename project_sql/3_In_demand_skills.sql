/*
Question: What are the most in-demand skills for data analyst roles?
-identify the top 5 skills that are most frequently requested in job postings for data analyst positions
-Why? Highlight the skills that are in demand for data analyst roles in the market.
*/

SELECT 
    skills,
    COUNT(skills_job_dim.skill_id) AS skill_count
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE job_title = 'Data Analyst'
GROUP BY skills
ORDER BY skill_count DESC
LIMIT 10;