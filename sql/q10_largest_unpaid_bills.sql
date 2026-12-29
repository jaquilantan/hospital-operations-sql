-- Which five unpaid bills should the billing office chase first?
SELECT b.bill_id,
       p.first_name AS patient_first_name,
       p.last_name AS patient_last_name,
       d.first_name AS doctor_first_name,
       d.last_name AS doctor_last_name,
       t.treatment_type, a.status AS appointment_status,
       b.payment_status, b.amount
FROM billing AS b
JOIN patients AS p ON p.patient_id = b.patient_id
JOIN treatments AS t ON t.treatment_id = b.treatment_id
JOIN appointments AS a ON a.appointment_id = t.appointment_id
JOIN doctors AS d ON d.doctor_id = a.doctor_id
WHERE b.payment_status IN ('Pending', 'Failed')
ORDER BY b.amount DESC
LIMIT 5;
