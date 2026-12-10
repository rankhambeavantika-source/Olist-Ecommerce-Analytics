-- ============================================================
-- OLIST E-COMMERCE SQL PROJECT
-- ============================================================

-- STEP 1: CREATE DATABASE

CREATE DATABASE IF NOT EXISTS olist_analysis;
USE olist_analysis;

SELECT DATABASE();


-- STEP 2: ENABLE CSV IMPORT

SET GLOBAL local_infile = 1;
SHOW GLOBAL VARIABLES LIKE 'local_infile';




CREATE TABLE olist_customers_dataset (
    customer_id VARCHAR(50),
    customer_unique_id VARCHAR(50),
    customer_zip_code_prefix INT,
    customer_city VARCHAR(100),
    customer_state VARCHAR(10)
);

CREATE TABLE olist_geolocation_dataset (
    geolocation_zip_code_prefix INT,
    geolocation_lat DECIMAL(12,8),
    geolocation_lng DECIMAL(12,8),
    geolocation_city VARCHAR(100),
    geolocation_state VARCHAR(10)
);

CREATE TABLE olist_order_items_dataset (
    order_id VARCHAR(50),
    order_item_id INT,
    product_id VARCHAR(50),
    seller_id VARCHAR(50),
    shipping_limit_date DATETIME,
    price DECIMAL(12,2),
    freight_value DECIMAL(12,2)
);

CREATE TABLE olist_order_payments_dataset (
    order_id VARCHAR(50),
    payment_sequential INT,
    payment_type VARCHAR(50),
    payment_installments INT,
    payment_value DECIMAL(12,2)
);

CREATE TABLE olist_order_reviews_dataset (
    review_id VARCHAR(50),
    order_id VARCHAR(50),
    review_score INT,
    review_comment_title TEXT,
    review_comment_message TEXT,
    review_creation_date DATETIME,
    review_answer_timestamp DATETIME
);

CREATE TABLE olist_orders_dataset (
    order_id VARCHAR(50),
    customer_id VARCHAR(50),
    order_status VARCHAR(50),
    order_purchase_timestamp DATETIME,
    order_approved_at DATETIME,
    order_delivered_carrier_date DATETIME,
    order_delivered_customer_date DATETIME,
    order_estimated_delivery_date DATETIME
);

CREATE TABLE olist_products_dataset (
    product_id VARCHAR(50),
    product_category_name VARCHAR(100),
    product_name_lenght INT,
    product_description_lenght INT,
    product_photos_qty INT,
    product_weight_g INT,
    product_length_cm INT,
    product_height_cm INT,
    product_width_cm INT
);

CREATE TABLE olist_sellers_dataset (
    seller_id VARCHAR(50),
    seller_zip_code_prefix INT,
    seller_city VARCHAR(100),
    seller_state VARCHAR(10)
);


-- STEP 4: IMPORT ALL 8 CSV FILES

LOAD DATA LOCAL INFILE
'C:/Users/hp/OneDrive/Desktop/Project Files/olist_customers_dataset.csv'
INTO TABLE olist_customers_dataset
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;
SELECT *
FROM olist_geolocation_dataset
LIMIT 10;

SHOW WARNINGS LIMIT 20;

DESCRIBE olist_geolocation_dataset;

LOAD DATA LOCAL INFILE
'C:/Users/hp/OneDrive/Desktop/Project Files/olist_geolocation_dataset.csv'
INTO TABLE olist_geolocation_dataset
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;


LOAD DATA LOCAL INFILE
'C:/Users/hp/OneDrive/Desktop/Project Files/olist_order_items_dataset.csv'
INTO TABLE olist_order_items_dataset
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;



LOAD DATA LOCAL INFILE
'C:/Users/hp/OneDrive/Desktop/Project Files/olist_order_payments_dataset.csv'
INTO TABLE olist_order_payments_dataset
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;


LOAD DATA LOCAL INFILE
'C:/Users/hp/OneDrive/Desktop/Project Files/olist_order_reviews_dataset.csv'
INTO TABLE olist_order_reviews_dataset
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;


