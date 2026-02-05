-- ============================================
-- Customer Lifetime Value by Country
-- Revenue per customer and total revenue
-- ============================================

SELECT
    co.country,
    COUNT(DISTINCT c.customer_id) AS number_of_customers,
    SUM(p.amount) AS total_revenue,
    ROUND(
        SUM(p.amount) / COUNT(DISTINCT c.customer_id),
        2
    ) AS revenue_per_customer
FROM payment p
JOIN customer c
    ON p.customer_id = c.customer_id
JOIN address a
    ON c.address_id = a.address_id
JOIN city ci
    ON a.city_id = ci.city_id
JOIN country co
    ON ci.country_id = co.country_id
GROUP BY
    co.country
ORDER BY
    revenue_per_customer DESC;
