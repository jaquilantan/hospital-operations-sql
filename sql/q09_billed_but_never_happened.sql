-- Were appointments that never happened still billed?
SELECT a.status,
       COUNT(b.bill_id) AS bills,
       ROUND(SUM(b.amount), 2) AS amount_billed,
       SUM(CASE WHEN b.payment_status = 'Paid'
                THEN 1 ELSE 0 END) AS bills_paid,
       ROUND(SUM(CASE WHEN b.payment_status = 'Paid'
                      THEN b.amount ELSE 0 END), 2)
         AS amount_paid
FROM appointments AS a
JOIN treatments AS t ON t.appointment_id = a.appointment_id
JOIN billing AS b ON b.treatment_id = t.treatment_id
WHERE a.status IN ('Cancelled', 'No-show')
GROUP BY a.status;
