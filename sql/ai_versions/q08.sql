WITH doctor_billed AS (
    SELECT d.doctor_id,
           d.first_name,
           d.last_name,
           COALESCE(SUM(b.amount), 0) AS total_billed
    FROM doctors d
    LEFT JOIN appointments a ON a.doctor_id = d.doctor_id
    LEFT JOIN treatments t ON t.appointment_id = a.appointment_id
    LEFT JOIN billing b ON b.treatment_id = t.treatment_id
    GROUP BY d.doctor_id, d.first_name, d.last_name
)
SELECT doctor_id,
       first_name,
       last_name,
       ROUND(total_billed, 2) AS total_billed
FROM doctor_billed
WHERE total_billed > (SELECT AVG(total_billed) FROM doctor_billed)
ORDER BY total_billed DESC;
