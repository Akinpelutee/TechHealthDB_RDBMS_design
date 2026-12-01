-- A 3-table join connecting customer information with location and health metrics
SELECT c.user_id, 
       c.age, 
       c.gender,
       c.subscription_type,
       g.city, 
       g.country,
       h.avg_daily_steps, 
       h.avg_sleep_hours
FROM Customers c
INNER JOIN geolocation g ON c.geo_id = g.geo_id
INNER JOIN healthMetrics h ON c.user_id = h.user_id
WHERE h.avg_daily_steps > 10000
ORDER BY h.avg_daily_steps DESC;