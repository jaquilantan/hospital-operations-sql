SELECT p.first_name || ' ' || p.last_name AS patient_name,
       d.first_name || ' ' || d.last_name AS doctor_name,
       t.treatment_type,
       b.amount
FROM billing b
LEFT JOIN patients p ON p.patient_id = b.patient_id
LEFT JOIN treatments t ON t.treatment_id = b.treatment_id
LEFT JOIN appointments a ON a.appointment_id = t.appointment_id
LEFT JOIN doctors d ON d.doctor_id = a.doctor_id
WHERE b.payment_status IN ('Pending', 'Failed')
ORDER BY b.amount DESC
LIMIT 5;
