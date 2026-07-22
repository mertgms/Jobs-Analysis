/*
QUESTİON: What are the top paying data analyst jobs?
- identify the top 10 highest paying data analyst roles that available remotely.
-focuses on job postings with specified salaries (remove nulls)
-Why? Highlight the top paying opportunities for data analysts in the remote job market.
*/

SELECT 
    job_id,
    job_title,
    job_location,
    job_schedule_type,
    salary_year_avg,
    job_posted_date,
    name AS company_name
FROM
    job_postings_fact
LEFT JOIN 
    company_dim ON job_postings_fact.company_id = company_dim.company_id
WHERE
    job_title = 'Data Analyst' AND job_location = 'Anywhere' AND salary_year_avg IS NOT NULL
ORDER BY
    salary_year_avg DESC
LIMIT 10;
