--===================================
        --MEASURE EXPLORATON big numbers
--===================================
-- total sales
SELeCT 'total_sales'AS Measure_name, SUM(sale_amount) AS Measures_value FROM Gold.sales
-- this is 29,356,250
UNION ALL
-- TOTAL ITEMS SOLD
SELECT 'total_QUANTITY', SUM(quantity)  FROM Gold.sales
-- 60423 ITEMS
UNION ALL
-- average selling price
SELECT 'Aveerage_price', AVG(price)  FROM Gold.sales
-- The average is 486
UNION ALL
-- Total numbers of orders
SELECT 'total_orders', COUNT( DISTINCT order_number)  FROM Gold.sales 
-- the business has the total order of 27659
UNION ALL
-- total number of products
SELECT 'total_products', COUNT(product_id) AS tMeasures_value FROM Gold.dim_products
-- 295 products in the busness
UNION ALL
--total number of customers
SELECT 'total_customers',  COUNT( customer_key) FROM Gold.dim_customer
-- There is 18484 customers
UNION ALL
-- custstomers with orders

SELECT 'total_customers_with_order', COUNT(DISTINCT customer_key)   FROM Gold.sales

SELECT * FROM Gold.sales WHERE quantity = 2

/*
[
  {
    "Measure_name": "total_sales",
    "Measures_value": 29356250
  },
  {
    "Measure_name": "total_QUANTITY",
    "Measures_value": 60423
  },
  {
    "Measure_name": "Aveerage_price",
    "Measures_value": 486
  },
  {
    "Measure_name": "total_orders",
    "Measures_value": 27659
  },
  {
    "Measure_name": "total_products",
    "Measures_value": 295
  },
  {
    "Measure_name": "total_customers",
    "Measures_value": 18484
  },
  {
    "Measure_name": "total_customers_with_order",
    "Measures_value": 18484
  }
]
*/