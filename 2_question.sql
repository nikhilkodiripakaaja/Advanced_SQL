-- Write a query to list the candidates who possess all of the required skills for the job. 
-- Sort the output by candidate ID in ascending order.



SELECT candidate_id FROM candidates 
where skill in ('Python', 'Tableau', 'PostgreSQL')
GROUP by candidate_id HAVING count(DISTINCT skill)=3;