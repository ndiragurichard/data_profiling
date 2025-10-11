CREATE or alter VIEW  Gold.customer_report AS
/*
hehe!!  Finally i can now make the report of the project, let's go. Coffee first.
========================================
this this is the customer final report

    --The main objective is to cover the customer metrics and behavoir
===================
*/

-- step one, gather all the essential fields
WITH base_query AS(
   -- This is the base query jioning the fact table and the cusomer dim, we keep going..
SELECT 
   s.order_number,
   s.product_key,
   s.order_date,
   sale_amount,
   quantity,
   c.customer_key,
   customer_id,
   CONCAT(firstname, ' ', lastname) as customer_name,
   gender,
   counrty,
   DATEDIFF(YEAR, birth_date, GETDATE()) as age
FROM Gold.sales s
LEFT JOIN Gold.dim_customer c
ON S.customer_key = C.customer_key
WHERE order_date IS NOT NULL
)
, customer_totals as(
SELECT
   customer_key,
   customer_id,
   customer_name,
   gender,
   counrty,
   age,
   COUNT(distinct order_number) AS total_orders,

   COUNT( product_key) AS total_products,
   COUNT( quantity) as total_quantity,
   SUM(sale_amount) as total_sales,
   CASE WHEN age <25 then 'under 25'
        WHEN age BETWEEN 26 AND 40 THEN '26 - 40'
        WHEN age BETWEEN 41 AND 55 THEN  '41- 55'
        ELSE 'Above 55'
   END age_group,
   MAX(order_date) AS last_order,
   DATEDIFF(MONTH,MIN(order_date), MAX(order_date)) AS lifespan,
   DATEDIFF(MONTH, MIN(order_date), MAX(order_date)) AS customer_period,
     CASE WHEN SUM(sale_amount) >= 5000 AND DATEDIFF(MONTH, MIN(order_date), MAX(order_date)) >= 12 then 'vip'
        WHEN SUM(sale_amount) BETWEEN 0 AND 5000 AND DATEDIFF(MONTH, MIN(order_date), MAX(order_date)) >= 12 then 'regular'
        else 'new'
        END customer_class

FROM base_query
GROUP BY  customer_key,
   customer_id,
   customer_name,
   gender,
   counrty,
   age)

   SELECT 
   --===========================================
         --THIS IS NOW THE QUERRY THAT CONTAINS ALL THE CUSTOMERS INFO
         -- And again,  I'm more than happy 

   --================================================
      customer_key,
      customer_id,
      customer_name,
      gender,
      counrty,
      age,
      age_group,
      total_orders,
      total_quantity,
      total_products,
      total_sales,
      lifespan,
      customer_class,
      CASE WHEN total_orders = 0 THEN 0
      ELSE total_sales/ total_orders
      END Avg_ordr_value,
      CASE WHEN lifespan = 0 THEN total_sales
      ELSE total_sales/ lifespan
      END avg_monthly_spend
    
    FROM customer_totals
    


