-- What is the running total for sales by month
SELECT 
order_date,

total_saLes,
SUM(total_sales) OVER(PARTITION BY YEAR(order_date) ORDER BY order_date) AS running_total
FROM(
    SELECT
        DATETRUNC(MONTH, order_date) AS order_date,
        SUM(sale_amount) AS total_sales
    from  Gold.sales
    WHERE order_date IS NOT NULL
    GROUP BY DATETRUNC(MONTH, order_date)
)t;

--What is the running total for quantities by month
SELECT
    order_date,
    [year],
    total_quantity,
    SUM(total_quantity) OVER (PARTITION BY year ORDER BY order_date) AS running_quantiy_total
    FROM(
    SELECT
        MONTH(order_date) AS order_date,
        YEAR(order_date) AS year,
        SUM(quantity) AS total_quantity
    FROM Gold.sales
    WHERE order_date IS NOT NULL
    GROUP BY  MONTH(order_date),  YEAR(order_date)
    )t