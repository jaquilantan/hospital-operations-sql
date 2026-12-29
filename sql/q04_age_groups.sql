-- Which age group books the most, and what does its care cost?
SELECT CASE
         WHEN age < 30 THEN 'Under 30'
         WHEN age < 50 THEN '30-49'
         WHEN age < 65 THEN '50-64'
         ELSE '65 and over'
       END AS age_group,
       MIN(age) AS youngest,
       MAX(age) AS oldest,
       COUNT(*) AS appointments,
       ROUND(AVG(cost), 2) AS avg_treatment_cost
FROM (SELECT t.cost,
             strftime('%Y', a.appointment_date)
               - strftime('%Y', p.date_of_birth)
               - CASE WHEN strftime('%m-%d', a.appointment_date)
                           < strftime('%m-%d', p.date_of_birth)
                      THEN 1 ELSE 0 END AS age
      FROM appointments AS a
      JOIN patients AS p ON p.patient_id = a.patient_id
      JOIN treatments AS t
        ON t.appointment_id = a.appointment_id) AS x
GROUP BY age_group
ORDER BY youngest;
