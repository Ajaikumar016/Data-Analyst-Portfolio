/* ============================================================
   RETAIL SALES ANALYTICS DASHBOARD - SQL ANALYSIS
   Dataset: retail_sales_data.csv
   Purpose: Exploratory analysis, KPI calculation, and trend
            identification to support the Power BI dashboard.
   ============================================================ */

-- 1. Create table structure (for MySQL / SQL Server / PostgreSQL)
CREATE TABLE retail_sales (
    OrderID        INT PRIMARY KEY,
    OrderDate      DATE,
    CustomerID     VARCHAR(20),
    Region         VARCHAR(20),
    Category       VARCHAR(50),
    Product        VARCHAR(50),
    Quantity       INT,
    UnitPrice      DECIMAL(10,2),
    Revenue        DECIMAL(12,2),
    Cost           DECIMAL(12,2),
    Profit         DECIMAL(12,2)
);

-- Load data (MySQL example - adjust path/permissions as needed)
-- LOAD DATA INFILE 'retail_sales_data.csv'
-- INTO TABLE retail_sales
-- FIELDS TERMINATED BY ',' ENCLOSED BY '"'
-- LINES TERMINATED BY '\n'
-- IGNORE 1 ROWS;

-- 2. Total Revenue, Cost, and Profit overview
SELECT
    SUM(Revenue)  AS Total_Revenue,
    SUM(Cost)     AS Total_Cost,
    SUM(Profit)   AS Total_Profit,
    ROUND(SUM(Profit) / SUM(Revenue) * 100, 2) AS Profit_Margin_Pct
FROM retail_sales;

-- 3. Monthly revenue trend
SELECT
    DATE_FORMAT(OrderDate, '%Y-%m') AS Month,
    SUM(Revenue) AS Monthly_Revenue,
    SUM(Profit)  AS Monthly_Profit,
    COUNT(DISTINCT OrderID) AS Order_Count
FROM retail_sales
GROUP BY DATE_FORMAT(OrderDate, '%Y-%m')
ORDER BY Month;

-- 4. Revenue and profit by region
SELECT
    Region,
    SUM(Revenue) AS Total_Revenue,
    SUM(Profit)  AS Total_Profit,
    ROUND(SUM(Profit) / SUM(Revenue) * 100, 2) AS Profit_Margin_Pct,
    COUNT(DISTINCT OrderID) AS Total_Orders
FROM retail_sales
GROUP BY Region
ORDER BY Total_Revenue DESC;

-- 5. Top 10 best-selling products by revenue
SELECT
    Product,
    Category,
    SUM(Quantity) AS Units_Sold,
    SUM(Revenue)  AS Total_Revenue
FROM retail_sales
GROUP BY Product, Category
ORDER BY Total_Revenue DESC
LIMIT 10;

-- 6. Category-wise performance
SELECT
    Category,
    SUM(Revenue) AS Total_Revenue,
    SUM(Profit)  AS Total_Profit,
    ROUND(AVG(UnitPrice), 2) AS Avg_Unit_Price,
    SUM(Quantity) AS Total_Units_Sold
FROM retail_sales
GROUP BY Category
ORDER BY Total_Revenue DESC;

-- 7. Month-over-month sales growth rate
WITH monthly AS (
    SELECT
        DATE_FORMAT(OrderDate, '%Y-%m') AS Month,
        SUM(Revenue) AS Monthly_Revenue
    FROM retail_sales
    GROUP BY DATE_FORMAT(OrderDate, '%Y-%m')
)
SELECT
    Month,
    Monthly_Revenue,
    LAG(Monthly_Revenue) OVER (ORDER BY Month) AS Prev_Month_Revenue,
    ROUND(
        (Monthly_Revenue - LAG(Monthly_Revenue) OVER (ORDER BY Month))
        / LAG(Monthly_Revenue) OVER (ORDER BY Month) * 100, 2
    ) AS MoM_Growth_Pct
FROM monthly
ORDER BY Month;

-- 8. Top 10 customers by lifetime revenue
SELECT
    CustomerID,
    COUNT(DISTINCT OrderID) AS Total_Orders,
    SUM(Revenue) AS Lifetime_Revenue
FROM retail_sales
GROUP BY CustomerID
ORDER BY Lifetime_Revenue DESC
LIMIT 10;

-- 9. Seasonal trend - revenue by month across years (identifies peak seasons)
SELECT
    MONTH(OrderDate) AS Month_Number,
    MONTHNAME(OrderDate) AS Month_Name,
    SUM(Revenue) AS Total_Revenue
FROM retail_sales
GROUP BY MONTH(OrderDate), MONTHNAME(OrderDate)
ORDER BY Month_Number;

-- 10. Regional performance ranking with window function
SELECT
    Region,
    Category,
    SUM(Revenue) AS Category_Revenue,
    RANK() OVER (PARTITION BY Region ORDER BY SUM(Revenue) DESC) AS Rank_In_Region
FROM retail_sales
GROUP BY Region, Category
ORDER BY Region, Rank_In_Region;
