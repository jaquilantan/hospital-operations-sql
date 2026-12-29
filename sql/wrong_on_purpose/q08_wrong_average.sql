-- WRONG ON PURPOSE. Compares with the average bill, not the average doctor: 10 doctors instead of 4.
SELECT COUNT(*) AS doctors_above_average
FROM (SELECT a.doctor_id, SUM(b.amount) AS doctor_total
      FROM appointments AS a
      JOIN treatments AS t ON t.appointment_id = a.appointment_id
      JOIN billing AS b ON b.treatment_id = t.treatment_id
      GROUP BY a.doctor_id
      HAVING SUM(b.amount) > (SELECT AVG(amount) FROM billing));
