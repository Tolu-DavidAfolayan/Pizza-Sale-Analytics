--Total Revenue--
SELECT 
    FORMAT(SUM(total_price), 'N2') AS Total_Revenue
FROM [Pizza Sales].[dbo].[pizza_sales]

--Average Order Value--

SELECT 
	Format(SUM(total_price) / COUNT(DISTINCT order_id), 'N2') AS Avg_order_Value FROM pizza_sales;

--Total Pizza Sold--

SELECT SUM(quantity) AS Total_pizza_sold FROM pizza_sales;

--Total Orders--
SELECT COUNT(DISTINCT order_id) AS Total_Orders FROM pizza_sales;

--Average pizza per order--

SELECT CAST(CAST(SUM(quantity) AS DECIMAL(10,2)) / 
CAST(COUNT(DISTINCT order_id) AS DECIMAL(10,2)) AS DECIMAL(10,2))
AS Avg_Pizzas_per_order
FROM pizza_sales


