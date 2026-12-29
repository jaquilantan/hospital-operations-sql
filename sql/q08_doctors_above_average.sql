-- Which doctors billed more than the average doctor?
SELECT d.doctor_id,
       d.first_name,
       d.last_name,
       d.hospital_branch,
       ROUND(SUM(b.amount), 2) AS total_billed
FROM doctors AS d
JOIN appointments AS a ON a.doctor_id = d.doctor_id
JOIN treatments AS t ON t.appointment_id = a.appointment_id
JOIN billing AS b ON b.treatment_id = t.treatment_id
GROUP BY d.doctor_id, d.first_name, d.last_name, d.hospital_branch
HAVING SUM(b.amount) >
       (SELECT AVG(doctor_total)
        FROM (SELECT a2.doctor_id,
                     SUM(b2.amount) AS doctor_total
              FROM appointments AS a2
              JOIN treatments AS t2
                ON t2.appointment_id = a2.appointment_id
              JOIN billing AS b2
                ON b2.treatment_id = t2.treatment_id
              GROUP BY a2.doctor_id) AS per_doctor)
ORDER BY total_billed DESC;
