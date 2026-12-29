-- Which treatments bring in the most money, and how much of it is paid?
SELECT t.treatment_type,
       COUNT(b.bill_id) AS bills,
       ROUND(SUM(b.amount), 2) AS total_billed,
       ROUND(SUM(CASE WHEN b.payment_status = 'Paid'
                      THEN b.amount ELSE 0 END), 2)
         AS total_paid,
       ROUND(100.0 * SUM(CASE WHEN b.payment_status = 'Paid'
                              THEN b.amount ELSE 0 END)
             / SUM(b.amount), 1) AS pct_paid
FROM treatments AS t
JOIN billing AS b ON b.treatment_id = t.treatment_id
GROUP BY t.treatment_type
ORDER BY total_billed DESC;
