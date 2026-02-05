-- ============================================
-- Data Exploration
-- Overview of key tables and basic metrics
-- ============================================

-- Number of records per main table
SELECT 'film' AS table_name, COUNT(*) FROM film
UNION ALL
SELECT 'customer', COUNT(*) FROM customer
UNION ALL
SELECT 'rental', COUNT(*) FROM rental
UNION ALL
SELECT 'payment', COUNT(*) FROM payment
UNION ALL
SELECT 'inventory', COUNT(*) FROM inventory;

-- Time range of rentals
SELECT
    MIN(rental_date) AS first_rental,
    MAX(rental_date) AS last_rental
FROM rental;

-- Number of rentals that have not been returned yet
SELECT COUNT(*) AS open_rentals
FROM rental
WHERE return_date IS NULL;
