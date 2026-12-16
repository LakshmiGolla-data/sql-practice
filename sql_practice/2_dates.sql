SELECT job_posted_date
FROM job_postings_fact
LIMIT 10;


---If no time zone in Date time formate condider UTC and convert to required time zone.
SELECT 
    job_title_short as title,
    job_location AS job_location,
    job_posted_date AT TIME ZONE 'UTC' AT TIME ZONE 'EST' AS date_time
FROM
    job_postings_fact
    
LIMIT 5;


------EXTRACT----

--EXTRACT fields like year, month, day from date/time value.

SELECT 
    job_title_short as title,
    job_location AS job_location,
    job_posted_date AT TIME ZONE 'UTC' AT TIME ZONE 'EST' AS date_time,
    EXTRACT (YEAR FROM job_posted_date) AS date_yeaer,
    EXTRACT (MONTH FROM job_posted_date) AS date_month,
    EXTRACT (DAY FROM job_posted_date) AS day
FROM
    job_postings_fact
    
LIMIT 5;

---count the job posting by month----

SELECT
    COUNT (job_id),
    EXTRACT ( MONTH from job_posted_date) AS month

FROM
    job_postings_fact
GROUP BY 
    month


------wanna see how many yearly job posts --

SELECT
    COUNT (job_id),
    EXTRACT ( YEAR from job_posted_date) AS year

FROM
    job_postings_fact
GROUP BY 
    year

------how many jobs posting particulary data Analyst role monthy------

SELECT DISTINCT (job_title_short)
FROM job_postings_fact;
SELECT
    COUNT (job_id) AS job_posted_count,
    EXTRACT ( MONTH from job_posted_date) AS month

FROM
    job_postings_fact
WHERE
    job_title_short = 'Data Analyst' 
GROUP BY 
    month
ORDER BY
    job_posted_count DESC;