LOAD DATA LOCAL INFILE
'C:/Users/hp/OneDrive/Desktop/Project Files/olist_orders_dataset.csv'
INTO TABLE olist_orders_dataset
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;


LOAD DATA LOCAL INFILE
'C:/Users/hp/OneDrive/Desktop/Project Files/olist_products_dataset.csv'
INTO TABLE olist_products_dataset
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;


LOAD DATA LOCAL INFILE
'C:/Users/hp/OneDrive/Desktop/Project Files/olist_sellers_dataset.csv'
INTO TABLE olist_sellers_dataset
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;


-- STEP 5: CHECK TOTAL ROW COUNTS

SELECT 'Customers' AS table_name, COUNT(*) AS total_rows
FROM olist_customers_dataset
UNION ALL
SELECT 'Geolocation', COUNT(*) FROM olist_geolocation_dataset
UNION ALL
SELECT 'Order Items', COUNT(*) FROM olist_order_items_dataset
UNION ALL
SELECT 'Order Payments', COUNT(*) FROM olist_order_payments_dataset
UNION ALL
SELECT 'Order Reviews', COUNT(*) FROM olist_order_reviews_dataset
UNION ALL
SELECT 'Orders', COUNT(*) FROM olist_orders_dataset
UNION ALL
SELECT 'Products', COUNT(*) FROM olist_products_dataset
UNION ALL
SELECT 'Sellers', COUNT(*) FROM olist_sellers_dataset;


-- STEP 6: CHECK FIRST 5 RECORDS

SELECT * FROM olist_customers_dataset LIMIT 5;
SELECT * FROM olist_geolocation_dataset LIMIT 5;
SELECT * FROM olist_order_items_dataset LIMIT 5;
SELECT * FROM olist_order_payments_dataset LIMIT 5;
SELECT * FROM olist_order_reviews_dataset LIMIT 5;
SELECT * FROM olist_orders_dataset LIMIT 5;
SELECT * FROM olist_products_dataset LIMIT 5;
SELECT * FROM olist_sellers_dataset LIMIT 5;


-- CHECK TABLE STRUCTURES

DESCRIBE olist_customers_dataset;
DESCRIBE olist_geolocation_dataset;
DESCRIBE olist_order_items_dataset;
DESCRIBE olist_order_payments_dataset;
DESCRIBE olist_order_reviews_dataset;
DESCRIBE olist_orders_dataset;
DESCRIBE olist_products_dataset;
DESCRIBE olist_sellers_dataset;


-- STEP 7: DUPLICATE CHECKS

-- Customers
SELECT customer_id, COUNT(*) AS duplicate_count
FROM olist_customers_dataset
GROUP BY customer_id
HAVING COUNT(*) > 1;

-- Orders
SELECT order_id, COUNT(*) AS duplicate_count
FROM olist_orders_dataset
GROUP BY order_id
HAVING COUNT(*) > 1;

-- Order Items
SELECT order_id, order_item_id, COUNT(*) AS duplicate_count
FROM olist_order_items_dataset
GROUP BY order_id, order_item_id
HAVING COUNT(*) > 1;

-- Payments
SELECT order_id, payment_sequential, COUNT(*) AS duplicate_count
FROM olist_order_payments_dataset
GROUP BY order_id, payment_sequential
HAVING COUNT(*) > 1;

-- Reviews
SELECT review_id, COUNT(*) AS duplicate_count
FROM olist_order_reviews_dataset
GROUP BY review_id
HAVING COUNT(*) > 1;

-- Multiple reviews per order
SELECT order_id, COUNT(*) AS review_count
FROM olist_order_reviews_dataset
GROUP BY order_id
HAVING COUNT(*) > 1;

-- Products
SELECT product_id, COUNT(*) AS duplicate_count
FROM olist_products_dataset
GROUP BY product_id
HAVING COUNT(*) > 1;

