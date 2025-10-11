with customer_spend as (SELECT 
    c.customer_key,
    SUM(sale_amount) AS Total_spinding,
    DATEDIFF(MONTH, MIN(order_date), MAX(order_date)) AS customer_period,
     CASE WHEN SUM(sale_amount) >= 5000 AND DATEDIFF(MONTH, MIN(order_date), MAX(order_date)) >= 12 then 'vip'
        WHEN SUM(sale_amount) BETWEEN 0 AND 5000 AND DATEDIFF(MONTH, MIN(order_date), MAX(order_date)) >= 12 then 'regular'
        else 'new'
    end customer_class
FROM Gold.sales s
LEFT JOIN Gold.dim_customer c

on s.customer_key =c.customer_key
GROUP BY c.customer_key)

SELECT
    customer_class,
   COUNT(customer_key) as total_customers,
   SUM(Total_spinding) as total_spending
FROM customer_spend
GROUP BY customer_class
