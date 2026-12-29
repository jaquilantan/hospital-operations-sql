-- WRONG ON PURPOSE. Ignores birthdays still to come: 55 visits by under-30s instead of 60.
SELECT age_group, COUNT(*) AS appointments
FROM (SELECT CASE WHEN strftime('%Y', a.appointment_date) - strftime('%Y', p.date_of_birth) < 30 THEN 'Under 30'
                  WHEN strftime('%Y', a.appointment_date) - strftime('%Y', p.date_of_birth) < 50 THEN '30-49'
                  WHEN strftime('%Y', a.appointment_date) - strftime('%Y', p.date_of_birth) < 65 THEN '50-64'
                  ELSE '65 and over' END AS age_group
      FROM appointments AS a JOIN patients AS p ON p.patient_id = a.patient_id) AS x
GROUP BY age_group;
