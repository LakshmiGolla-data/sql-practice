SELECT *
FROM job_postings_fact
inner join skills_job_dim sjd on job_postings_fact.job_id = sjd.job_id
inner join  skills_dim sd on sd.skill_id = sjd.skill_id
limit 10;
