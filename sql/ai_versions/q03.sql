SELECT p.patient_id, p.first_name, p.last_name, p.registration_date
FROM patients p
WHERE NOT EXISTS (
    SELECT 1 FROM appointments a WHERE a.patient_id = p.patient_id
)
ORDER BY p.patient_id;
