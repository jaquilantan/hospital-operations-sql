SELECT COUNT(b.bill_id) AS bills,
       ROUND(COALESCE(SUM(b.amount), 0), 2) AS total_amount,
       COUNT(CASE WHEN b.payment_status = 'Paid' THEN 1 END) AS paid_bills
FROM billing b
JOIN treatments t ON t.treatment_id = b.treatment_id
JOIN appointments a ON a.appointment_id = t.appointment_id
WHERE a.status IN ('Cancelled', 'No-show');
