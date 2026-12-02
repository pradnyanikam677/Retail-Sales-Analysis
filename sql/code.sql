create database day28_sql;
use day28_sql;
select * from new_sales_data;

-- Basic
-- 1. Total sales
SELECT SUM(Sales) AS Total_Sales FROM new_sales_data;

-- 2. Total profit
SELECT SUM(Profit) AS Total_Profit FROM new_sales_data;

-- 3. Total orders
SELECT COUNT(DISTINCT Order_ID) AS Total_Orders FROM new_sales_data;

-- 4. Total customers
SELECT COUNT(DISTINCT Customer_ID) AS Total_Customers FROM new_sales_data;

-- 5. Average order value
SELECT SUM(Sales)/COUNT(DISTINCT Order_ID)AS Average_Order_Value FROM new_sales_data;

-- Grouping
-- 6. Sales by category
SELECT Category, SUM(Sales) AS Total_Sales FROM new_sales_data
GROUP BY Category ORDER BY Total_Sales DESC;

-- 7. Sales by region
SELECT Region, SUM(Sales) AS Total_Sales FROM new_sales_data
GROUP BY Region ORDER BY Total_Sales DESC;

-- 8. Profit by category
SELECT Category, SUM(Profit) AS Total_Profit FROM new_sales_data
GROUP BY Category ORDER BY Total_Profit DESC;

-- 9. Profit by region
SELECT Region, SUM(Profit) AS Total_Profit FROM new_sales_data
GROUP BY Region ORDER BY Total_Profit DESC;

-- 10. Sales by month
SELECT Year, Month, Month_Name,SUM(Sales) AS Monthly_Sales
FROM new_sales_data GROUP BY Year, Month, Month_Name
ORDER BY Year, Month;

-- Customer
-- 11. Top 10 customers
SELECT Customer_ID, Customer_Name,SUM(Sales) AS Total_Sales
FROM new_sales_data GROUP BY Customer_ID, Customer_Name
ORDER BY Total_Sales DESC LIMIT 10;

-- 12. Repeat customers
SELECT Customer_ID, Customer_Name,COUNT(DISTINCT Order_ID) AS Total_Orders,
SUM(Sales) AS Total_Spending
FROM new_sales_data GROUP BY Customer_ID, Customer_Name
HAVING COUNT(DISTINCT Order_ID) > 1 ORDER BY Total_Orders DESC;

-- 13. Average customer spending
WITH Customer_Spending AS (SELECT Customer_ID,SUM(Sales) AS Total_Spending
FROM new_sales_data GROUP BY Customer_ID)
SELECT AVG(Total_Spending) AS Average_Customer_Spending FROM Customer_Spending;

-- Product
-- 14. Top products
SELECT Product_ID, Product_Name,SUM(Sales) AS Total_Sales
FROM new_sales_data GROUP BY Product_ID, Product_Name
ORDER BY Total_Sales DESC LIMIT 10;

-- 15. Bottom products
SELECT Product_ID, Product_Name,SUM(Sales) AS Total_Sales
FROM new_sales_data GROUP BY Product_ID, Product_Name
ORDER BY Total_Sales ASC LIMIT 10;

-- 16. Most profitable products
SELECT Product_ID, Product_Name,SUM(Profit) AS Total_Profit
FROM new_sales_data GROUP BY Product_ID, Product_Name
ORDER BY Total_Profit DESC LIMIT 10;

-- Advanced
-- 17. Customer ranking
SELECT Customer_ID, Customer_Name,SUM(Sales) AS Total_Sales,DENSE_RANK() 
OVER (ORDER BY SUM(Sales) DESC) AS Customer_Rank FROM new_sales_data 
GROUP BY Customer_ID, Customer_Name ORDER BY Customer_Rank;

-- 18. Product ranking
SELECT Product_ID, Product_Name,SUM(Sales) AS Total_Sales,DENSE_RANK() 
OVER (ORDER BY SUM(Sales) DESC) AS Product_Rank FROM new_sales_data
GROUP BY Product_ID, Product_Name ORDER BY Product_Rank;

-- 19. Monthly growth
WITH Monthly_Sales AS (SELECT Year, Month,SUM(Sales) AS Total_Sales
FROM new_sales_data GROUP BY Year, Month),
Sales_Growth AS (SELECT Year, Month, Total_Sales,LAG(Total_Sales) OVER (
ORDER BY Year, Month) AS Previous_Month_Sales FROM Monthly_Sales)
SELECT Year, Month, Total_Sales,Previous_Month_Sales,ROUND((Total_Sales - Previous_Month_Sales)
/ NULLIF(Previous_Month_Sales, 0) * 100,2) AS Growth_Percentage 
FROM Sales_Growth ORDER BY Year, Month;

-- 20. Category ranking
SELECT Category,SUM(Sales) AS Total_Sales,DENSE_RANK() 
OVER (ORDER BY SUM(Sales) DESC) AS Category_Rank FROM new_sales_data
GROUP BY Category ORDER BY Category_Rank;