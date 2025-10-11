WITH product_sale AS(
    SELECT 
        MONTH(order_date) as sale_year,
        p.product_name,
        SUM(sale_amount) as current_sales 
    FROM Gold.sales s
    LEFT JOIN Gold.dim_products p
    ON        s.product_key = p.product_key
    WHERE order_date IS NOT NULL
    GROUP BY p.product_name, MONTH(order_date)
)
SELECT  
    sale_year,
    product_name,
    current_sales ,
    -- avg over products analysis
    AVG(current_sales) OVER(PARTITION BY product_name) AS avg_sales,
    current_sales - AVG(current_sales) OVER(PARTITION BY product_name) AS avg_diff,

    case 
         when current_sales - AVG(current_sales) OVER(PARTITION BY product_name) < 0 then 'below avg'
         when current_sales - AVG(current_sales) OVER(PARTITION BY product_name) > 0 then 'above avg'
    else 'avg'
    end as avg_change,
        -- year over year product anlysis
    LAG(current_sales) OVER(PARTITION BY product_name ORDER BY sale_year) as py_sales,
    current_sales- LAG(current_sales) OVER(PARTITION BY product_name ORDER BY sale_year) AS diff_py,

     case 
         when current_sales- LAG(current_sales) OVER(PARTITION BY product_name ORDER BY sale_year) < 0 then 'decrease'
         when current_sales- LAG(current_sales) OVER(PARTITION BY product_name ORDER BY sale_year)> 0 then 'increase'
    else 'no change'
    end as PY_change
FROM product_sale
-- sale_year, product_name, current_sales
ORDER BY  product_name, sale_year