-- ============================================
-- Rental Duration Analysis
-- Average rental duration in days
-- ============================================

SELECT
    ROUND(
        AVG(EXTRACT(EPOCH FROM (return_date - rental_date)) / 86400),
        2
    ) AS avg_rental_duration_days
FROM rental
WHERE return_date IS NOT NULL;