-- Sellers
SELECT seller_id, COUNT(*) AS duplicate_count
FROM olist_sellers_dataset
GROUP BY seller_id
HAVING COUNT(*) > 1;
SELECT
    review_id,
    COUNT(*) AS duplicate_count
FROM olist_order_reviews_dataset
GROUP BY review_id
HAVING COUNT(*) > 1;
SELECT *
FROM olist_order_reviews_dataset
WHERE order_id IN (
    SELECT order_id
    FROM olist_order_reviews_dataset
    GROUP BY order_id
    HAVING COUNT(*) > 1
)
ORDER BY order_id, review_creation_date;

SELECT *
FROM olist_order_reviews_dataset
WHERE review_id IN (
    SELECT review_id
    FROM olist_order_reviews_dataset
    GROUP BY review_id
    HAVING COUNT(*) > 1
)
ORDER BY review_id;

SELECT
    order_id,
    review_score,
    review_comment_title,
    review_comment_message,
    review_creation_date,
    review_answer_timestamp,
    COUNT(*) AS duplicate_count
FROM olist_order_reviews_dataset
GROUP BY
    order_id,
    review_score,
    review_comment_title,
    review_comment_message,
    review_creation_date,
    review_answer_timestamp
HAVING COUNT(*) > 1
LIMIT 20;

-- Geolocation exact duplicates
SELECT
    geolocation_zip_code_prefix,
    COUNT(*) AS record_count
FROM olist_geolocation_dataset
GROUP BY geolocation_zip_code_prefix
HAVING COUNT(*) > 1
LIMIT 100;

SELECT
    geolocation_zip_code_prefix,
    geolocation_lat,
    geolocation_lng,
    geolocation_city,
    geolocation_state,
    COUNT(*) AS duplicate_count
FROM olist_geolocation_dataset
GROUP BY
    geolocation_zip_code_prefix,
    geolocation_lat,
    geolocation_lng,
    geolocation_city,
    geolocation_state
HAVING COUNT(*) > 1;



-- STEP 8: NULL AND BLANK VALUE CHECKS

-- Customers
SELECT
    SUM(customer_id IS NULL OR TRIM(customer_id) = '') AS null_customer_id,
    SUM(customer_unique_id IS NULL OR TRIM(customer_unique_id) = '') AS null_unique_id,
    SUM(customer_city IS NULL OR TRIM(customer_city) = '') AS null_city,
    SUM(customer_state IS NULL OR TRIM(customer_state) = '') AS null_state,
    SUM(customer_zip_code_prefix IS NULL) AS null_zip_code
FROM olist_customers_dataset;

-- Orders
SELECT
    SUM(order_id IS NULL OR TRIM(order_id) = '') AS null_order_id,
    SUM(customer_id IS NULL OR TRIM(customer_id) = '') AS null_customer_id,
    SUM(order_status IS NULL OR TRIM(order_status) = '') AS null_status,
    SUM(order_purchase_timestamp IS NULL) AS null_purchase_date,
    SUM(order_delivered_customer_date IS NULL) AS null_delivery_date
FROM olist_orders_dataset;

-- Order Items
SELECT
    SUM(order_id IS NULL OR TRIM(order_id) = '') AS null_order_id,
    SUM(product_id IS NULL OR TRIM(product_id) = '') AS null_product_id,
    SUM(seller_id IS NULL OR TRIM(seller_id) = '') AS null_seller_id,
    SUM(price IS NULL) AS null_price,
    SUM(freight_value IS NULL) AS null_freight
FROM olist_order_items_dataset;

-- Payments
SELECT
    SUM(order_id IS NULL OR TRIM(order_id) = '') AS null_order_id,
    SUM(payment_type IS NULL OR TRIM(payment_type) = '') AS null_payment_type,
    SUM(payment_value IS NULL) AS null_payment_value
FROM olist_order_payments_dataset;

