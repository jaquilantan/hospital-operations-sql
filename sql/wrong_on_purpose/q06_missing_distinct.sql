-- WRONG ON PURPOSE. Counts a doctor once per visit: 84 doctors at Central instead of 4.
SELECT d.hospital_branch, COUNT(d.doctor_id) AS doctors
FROM doctors AS d
JOIN appointments AS a ON a.doctor_id = d.doctor_id
JOIN treatments AS t ON t.appointment_id = a.appointment_id
JOIN billing AS b ON b.treatment_id = t.treatment_id
GROUP BY d.hospital_branch;
