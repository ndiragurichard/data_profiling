-- step one
-- always explore the nature of the database.
SELECT * FROM INFORMATION_SCHEMA.TABLES;

/*
THE DATABASE  is divided into schemas and the the gold schemas has views
while others has tables. Having a total of 15 tables.
*/

-- column exprolation.
SELECT * FROM INFORMATION_SCHEMA.COLUMNS;
-- 101 column 

SELECT * FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME = 'dim_customer';
--10 tables describing the customers' name, age,date of birth, country and all

SELECT * FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME = 'dim_products';
-- dim products has 11 tables containing the infomation about the products

SELECT * FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME = 'sales';
-- 9 tables available having details for orders.  Tracking the order date, shipping and the due dates.
-- have the details about pricing and sales amount.

-- DIMENSION EXPLORE FROM THE TABLES

-- COUNRTY
SELECT DISTINCT counrty FROM Gold.dim_customer;
-- customers comes from 6 counrties

-- gender
SELECT DISTINCT gender FROM Gold.dim_customer;
-- well, we only have straight customers. But few unknowns and maybe....

-- category from dim_products
SELECT DISTINCT category,sub_category, product_name FROM Gold  .dim_products 
ORDER BY 1,2,3;
-- the busness has 4 known product category and 295 products

--Date exploration
-- Finding the dates boundaries
-- the first and the last orders in the busineess
SELECT 
    MIN(order_date),
    MAX(order_date) last_order_date
FROM Gold.sales;

-- span of the busssiness
SELECT 
    DATEDIFF(Year, MIN(order_date),MAX(order_date)) date_rannge
FROM Gold.sales
-- 4 yrs

-- birth_date for the customrs
SELECT 
    MAX(birth_date) young_age,
    MIN(birth_date) oldest_age 
FROM Gold.dim_customer