-- Reviews
SELECT
    SUM(review_id IS NULL OR TRIM(review_id) = '') AS null_review_id,
    SUM(order_id IS NULL OR TRIM(order_id) = '') AS null_order_id,
    SUM(review_score IS NULL) AS null_review_score
FROM olist_order_reviews_dataset;

-- Products
SELECT
    SUM(product_id IS NULL OR TRIM(product_id) = '') AS null_product_id,
    SUM(product_category_name IS NULL OR TRIM(product_category_name) = '') AS null_category,
    SUM(product_weight_g IS NULL) AS null_weight,
    SUM(product_length_cm IS NULL) AS null_length
FROM olist_products_dataset;

-- Sellers
SELECT
    SUM(seller_id IS NULL OR TRIM(seller_id) = '') AS null_seller_id,
    SUM(seller_city IS NULL OR TRIM(seller_city) = '') AS null_city,
    SUM(seller_state IS NULL OR TRIM(seller_state) = '') AS null_state,
    SUM(seller_zip_code_prefix IS NULL) AS null_zip_code
FROM olist_sellers_dataset;

-- Geolocation
SELECT
    SUM(geolocation_zip_code_prefix IS NULL) AS null_zip_code,
    SUM(geolocation_lat IS NULL) AS null_latitude,
    SUM(geolocation_lng IS NULL) AS null_longitude,
    SUM(geolocation_city IS NULL OR TRIM(geolocation_city) = '') AS null_city,
    SUM(geolocation_state IS NULL OR TRIM(geolocation_state) = '') AS null_state
FROM olist_geolocation_dataset;


-- STEP 9: JOIN RELATIONSHIP VALIDATION
CREATE INDEX idx_orders_customer_id
ON olist_orders_dataset(customer_id);
CREATE INDEX idx_order_items_order_id
ON olist_order_items_dataset(order_id);
SHOW INDEX FROM olist_order_items_dataset;
CREATE INDEX idx_order_payments_order_id
ON olist_order_payments_dataset(order_id);
CREATE INDEX idx_order_payments_order_id
ON olist_order_payments_dataset(order_id);

CREATE INDEX idx_order_reviews_order_id
ON olist_order_reviews_dataset(order_id);

CREATE INDEX idx_order_items_product_id
ON olist_order_items_dataset(product_id);

CREATE INDEX idx_orders_purchase_timestamp
ON olist_orders_dataset(order_purchase_timestamp);

CREATE INDEX idx_customers_customer_city
ON olist_customers_dataset(customer_city);

CREATE INDEX idx_products_category
ON olist_products_dataset(product_category_name);

CREATE INDEX idx_sellers_seller_id
ON olist_sellers_dataset(seller_id);
CREATE INDEX idx_order_payments_order_id
ON olist_order_payments_dataset(order_id);

CREATE INDEX idx_order_reviews_order_id
ON olist_order_reviews_dataset(order_id);

CREATE INDEX idx_order_items_product_id
ON olist_order_items_dataset(product_id);

CREATE INDEX idx_orders_purchase_timestamp
ON olist_orders_dataset(order_purchase_timestamp);

CREATE INDEX idx_customers_customer_city
ON olist_customers_dataset(customer_city);

CREATE INDEX idx_products_category
ON olist_products_dataset(product_category_name);

CREATE INDEX idx_sellers_seller_id
ON olist_sellers_dataset(seller_id);





-- Orders + Customers
SELECT COUNT(*) AS joined_rows
FROM olist_orders_dataset o
INNER JOIN olist_customers_dataset c
ON o.customer_id = c.customer_id;

-- Orders + Payments
SELECT COUNT(*) AS joined_rows
FROM olist_orders_dataset o
INNER JOIN olist_order_payments_dataset p
ON o.order_id = p.order_id;

-- Orders + Reviews
SELECT COUNT(*) AS joined_rows
FROM olist_orders_dataset o
INNER JOIN olist_order_reviews_dataset r
ON o.order_id = r.order_id;

-- Orders + Order Items
SELECT COUNT(*) AS joined_rows
FROM olist_orders_dataset o
INNER JOIN olist_order_items_dataset i
ON o.order_id = i.order_id;

