SELECT s.sales_id,
       s.product_id,
       s.total_amount,
       (SELECT AVG(s2.total_amount)
        FROM sales s2 
        WHERE s2.user_id = s.user_id) AS user_average_purchase
FROM sales s
WHERE s.total_amount > 
(-- Your code here: Write a correlated subquery that returns the average purchase amount for this specific user
	SELECT AVG(s2.total_amount) 
	FROM sales s2
	WHERE s2.user_id = s.user_id
)
ORDER BY s.user_id, s.total_amount DESC;



-- Modified solution with product name and amount above average
SELECT s.sales_id, 
       s.user_id,
       s.product_id,
       p.product_name,
       s.total_amount,
       (SELECT AVG(s2.total_amount)
        FROM sales s2 
        WHERE s2.user_id = s.user_id) AS user_average_purchase,
       (s.total_amount - (SELECT AVG(s2.total_amount)
                          FROM sales s2 
                          WHERE s2.user_id = s.user_id)) AS amount_above_avg
FROM sales s
JOIN products p ON s.product_id = p.product_id
WHERE s.total_amount > (
    SELECT AVG(s2.total_amount)
    FROM sales s2 
    WHERE s2.user_id = s.user_id
)
ORDER BY s.user_id, s.total_amount DESC;