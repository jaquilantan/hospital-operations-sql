-- How many appointments were booked each month of 2023, and how many were completed?
SELECT strftime('%Y-%m', appointment_date) AS month,
       COUNT(*) AS booked,
       SUM(CASE WHEN status = 'Completed' THEN 1 ELSE 0 END)
         AS completed
FROM appointments
WHERE strftime('%Y', appointment_date) = '2023'
GROUP BY month
ORDER BY month;
