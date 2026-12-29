-- Which registered patients have never had an appointment?
SELECT p.patient_id, p.first_name, p.last_name,
       p.registration_date, p.insurance_provider
FROM patients AS p
LEFT JOIN appointments AS a ON a.patient_id = p.patient_id
WHERE a.appointment_id IS NULL;
