-- What 5 product generates highest revenue
SELECT TOP 5
    p.product_name,
    SUM(sale_amount) AS total_revenue
 FROM Gold.sales s
 LEFT JOIN Gold.dim_products p
 ON        s.product_key = p.product_key
GROUP BY product_name
ORDER BY total_revenue DESC


-- What are the bottom 5 product in generating revenue
SELECT TOP 5
    p.product_name,
    SUM(sale_amount) AS total_revenue
 FROM Gold.sales s
 LEFT JOIN Gold.dim_products p
 ON        s.product_key = p.product_key
GROUP BY product_name
ORDER BY total_revenue 

