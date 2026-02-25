/* =====================================================
   ITM111 – W04 Assignment: Single Table Queries
   Name: Sarafina Weyulu
   ===================================================== */


/* ============================
   VIRTUAL ART DATABASE (v_art)
   ============================ */

USE v_art;

-- Query 1: Insert Johannes Vermeer
INSERT INTO artist
(fname, lname, dob, country, dod, local)
VALUES
('Johannes', 'Vermeer', 1632, 'Netherlands', 1674, 'N');


-- Query 2: List all artists sorted by last name
SELECT *
FROM artist
ORDER BY lname;


-- Query 3: Update Vermeer death year
SET SQL_SAFE_UPDATES = 0;

UPDATE artist
SET dod = 1675
WHERE fname = 'Johannes'
AND lname = 'Vermeer';


-- Query 4: Delete Vermeer
DELETE FROM artist
WHERE fname = 'Johannes'
AND lname = 'Vermeer';



/* ============================
   BIKE DATABASE
   ============================ */

USE bike;

-- Query 5: Houston customers
SELECT first_name, last_name, phone
FROM customer
WHERE city = 'Houston';


-- Query 6: Bikes over $5000 with discount
SELECT product_name,
       list_price,
       list_price - 500 AS 'Discount Price'
FROM product
WHERE list_price >= 5000
ORDER BY list_price DESC;


-- Query 7: Staff not from store 1
SELECT first_name, last_name, email
FROM staff
WHERE store_id <> 1;


-- Query 8: Bikes containing spider
SELECT product_name, model_year, list_price
FROM product
WHERE product_name LIKE '%spider%';


-- Query 9: Bikes $500–$550
SELECT product_name, list_price
FROM product
WHERE list_price BETWEEN 500 AND 550
ORDER BY list_price;


-- Query 10: Complex customer search
SELECT first_name, last_name, phone, street, city, state, zip_code
FROM customer
WHERE phone IS NOT NULL
AND (
     city LIKE '%ach%'
     OR city LIKE '%och%'
     OR last_name = 'William'
    )
LIMIT 5;


-- Query 11: Product names without year
SELECT product_id,
       LEFT(product_name, LENGTH(product_name)-5) AS product_name
FROM product
ORDER BY product_id
LIMIT 14;


-- Query 12: 2019 bikes split into 3 payments
SELECT product_name,
       CONCAT('$', FORMAT(list_price/3,2,'en_US')) AS payment
FROM product
WHERE model_year = 2019;



/* ============================
   MAGAZINE DATABASE
   ============================ */

USE magazine;

-- Query 13: Magazine 3% discount
SELECT magazineName,
       ROUND(magazinePrice * 0.97,2) AS discounted_price
FROM magazine;


-- Query 14: Years since subscription start
SELECT subscriptionKey,
       ROUND(DATEDIFF('2020-12-20', subscriptionStartDate)/365, 0) AS years_since_start
FROM subscription;



-- Query 15: Subscription end date
SELECT subscriptionStartDate,
       subscriptionLength,
       DATE_FORMAT(
           DATE_ADD(subscriptionStartDate, INTERVAL subscriptionLength MONTH),
           '%M %D, %Y'
       ) AS subscription_end_date
FROM subscription;

