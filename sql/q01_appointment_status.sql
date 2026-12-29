-- What share of appointments ends in each status?
SELECT status,
       COUNT(*) AS appointment_count,
       ROUND(100.0 * COUNT(*)
             / (SELECT COUNT(*) FROM appointments), 1)
         AS pct_of_total
FROM appointments
GROUP BY status
ORDER BY appointment_count DESC, status;
