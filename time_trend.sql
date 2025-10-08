
SELECT
    DATETRUNC(YEAR, order_date) order_date,
    SUM(sale_amount) AS total_revenue,
    COUNT(DISTINCT customer_key) as total_customers,
    SUM(quantity) AS total_quantity   
FROM Gold.sales
WHERE order_date IS NOT NULL
GROUP BY  DATETRUNC(YEAR, order_date)
ORDER BY total_revenue DESC;


SELECT
    MONTH(order_date) order_date,
    YEAR(order_date) order_yr,
    SUM(sale_amount) AS total_revenue,
    COUNT(DISTINCT customer_key) as total_customers,
    SUM(quantity) AS total_quantity   
FROM Gold.sales
WHERE order_date IS NOT NULL
GROUP BY  MONTH(order_date), YEAR(order_date)
ORDER BY total_revenue, total_quantity
  