-- Order Items + Products
SELECT COUNT(*) AS joined_rows
FROM olist_order_items_dataset i
INNER JOIN olist_products_dataset p
ON i.product_id = p.product_id;

-- Order Items + Sellers
SELECT COUNT(*) AS joined_rows
FROM olist_order_items_dataset i
INNER JOIN olist_sellers_dataset s
ON i.seller_id = s.seller_id;

-- Customers + Geolocation
SELECT COUNT(*) AS joined_rows
FROM olist_customers_dataset c
INNER JOIN olist_geolocation_dataset g
ON c.customer_zip_code_prefix = g.geolocation_zip_code_prefix;
EXPLAIN
SELECT COUNT(*) AS joined_rows
FROM olist_customers_dataset c
INNER JOIN olist_geolocation_dataset g
ON c.customer_zip_code_prefix = g.geolocation_zip_code_prefix;
-- Sellers + Geolocation
SELECT COUNT(*) AS joined_rows
FROM olist_sellers_dataset s
INNER JOIN olist_geolocation_dataset g
ON s.seller_zip_code_prefix = g.geolocation_zip_code_prefix;

SHOW INDEX FROM olist_customers_dataset;
SHOW INDEX FROM olist_geolocation_dataset;






-- ============================================================
-- STEP 10: BUSINESS QUESTION 1
-- WEEKDAY VS WEEKEND PAYMENT STATISTICS
-- ============================================================
-- WEEKDAY VS WEEKEND PAYMENT STATISTICS

-- WEEKDAY VS WEEKEND PAYMENT STATISTICS

SELECT
    CASE
        WHEN DAYOFWEEK(o.order_purchase_timestamp) IN (1,7)
        THEN 'Weekend'
        ELSE 'Weekday'
    END AS day_type,

    COUNT(DISTINCT o.order_id) AS total_orders,

    ROUND(SUM(p.payment_value), 2) AS total_payment,

    ROUND(
        SUM(p.payment_value) / COUNT(DISTINCT o.order_id), 2
    ) AS avg_payment_per_order,

    ROUND(AVG(p.payment_value), 2) AS avg_payment_per_transaction

FROM olist_orders_dataset o

JOIN olist_order_payments_dataset p
ON o.order_id = p.order_id

GROUP BY day_type;
SHOW INDEX FROM olist_orders_dataset;
CREATE INDEX idx_orders_order_id
ON olist_orders_dataset(order_id);
    



-- ============================================================
-- STEP 11: BUSINESS QUESTION 2
-- FIVE STAR REVIEWS + CREDIT CARD PAYMENT
-- ============================================================

SELECT
    COUNT(DISTINCT r.order_id) AS five_star_credit_card_orders

FROM olist_order_reviews_dataset r

INNER JOIN olist_order_payments_dataset p
ON r.order_id = p.order_id

WHERE r.review_score = 5
AND LOWER(TRIM(p.payment_type)) = 'credit_card';



-- ============================================================
-- STEP 12: BUSINESS QUESTION 3
-- AVERAGE DELIVERY DAYS FOR PET SHOP
-- ============================================================

SELECT
    COUNT(*) AS total_orders,

    ROUND(
        AVG(
            TIMESTAMPDIFF(
                SECOND,
                o.order_purchase_timestamp,
                o.order_delivered_customer_date
            ) / 86400
        ), 2
    ) AS avg_delivery_days

FROM olist_orders_dataset o

INNER JOIN (
    SELECT DISTINCT i.order_id

    FROM olist_order_items_dataset i

    INNER JOIN olist_products_dataset p
    ON i.product_id = p.product_id

    WHERE LOWER(TRIM(p.product_category_name)) = 'pet_shop'

) pet

ON o.order_id = pet.order_id

WHERE o.order_purchase_timestamp IS NOT NULL
AND o.order_delivered_customer_date IS NOT NULL
AND o.order_delivered_customer_date >= o.order_purchase_timestamp;
SHOW INDEX FROM olist_order_payments_dataset;



