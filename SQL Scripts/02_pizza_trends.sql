--Daily Trends For Total Orders and Total Revenue--

SELECT 
    DATENAME(WEEKDAY, order_date) AS order_day,
    COUNT(DISTINCT order_id) AS total_orders,
    Format(SUM(total_price), 'N2') AS total_revenue
FROM pizza_sales
GROUP BY DATENAME(WEEKDAY, order_date), DATEPART(WEEKDAY, order_date)
ORDER BY DATEPART(WEEKDAY, order_date);  -- ensures Sun–Sat order


--Monthly Trend For Total Orders and Total Revenue--

SELECT 
    DATENAME(MONTH, order_date) AS Month_Name,
    COUNT(DISTINCT order_id) AS total_orders,
    Format(SUM(total_price), 'N2') AS total_revenue
FROM pizza_sales
GROUP BY DATENAME(MONTH, order_date), DATEPART(MONTH, order_date)
ORDER BY DATEPART(MONTH, order_date);  -- ensures Sun–Sat order
