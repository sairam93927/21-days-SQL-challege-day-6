SELECT ROUND(AVG(age), 2) AS avg_age FROM patients;
select avg(age)as avg_age from patients;
select * from patients;
SELECT service, COUNT(*) AS patient_count
FROM patients
GROUP BY service;
select service, count(*) As patient_count from patients group by service;
select avg(age)  from patients group by service ;
select role,count(*)as total_staff from staff group by role;
-- For each hospital service, calculate the total number of patients admitted, 
-- total patients refused, and the admission rate (percentage of requests that were admitted). 
-- Order by admission rate descending.

select *from patients; 
select sum(patients_admitted)as total_patients_admitted,sum(patients_refused) 
as total_patients_refused from services_weekly;
SELECT service,
    SUM(patients_admitted) AS total_patients_admitted,
    SUM(patients_refused) AS total_patients_refused,
    ROUND((SUM(patients_admitted) * 100.0 / SUM(patients_request)), 
        2
    ) AS admission_rate
FROM services_weekly
GROUP BY service
ORDER BY admission_rate DESC;
