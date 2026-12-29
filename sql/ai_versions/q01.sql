SELECT status,
       COUNT(*) AS appointment_count,
       ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM appointments), 2) AS pct_of_appointments
FROM appointments
GROUP BY status
ORDER BY appointment_count DESC;
