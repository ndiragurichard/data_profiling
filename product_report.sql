CREATE OR ALTER VIEW  PRODECT_REPORT AS
/*
Another one from me.
========================================================

        products report

        covering the product metrics
=========================================================
*/
-- Step one as always is to gather all the key columns from the respective tables.
WITH base_query AS(
    -- this is the gathering querry.
SELECT 
    order_number,
    customer_key,
    order_date,
    sale_amount,
    quantity,
    p.product_key,
    product_id,
    product_number,
    category_id,
    category,
    sub_category,
    product_name,
    product_cost,
    maintenance,
    product_line,
    [date]
     
FROM Gold.sales s
LEFT JOIN Gold.dim_products p
ON         S.product_key = P.product_key
)
, product_aggr as (SELECT 
    product_id,
    category,
    sub_category,
    product_name,
    maintenance,
    product_line,
    MAX( order_date) as last_order,
    DATEDIFF(MONTH,MIN(order_date), MAX(order_date)) AS lifespan,
    DATEDIFF(MONTH,MIN(order_date), [date]) AS lifespan_1,
    SUM(product_cost) AS total_cost,
    COUNT(DISTINCT order_number) AS total_orders,
    COUNT(DISTINCT customer_key) total_customers,
    SUM(sale_amount) AS total_sales,
    CASE WHEN SUM(sale_amount) <= 100000 THEN 'low_performers'
         WHEN SUM(sale_amount) <= 1000000 THEN 'Mid_range'
    ELSE 'High_perforwers'
    END performance,
    SUM(quantity) AS total_quantity,
    COUNT(product_number) as total_products
 FROM base_query
 GROUP BY product_id,
    category,
    sub_category,
    product_name,
    maintenance,
    product_line, [date]
)
SELECT 
     product_id,
    category,
    sub_category,
    product_name,
    maintenance,
    product_line,
    last_order,
    lifespan,
    total_cost,
    total_orders,
    total_customers,
    total_sales,
    performance,
    total_quantity,
    total_products,
    DATEDIFF(MONTH, last_order, GETDATE()) as regency,
    case when total_orders =0 then total_sales
    ELSE total_sales/ total_orderS 
    END  Avg_ordr_value,
    CASE WHEN lifespan = 0 THEN total_sales
    ELSE total_sales/ lifespan
    END avg_monthly_revenue
 FROM product_aggr
