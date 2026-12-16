WITH januart_table AS  (
    SELECT * 
    FROM job_postings_fact 
    WHERE EXTRACT(MONTH FROM job_posted_date) = 1)

SELECT *
FROM januart_table 

SELECT 
    company_id,
    name AS comapany_name
FROM company_dim
WHERE 
    company_id IN (
        SELECT company_id
        FROM job_postings_fact
        WHERE job_no_degree_mention = TRUE
        ORDER BY company_id)

WITH number_of_jobs AS (SELECT 
    count(*) AS total_number_of_jobs,
    company_id
From job_postings_fact
GROUP BY company_id)

SELECT
    number_of_jobs.total_number_of_jobs,
    company_dim.name AS comapany_name
FROM company_dim

LEFT JOIN number_of_jobs ON company_dim.company_id = number_of_jobs.company_id
ORDER BY total_number_of_jobs DESC


/*
--Find count of the num of remort job postings per skill 
    -display the top 5  skills by their demand in remote jobs 
    -Include skill ID, name, and. count of postings requiring the skill

*/

WITH remote_job_postings AS (
    SELECT 
        skill_id,
        COUNT(*) AS total_skills
    FROM skills_job_dim AS skill_to_job
    INNER JOIN job_postings_fact AS job_postings ON job_postings.job_id = skill_to_job.job_id
    WHERE 
    job_postings.job_work_from_home = TRUE AND 
    job_postings.job_title_short = 'Data Analyst'

    GROUP BY skill_id
)



SELECT 
    remote_job_postings.skill_id,
    skills_dim.skills,
    remote_job_postings.total_skills
From remote_job_postings
INNER JOIN skills_dim ON skills_dim.skill_id = remote_job_postings.skill_id
ORDER BY remote_job_postings.total_skills DESC
LIMIT 5 



