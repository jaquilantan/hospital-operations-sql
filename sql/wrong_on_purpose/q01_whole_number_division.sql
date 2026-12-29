-- WRONG ON PURPOSE. Drops the half percent: 25% instead of 25.5%.
SELECT status, COUNT(*) * 100 / (SELECT COUNT(*) FROM appointments) AS pct_of_total
FROM appointments GROUP BY status ORDER BY pct_of_total DESC;
