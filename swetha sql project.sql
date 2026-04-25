use healthcare;
select * from medications;
select * from appointment;
select * from diagnose;
select * from doctor;
select * from patients;


use healthcare;
#task 1

SELECT 
    p.name AS patient_name,
    d.name AS doctor_name,
    d.specialization,
    a.status
FROM appointment a
INNER JOIN patients p
    ON a.patient_id = p.patient_id
INNER JOIN doctor d
    ON a.doctor_id = d.doctor_id
WHERE a.status = 'Completed';

#task 2
SELECT 
    p.name,
    p.contact_number,
    p.address
FROM patients p
LEFT JOIN appointment a 
ON p.patient_id = a.patient_id
WHERE a.patient_id IS NULL;

 #task3
SELECT 
    d.name,
    d.specialization,
    COUNT(di.diagnosis_id) AS total_diagnose
FROM doctor d
LEFT JOIN diagnose di
    ON di.doctor_id = d.doctor_id
GROUP BY d.doctor_id, d.name, d.specialization;

#task 4
SELECT 
    a.appointment_id,
    di.diagnosis_id,
    a.patient_id,
    a.doctor_id
FROM appointment a
LEFT JOIN diagnose di
ON a.appointment_id = di.diagnosis_id

UNION

SELECT 
    a.appointment_id,
    di.diagnosis_id,
    a.patient_id,
    a.doctor_id
FROM appointment a
RIGHT JOIN diagnose di
ON a.appointment_id = di.diagnosis_id;
 
 #task 5
SELECT
    d.name AS doctor_name,
    p.name AS patient_name,
    total_visits,
    RANK() OVER (
        PARTITION BY d.doctor_id
        ORDER BY total_visits DESC
    ) AS rank_no
FROM (
    SELECT
        a.doctor_id,
        a.patient_id,
        COUNT(a.appointment_id) AS total_visits
    FROM appointment a
    GROUP BY a.doctor_id, a.patient_id
) x
JOIN doctor d
    ON x.doctor_id = d.doctor_id
JOIN patients p
    ON x.patient_id = p.patient_id;
    
#task 6
    
SELECT 
    CASE
        WHEN age BETWEEN 18 AND 30 THEN '18-30'
        WHEN age BETWEEN 31 AND 50 THEN '31-50'
        ELSE '51+'
    END AS age_group,
    COUNT(*) AS total_patients
FROM patients
GROUP BY age_group;

#task 7
SELECT 
    UPPER(name) AS patient_name,
    contact_number
FROM patients
WHERE contact_number LIKE '%1234';

#task 8
SELECT p.patient_id, p.name
FROM patients p
WHERE p.patient_id IN (

    SELECT a.patient_id
    FROM appointment a
    JOIN diagnose d 
        ON a.patient_id = d.patient_id
    JOIN medications m 
        ON d.diagnosis_id = m.diagnosis_id
    WHERE m.medication_name = 'Insulin'

)
AND p.patient_id NOT IN (

    SELECT a.patient_id
    FROM appointment a
    JOIN diagnose d 
        ON a.patient_id = d.patient_id
    JOIN medications m 
        ON d.diagnosis_id = m.diagnosis_id
    WHERE m.medication_name <> 'Insulin'

);

 #task 9
SELECT 
    diagnosis_id,
    AVG(DATEDIFF(end_date, start_date)) AS avg_days
FROM medications
GROUP BY diagnosis_id;

 #task 10
SELECT 
    d.name,
    d.specialization,
    COUNT(DISTINCT a.patient_id) AS unique_patients
FROM appointment a
JOIN doctor d ON a.doctor_id = d.doctor_id
GROUP BY d.doctor_id
ORDER BY unique_patients DESC
LIMIT 1;


