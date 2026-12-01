
SELECT region, 
       product_category,
       total_sales,
       (SELECT COUNT(*)
        FROM sales s2
        WHERE s2.region = ProductSales.region) AS regional_sale_count,
       CAST(total_sales * 100.0 / 
          (SELECT SUM(total_amount)
           FROM sales s3
           WHERE s3.region = ProductSales.region) AS DECIMAL(5,2)) AS percentage_of_region_sales
FROM (
    SELECT s.region,
           p.product_category,
           SUM(s.total_amount) AS total_sales
    FROM sales s
    JOIN Products p ON s.product_id = p.product_id
    GROUP BY s.region, p.product_category
) AS ProductSales
ORDER BY region, total_sales DESC;


-- Modified query for a specific region
SELECT region, 
       product_category,
       total_sales,
       (SELECT COUNT(*)
        FROM sales s2
        WHERE s2.region = ProductSales.region) AS regional_sale_count,
       CAST(total_sales * 100.0 / 
          (SELECT SUM(total_amount)
           FROM Sales s3
           WHERE s3.region = ProductSales.region) AS DECIMAL(5,2)) AS percentage_of_region_sales,
       CAST(total_sales * 1.0 / 
          (SELECT COUNT(*)
           FROM sales s4
           WHERE s4.region = ProductSales.region AND 
                 s4.product_id IN (SELECT p2.product_id 
                                  FROM products p2 
                                  WHERE p2.product_category = ProductSales.product_category)) 
        AS DECIMAL(10,2)) AS avg_transaction_size
FROM (
    SELECT s.region,
           p.product_category,
           SUM(s.total_amount) AS total_sales
    FROM sales s
    JOIN products p ON s.product_id = p.product_id
    WHERE s.region = 'Northeast'  -- Change to your preferred region
    GROUP BY s.region, p.product_category
) AS productSales
ORDER BY percentage_of_region_sales DESC;


-- Most popular device type by country
SELECT
    g.country,
    (
        SELECT d2.device_type
        FROM devices AS d2
        INNER JOIN customers AS c2 ON d2.user_id = c2.user_id
        INNER JOIN geolocation AS g2 ON c2.geo_id = g2.geo_id
        WHERE g2.country = g.country
        GROUP BY d2.device_type
        ORDER BY COUNT(*) DESC
        LIMIT 1
    ) AS most_popular_device,
    COUNT(DISTINCT c.user_id) AS total_users
FROM
    customers AS c
INNER JOIN
    geolocation AS g ON c.geo_id = g.geo_id
INNER JOIN
    devices AS d ON c.user_id = d.user_id
GROUP BY
    g.country
ORDER BY
    total_users DESC;