-- How do the three hospital branches compare?
SELECT d.hospital_branch,
       COUNT(DISTINCT d.doctor_id) AS doctors,
       COUNT(DISTINCT a.appointment_id) AS appointments,
       ROUND(SUM(b.amount), 2) AS total_billed,
       ROUND(SUM(CASE WHEN b.payment_status = 'Paid'
                      THEN b.amount ELSE 0 END), 2)
         AS total_paid
FROM doctors AS d
JOIN appointments AS a ON a.doctor_id = d.doctor_id
JOIN treatments AS t ON t.appointment_id = a.appointment_id
JOIN billing AS b ON b.treatment_id = t.treatment_id
GROUP BY d.hospital_branch
ORDER BY total_billed DESC;
