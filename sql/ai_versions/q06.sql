SELECT d.hospital_branch,
       COUNT(DISTINCT d.doctor_id) AS doctors,
       COUNT(DISTINCT a.appointment_id) AS appointments,
       ROUND(COALESCE(SUM(b.amount), 0), 2) AS total_billed
FROM doctors d
LEFT JOIN appointments a ON a.doctor_id = d.doctor_id
LEFT JOIN treatments t ON t.appointment_id = a.appointment_id
LEFT JOIN billing b ON b.treatment_id = t.treatment_id
GROUP BY d.hospital_branch
ORDER BY d.hospital_branch;
