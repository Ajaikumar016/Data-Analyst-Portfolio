/* ============================================================
   INVENTORY OPTIMIZATION ANALYSIS - SQL ANALYSIS
   Dataset: inventory_data.csv
   Purpose: Identify slow-moving products, stock-out risk, and
            excess inventory to support reorder-level recommendations.
   ============================================================ */

CREATE TABLE inventory (
    SKU                 VARCHAR(20) PRIMARY KEY,
    Category            VARCHAR(50),
    Warehouse           VARCHAR(20),
    AvgMonthlyDemand     INT,
    LeadTimeDays         INT,
    CurrentStock         INT,
    ReorderLevel         INT,
    UnitCost             DECIMAL(10,2),
    StockoutEventsYTD    INT,
    LastRestockDate       DATE,
    DaysSinceLastSale     INT,
    StockStatus           VARCHAR(20)
);

-- 1. Overall stock status distribution
SELECT
    StockStatus,
    COUNT(*) AS Product_Count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM inventory), 1) AS Pct_Of_Total
FROM inventory
GROUP BY StockStatus
ORDER BY Product_Count DESC;

-- 2. Slow-moving products (no sale in 90+ days)
SELECT
    SKU, Category, Warehouse, CurrentStock, DaysSinceLastSale, UnitCost,
    (CurrentStock * UnitCost) AS Tied_Up_Capital
FROM inventory
WHERE DaysSinceLastSale > 90
ORDER BY Tied_Up_Capital DESC;

-- 3. Products at risk of stock-out (current stock below reorder level)
SELECT
    SKU, Category, Warehouse, CurrentStock, ReorderLevel,
    (ReorderLevel - CurrentStock) AS Units_Below_Reorder_Level,
    LeadTimeDays
FROM inventory
WHERE CurrentStock < ReorderLevel
ORDER BY Units_Below_Reorder_Level DESC;

-- 4. Excess inventory - capital tied up
SELECT
    Category,
    COUNT(*) AS Excess_SKUs,
    SUM(CurrentStock * UnitCost) AS Excess_Capital_Value
FROM inventory
WHERE StockStatus = 'Excess'
GROUP BY Category
ORDER BY Excess_Capital_Value DESC;

-- 5. Recommended reorder quantity (simple safety-stock model)
-- ReorderQty = (AvgMonthlyDemand / 30 * LeadTimeDays * 1.25 safety factor) - CurrentStock
SELECT
    SKU,
    Category,
    CurrentStock,
    ReorderLevel,
    ROUND((AvgMonthlyDemand / 30.0) * LeadTimeDays * 1.25) AS Recommended_Safety_Stock,
    GREATEST(0, ROUND((AvgMonthlyDemand / 30.0) * LeadTimeDays * 1.25) - CurrentStock) AS Recommended_Reorder_Qty
FROM inventory
ORDER BY Recommended_Reorder_Qty DESC;

-- 6. Stock-out frequency by category (identify problem categories)
SELECT
    Category,
    SUM(StockoutEventsYTD) AS Total_Stockout_Events,
    ROUND(AVG(StockoutEventsYTD), 2) AS Avg_Stockouts_Per_SKU
FROM inventory
GROUP BY Category
ORDER BY Total_Stockout_Events DESC;

-- 7. Warehouse-level inventory value
SELECT
    Warehouse,
    COUNT(*) AS SKU_Count,
    SUM(CurrentStock * UnitCost) AS Total_Inventory_Value,
    SUM(CASE WHEN StockStatus = 'Low Stock' THEN 1 ELSE 0 END) AS Low_Stock_SKUs
FROM inventory
GROUP BY Warehouse
ORDER BY Total_Inventory_Value DESC;

-- 8. Inventory turnover proxy (monthly demand vs current stock)
SELECT
    SKU, Category,
    AvgMonthlyDemand,
    CurrentStock,
    ROUND(CurrentStock * 1.0 / NULLIF(AvgMonthlyDemand, 0), 2) AS Months_Of_Stock_On_Hand
FROM inventory
ORDER BY Months_Of_Stock_On_Hand DESC;
