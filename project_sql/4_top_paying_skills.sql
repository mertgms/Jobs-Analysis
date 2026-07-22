/*
What are the top skills based on salary.
-Look at the average salary for each skill and identify the top 5 skills that are associated with the highest average salaries.
-Focuses on roles with specified salaries regarles the location.
-Why? Highlight the skills that are associated with high-paying data analyst roles in the market.
*/

SELECT 
    skills,
    ROUND(AVG(salary_year_avg),0) AS avg_salary
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE job_title = 'Data Analyst' AND salary_year_Avg IS NOT NULL
GROUP BY skills
ORDER BY avg_salary DESC
LIMIT 25;