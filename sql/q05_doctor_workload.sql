-- How busy is each doctor, and how often do their patients not show up?
SELECT d.doctor_id,
       d.first_name,
       d.last_name,
       d.specialization,
       COUNT(a.appointment_id) AS appointments,
       SUM(CASE WHEN a.status = 'Completed' THEN 1 ELSE 0 END)
         AS completed,
       ROUND(100.0 * SUM(CASE WHEN a.status = 'No-show'
                              THEN 1 ELSE 0 END)
             / COUNT(a.appointment_id), 1)
         AS no_show_pct
FROM doctors AS d
LEFT JOIN appointments AS a ON a.doctor_id = d.doctor_id
GROUP BY d.doctor_id, d.first_name, d.last_name, d.specialization
ORDER BY appointments DESC;
