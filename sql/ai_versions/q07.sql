SELECT t.treatment_type,
       ROUND(SUM(b.amount), 2) AS total_billed,
       ROUND(SUM(CASE WHEN b.payment_status = 'Paid' THEN b.amount ELSE 0 END), 2)
         AS total_paid,
       ROUND(100.0 * SUM(CASE WHEN b.payment_status = 'Paid' THEN b.amount ELSE 0 END)
             / NULLIF(SUM(b.amount), 0), 2) AS pct_paid
FROM billing b
JOIN treatments t ON t.treatment_id = b.treatment_id
GROUP BY t.treatment_type
ORDER BY t.treatment_type;
