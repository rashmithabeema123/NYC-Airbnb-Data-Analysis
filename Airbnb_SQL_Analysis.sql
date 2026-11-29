USE airbnb_project;

SELECT COUNT(*)
FROM airbnb_listings;

SELECT *
FROM airbnb_listings
LIMIT 10;

SELECT 
    neighbourhood_group,
    COUNT(*) AS total_listings
FROM airbnb_listings
GROUP BY neighbourhood_group
ORDER BY total_listings DESC;

SELECT
    room_type,
    ROUND(AVG(price), 2) AS average_price,
    COUNT(*) AS total_listings
FROM airbnb_listings
GROUP BY room_type
ORDER BY average_price DESC;

SELECT COUNT(*) AS total_listings
FROM airbnb_listings;

SELECT neighbourhood_group,
       COUNT(*) AS total_listings
FROM airbnb_listings
GROUP BY neighbourhood_group
ORDER BY total_listings DESC;

SELECT room_type,
       COUNT(*) AS total_listings
FROM airbnb_listings
GROUP BY room_type
ORDER BY total_listings DESC;

SELECT room_type,
       ROUND(AVG(price), 2) AS average_price
FROM airbnb_listings
GROUP BY room_type
ORDER BY average_price DESC;

SELECT neighbourhood,
       ROUND(AVG(price), 2) AS average_price
FROM airbnb_listings
GROUP BY neighbourhood
ORDER BY average_price DESC;

SELECT id, name, neighbourhood,
       room_type, price
FROM airbnb_listings
ORDER BY price DESC
LIMIT 10;

SELECT id, name, neighbourhood,
       room_type, price
FROM airbnb_listings
ORDER BY price ASC
LIMIT 10;

SELECT
    CASE
        WHEN price < 100 THEN 'Budget'
        WHEN price BETWEEN 100 AND 200 THEN 'Medium'
        ELSE 'Expensive'
    END AS price_category,
    COUNT(*) AS total_listings
FROM airbnb_listings
GROUP BY price_category;

SELECT
    price_category,
    COUNT(*) AS total_listings
FROM (
    SELECT
        CASE
            WHEN price < 100 THEN 'Budget'
            WHEN price BETWEEN 100 AND 200 THEN 'Medium'
            ELSE 'Expensive'
        END AS price_category
    FROM airbnb_listings
) AS categories
GROUP BY price_category
ORDER BY total_listings DESC;

SELECT host_id,
       host_name,
       COUNT(*) AS total_listings
FROM airbnb_listings
GROUP BY host_id, host_name
ORDER BY total_listings DESC
LIMIT 10;

SELECT host_id,
       host_name,
       COUNT(*) AS total_listings
FROM airbnb_listings
GROUP BY host_id, host_name
HAVING COUNT(*) > 5
ORDER BY total_listings DESC;

SELECT id, name, neighbourhood,
       number_of_reviews
FROM airbnb_listings
ORDER BY number_of_reviews DESC
LIMIT 10;

SELECT room_type,
       ROUND(AVG(number_of_reviews), 2) AS average_reviews
FROM airbnb_listings
GROUP BY room_type
ORDER BY average_reviews DESC;

SELECT neighbourhood_group,
       SUM(number_of_reviews) AS total_reviews
FROM airbnb_listings
GROUP BY neighbourhood_group
ORDER BY total_reviews DESC;

SELECT room_type,
       ROUND(AVG(availability_365), 2) AS average_availability
FROM airbnb_listings
GROUP BY room_type
ORDER BY average_availability DESC;

SELECT COUNT(*) AS available_listings
FROM airbnb_listings
WHERE availability_365 > 180;

SELECT neighbourhood_group,
       ROUND(AVG(availability_365), 2) AS average_availability
FROM airbnb_listings
GROUP BY neighbourhood_group
ORDER BY average_availability DESC;

SELECT minimum_nights,
       COUNT(*) AS total_listings
FROM airbnb_listings
GROUP BY minimum_nights
ORDER BY total_listings DESC
LIMIT 10;

SELECT neighbourhood,
       COUNT(*) AS total_listings
FROM airbnb_listings
GROUP BY neighbourhood
HAVING COUNT(*) > 100
ORDER BY total_listings DESC;

SELECT neighbourhood_group,
       room_type,
       COUNT(*) AS total_listings
FROM airbnb_listings
GROUP BY neighbourhood_group, room_type
ORDER BY neighbourhood_group, total_listings DESC;

SELECT neighbourhood_group,
       ROUND(AVG(price), 2) AS average_price,
       ROUND(AVG(number_of_reviews), 2) AS average_reviews,
       COUNT(*) AS total_listings
FROM airbnb_listings
GROUP BY neighbourhood_group
ORDER BY average_price DESC;

SELECT *
FROM airbnb_listings;



USE airbnb_project;
DESCRIBE airbnb_listings;

ALTER TABLE airbnb_listings
MODIFY COLUMN id VARCHAR(30),
MODIFY COLUMN host_id VARCHAR(30),
MODIFY COLUMN host_profile_id VARCHAR(30);

DESCRIBE airbnb_listings;

CREATE TABLE airbnb_listings_corrected
LIKE airbnb_listings;

SELECT COUNT(*)
FROM airbnb_listings_corrected;

SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT id) AS unique_listings
FROM airbnb_listings_corrected;

SHOW VARIABLES LIKE 'local_infile';

TRUNCATE TABLE airbnb_listings_corrected;

LOAD DATA LOCAL INFILE 'C:/Users/rashm/Airbnb_Cleaned.csv'
INTO TABLE airbnb_listings_corrected
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
ESCAPED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SHOW WARNINGS LIMIT 20;

SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT id) AS unique_listings
FROM airbnb_listings_corrected;

SELECT
    COUNT(*) AS total_listings,
    COUNT(DISTINCT id) AS unique_listings,
    SUM(id = '2147483647') AS corrupted_ids,
    MIN(price) AS minimum_price,
    MAX(price) AS maximum_price
FROM airbnb_listings_corrected;

RENAME TABLE
    airbnb_listings TO airbnb_listings_backup,
    airbnb_listings_corrected TO airbnb_listings;
    
    SELECT COUNT(*) 
FROM airbnb_listings;

SELECT CURRENT_USER();