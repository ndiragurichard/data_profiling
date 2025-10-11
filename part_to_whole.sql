WITH category_sales as(SELECT
        category,
        SUM(sale_amount) as category_sale
    FROM Gold.sales s
    LEFT JOIN Gold.dim_products P
    ON        S.product_key = P.product_key
    GROUP BY category)
SELECT 
    category,
    category_sale,
    SUM (category_sale) OVER() overall_sales,
    CONCAT(ROUND(CAST(category_sale as FLOAT)/SUM (category_sale) OVER()* 100, 2), '%') as persentage_of_total
FROM category_sales
GROUP BY category, category_sale