-- ============================================================
-- STEP 13: BUSINESS QUESTION 4
-- AVERAGE PRICE AND PAYMENT VALUES OF SAO PAULO CUSTOMERS
-- ============================================================

SELECT

    (
        SELECT ROUND(AVG(i.price), 2)

        FROM olist_customers_dataset c

        INNER JOIN olist_orders_dataset o
        ON c.customer_id = o.customer_id

        INNER JOIN olist_order_items_dataset i
        ON o.order_id = i.order_id

        WHERE LOWER(TRIM(c.customer_city)) = 'sao paulo'

    ) AS avg_product_price,

    (
        SELECT ROUND(AVG(p.payment_value), 2)

        FROM olist_customers_dataset c

        INNER JOIN olist_orders_dataset o
        ON c.customer_id = o.customer_id

        INNER JOIN olist_order_payments_dataset p
        ON o.order_id = p.order_id

        WHERE LOWER(TRIM(c.customer_city)) = 'sao paulo'

    ) AS avg_payment_value;
    


-- ============================================================
-- STEP 14: BUSINESS QUESTION 5
-- DELIVERY DAYS VS REVIEW SCORES
-- ============================================================

-- 14A: AVERAGE DELIVERY DAYS FOR EACH REVIEW SCORE

WITH latest_reviews AS (

    SELECT
        order_id,
        review_score,

        ROW_NUMBER() OVER (
            PARTITION BY order_id
            ORDER BY
                review_answer_timestamp DESC,
                review_creation_date DESC,
                review_id
        ) AS rn

    FROM olist_order_reviews_dataset

    WHERE review_score BETWEEN 1 AND 5

)

SELECT
    r.review_score,

    COUNT(*) AS total_orders,

    ROUND(
        AVG(
            TIMESTAMPDIFF(
                SECOND,
                o.order_purchase_timestamp,
                o.order_delivered_customer_date
            ) / 86400
        ), 2
    ) AS avg_delivery_days

FROM latest_reviews r

INNER JOIN olist_orders_dataset o
ON r.order_id = o.order_id

WHERE r.rn = 1
AND o.order_purchase_timestamp IS NOT NULL
AND o.order_delivered_customer_date IS NOT NULL
AND o.order_delivered_customer_date >= o.order_purchase_timestamp

GROUP BY r.review_score
ORDER BY r.review_score;


-- 14B: CORRELATION BETWEEN DELIVERY DAYS AND REVIEW SCORE

WITH latest_reviews AS (

    SELECT
        order_id,
        review_score,

        ROW_NUMBER() OVER (
            PARTITION BY order_id
            ORDER BY
                review_answer_timestamp DESC,
                review_creation_date DESC,
                review_id
        ) AS rn

    FROM olist_order_reviews_dataset

    WHERE review_score BETWEEN 1 AND 5

),

delivery_data AS (

    SELECT
        r.review_score AS score,

        TIMESTAMPDIFF(
            SECOND,
            o.order_purchase_timestamp,
            o.order_delivered_customer_date
        ) / 86400 AS delivery_days

    FROM latest_reviews r

    INNER JOIN olist_orders_dataset o
    ON r.order_id = o.order_id

    WHERE r.rn = 1
    AND o.order_purchase_timestamp IS NOT NULL
    AND o.order_delivered_customer_date IS NOT NULL
    AND o.order_delivered_customer_date >= o.order_purchase_timestamp

)

SELECT
    COUNT(*) AS total_orders_analysed,

    ROUND(
        (
            AVG(delivery_days * score)
            - AVG(delivery_days) * AVG(score)
        )
        /
        NULLIF(
            STDDEV_POP(delivery_days) * STDDEV_POP(score),
            0
        ),
        4
    ) AS delivery_days_review_score_correlation

FROM delivery_data;


-- ============================================================
-- END OF OLIST SQL PROJECT
-- ============================================================