WITH appt_age AS (
    SELECT a.appointment_id,
           CAST(strftime('%Y', a.appointment_date) AS INTEGER)
           - CAST(strftime('%Y', p.date_of_birth) AS INTEGER)
           - (strftime('%m-%d', a.appointment_date) < strftime('%m-%d', p.date_of_birth)) AS age
    FROM appointments a
    JOIN patients p ON p.patient_id = a.patient_id
)
SELECT CASE
           WHEN aa.age < 30 THEN 'Under 30'
           WHEN aa.age BETWEEN 30 AND 49 THEN '30-49'
           WHEN aa.age BETWEEN 50 AND 64 THEN '50-64'
           WHEN aa.age >= 65 THEN '65 and over'
       END AS age_group,
       COUNT(DISTINCT aa.appointment_id) AS appointments,
       ROUND(AVG(t.cost), 2) AS avg_treatment_cost
FROM appt_age aa
LEFT JOIN treatments t ON t.appointment_id = aa.appointment_id
WHERE aa.age IS NOT NULL
GROUP BY age_group
ORDER BY MIN(aa.age);
