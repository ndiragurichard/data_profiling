-- Total customer vy county
SELECT 
    counrty,
    COUNT(customer_key) AS total_customers
FROM Gold.dim_customer
GROUP BY counrty ORDER BY total_customers DESC


-- total customer by gender
SELECT
    gender,
    COUNT(customer_key) AS total_customers
FROM Gold.dim_customer
GROUP BY gender;

--Total product by category
SELECT 
    category,
    COUNT(product_key) AS total_products
FROM Gold.dim_products
GROUP BY category;

-- Average cost by category
SELECT 
    category,
    AVG(product_cost) AS average_cost
FROM  Gold  .dim_products
GROUP BY category

-- Total revenue by each category
SELECT
     category,
     sum(sl.sale_amount) AS total_revenue
FROM Gold.sales sl 
left JOIN Gold.dim_products pr
ON         pr.product_key= sl.product_key
GROUP BY pr.category 

-- Total revenue by each customer
SELECT
    customer_id,
    firstname,
    SUM(sale_amount)AS total_revenue

FROM Gold.sales s
LEFT JOIN Gold.dim_customer c
ON        S.customer_key = C.customer_key
GROUP BY customer_id, C.firstname
ORDER BY total_revenue DESC

-- Items destribution by country
SELECT
    c.counrty,
    SUM(quantity)AS total_quantity

FROM Gold.sales s
LEFT JOIN Gold.dim_customer c
ON        S.customer_key = C.customer_key
GROUP BY c.counrty
ORDER BY total_quantity DESC