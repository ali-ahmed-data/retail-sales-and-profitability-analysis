USE RetailSalesAndProfitabilityAnalysis;

SELECT TOP 10 *
FROM dbo.RetailSales;

SELECT COUNT(*) AS TotalRows
FROM dbo.RetailSales;

SELECT
    COLUMN_NAME,
    DATA_TYPE,
    CHARACTER_MAXIMUM_LENGTH
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'RetailSales'
ORDER BY ORDINAL_POSITION;

SELECT TOP 10
    Order_Date,
    TRY_CONVERT(date, Order_Date, 101) AS OrderDate_Converted,
    Ship_Date,
    TRY_CONVERT(date, Ship_Date, 101) AS ShipDate_Converted
FROM dbo.RetailSales;

ALTER TABLE dbo.RetailSales
ALTER COLUMN Order_Date DATE;

ALTER TABLE dbo.RetailSales
ALTER COLUMN Ship_Date DATE;

SELECT
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'RetailSales'
  AND COLUMN_NAME IN ('Order_Date', 'Ship_Date');

  SELECT
    COLUMN_NAME,
    DATA_TYPE,
    CHARACTER_MAXIMUM_LENGTH
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'RetailSales'
ORDER BY ORDINAL_POSITION;

SELECT
    COUNT(*) AS TotalRows,
    SUM(CASE WHEN Order_Date IS NULL THEN 1 ELSE 0 END)
        AS MissingOrderDates,
    SUM(CASE WHEN Ship_Date IS NULL THEN 1 ELSE 0 END)
        AS MissingShipDates,
    SUM(CASE WHEN Sales IS NULL THEN 1 ELSE 0 END)
        AS MissingSales,
    SUM(CASE WHEN Profit IS NULL THEN 1 ELSE 0 END)
        AS MissingProfit
FROM dbo.RetailSales;

--Question 1, How much revenue and profit does the business generate?
-- This query calculates total revenue, total profit,
-- and overall profit margin.

SELECT
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    CAST(
        SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0)
        AS DECIMAL(10,2)
    ) AS ProfitMarginPercent
FROM dbo.RetailSales;

-- Question 2, Which products perform best and worst?
-- ============================================
-- QUESTION 2A: TOP 10 MOST PROFITABLE PRODUCTS
-- Purpose: Identify products generating the
-- highest total profit.
-- ============================================

SELECT TOP 10
    Product_ID,
    Product_Name,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    CAST(
        SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0)
        AS DECIMAL(10,2)
    ) AS ProfitMarginPercent
FROM dbo.RetailSales
GROUP BY
    Product_ID,
    Product_Name
ORDER BY
    SUM(Profit) DESC;

    -- ============================================
-- QUESTION 2B: 10 LEAST PROFITABLE PRODUCTS
-- Purpose: Identify products with the lowest
-- total profit, including loss-making products.
-- ============================================

SELECT TOP 10
    Product_ID,
    Product_Name,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    CAST(
        SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0)
        AS DECIMAL(10,2)
    ) AS ProfitMarginPercent
FROM dbo.RetailSales
GROUP BY
    Product_ID,
    Product_Name
ORDER BY
    SUM(Profit) ASC;

    -- ============================================
-- QUESTION 2C: TOP 10 PRODUCTS BY SALES
-- Purpose: Identify the products generating
-- the highest total sales.
-- ============================================

SELECT TOP 10
    Product_ID,
    Product_Name,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    CAST(
        SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0)
        AS DECIMAL(10,2)
    ) AS ProfitMarginPercent
FROM dbo.RetailSales
GROUP BY
    Product_ID,
    Product_Name
ORDER BY
    SUM(Sales) DESC;

    -- Question 3, Which regions are most profitable?

    SELECT COLUMN_NAME
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'RetailSales'
  AND COLUMN_NAME LIKE '%Country%';

-- Checking if we have region only

SELECT DISTINCT Region
FROM dbo.RetailSales
ORDER BY Region;

-- Renaming Country_Region to just Country

USE RetailSalesAndProfitabilityAnalysis;
GO

EXEC sp_rename
    'dbo.RetailSales.Country_Region',
    'Country',
    'COLUMN';
GO

-- Verifying Rename

SELECT COLUMN_NAME
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'RetailSales'
ORDER BY ORDINAL_POSITION;

-- ============================================
-- QUESTION 3A: SALES AND PROFIT BY COUNTRY/Region
-- Display values to exactly 2 decimal places
-- ============================================

SELECT
    Country,
    CAST(ROUND(SUM(Sales), 2) AS DECIMAL(18,2)) AS TotalSales,
    CAST(ROUND(SUM(Profit), 2) AS DECIMAL(18,2)) AS TotalProfit,
    CAST(
        ROUND(
            SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0),
            2
        ) AS DECIMAL(10,2)
    ) AS ProfitMarginPercent
FROM dbo.RetailSales
GROUP BY
    Country
ORDER BY
    SUM(Profit) DESC;

    -- ============================================
-- QUESTION 3B: PROFITABILITY BY COUNTRY AND REGION
-- Purpose: Compare regions separately by country.
-- ============================================

SELECT
    Country,
    Region,

    CAST(
        ROUND(SUM(Sales), 2)
        AS DECIMAL(18,2)
    ) AS TotalSales,

    CAST(
        ROUND(SUM(Profit), 2)
        AS DECIMAL(18,2)
    ) AS TotalProfit,

    CAST(
        ROUND(
            SUM(Profit) * 100.0
            / NULLIF(SUM(Sales), 0),
            2
        ) AS DECIMAL(10,2)
    ) AS ProfitMarginPercent

FROM dbo.RetailSales

GROUP BY
    Country,
    Region

ORDER BY
    Country,
    SUM(Profit) DESC;

-- ============================================
-- QUESTION 3C: SALES AND PROFIT BY STATE/PROVINCE
-- Purpose: Identify states/provinces generating
-- the highest and lowest total profit.
-- Values rounded to 2 decimal places
-- ============================================

SELECT
    State_Province,
    CAST(ROUND(SUM(Sales), 2) AS DECIMAL(18,2)) AS TotalSales,
    CAST(ROUND(SUM(Profit), 2) AS DECIMAL(18,2)) AS TotalProfit,
    CAST(
        ROUND(
            SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0),
            2
        ) AS DECIMAL(10,2)
    ) AS ProfitMarginPercent
FROM dbo.RetailSales
GROUP BY
    State_Province
ORDER BY
    SUM(Profit) DESC;

    -- ============================================
-- QUESTION 3D: PROFITABILITY BY CITY
-- Display values to exactly 2 decimal places
-- ============================================

SELECT
    City,
    CAST(ROUND(SUM(Sales), 2) AS DECIMAL(18,2)) AS TotalSales,
    CAST(ROUND(SUM(Profit), 2) AS DECIMAL(18,2)) AS TotalProfit,
    CAST(
        ROUND(
            SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0),
            2
        ) AS DECIMAL(10,2)
    ) AS ProfitMarginPercent
FROM dbo.RetailSales
GROUP BY
    City
ORDER BY
    SUM(Profit) DESC;

    -- Question 4, Are discounts reducing profitability?

    -- ============================================
-- QUESTION 4A: PROFITABILITY BY DISCOUNT LEVEL
-- Purpose: Compare sales and profitability
-- across different discount levels.
-- ============================================

SELECT
    CAST(Discount * 100 AS INT) AS DiscountPercent,

    COUNT(*) AS NumberOfSalesRecords,

    CAST(
        ROUND(SUM(Sales), 2)
        AS DECIMAL(18,2)
    ) AS TotalSales,

    CAST(
        ROUND(SUM(Profit), 2)
        AS DECIMAL(18,2)
    ) AS TotalProfit,

    CAST(
        ROUND(AVG(Profit), 2)
        AS DECIMAL(18,2)
    ) AS AverageProfit,

    CAST(
        ROUND(
            SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0),
            2
        ) AS DECIMAL(10,2)
    ) AS ProfitMarginPercent

FROM dbo.RetailSales

GROUP BY
    Discount

ORDER BY
    Discount;

    -- Question 5, How does performance change over time?

    -- ============================================
-- QUESTION 5A: MONTHLY SALES AND PROFIT
-- Purpose: Track sales and profit by month.
-- ============================================

-- ============================================
-- QUESTION 5A: MONTHLY SALES AND PROFIT
-- Purpose: Track sales and profit by month.
-- ============================================

-- ============================================
-- QUESTION 5A: MONTHLY SALES AND PROFIT
-- Purpose: Track sales and profit by month.
-- ============================================

SELECT
    FORMAT(Order_Date, 'MMM-yyyy') AS [Month-Year],

    CAST(
        ROUND(SUM(Sales), 2)
        AS DECIMAL(18,2)
    ) AS TotalSales,

    CAST(
        ROUND(SUM(Profit), 2)
        AS DECIMAL(18,2)
    ) AS TotalProfit

FROM dbo.RetailSales

GROUP BY
    YEAR(Order_Date),
    MONTH(Order_Date),
    FORMAT(Order_Date, 'MMM-yyyy')

ORDER BY
    YEAR(Order_Date),
    MONTH(Order_Date);

    -- ============================================
-- QUESTION 5B: YEARLY SALES AND PROFIT
-- Purpose: Compare sales and profit by year.
-- ============================================

SELECT
    YEAR(Order_Date) AS [Year],

    CAST(
        ROUND(SUM(Sales), 2)
        AS DECIMAL(18,2)
    ) AS TotalSales,

    CAST(
        ROUND(SUM(Profit), 2)
        AS DECIMAL(18,2)
    ) AS TotalProfit

FROM dbo.RetailSales

GROUP BY
    YEAR(Order_Date)

ORDER BY
    YEAR(Order_Date);

    -- Showing unrounded totals to show the 0.01 profit difference from what excel and sql are showing and the actual total yearly profits

    SELECT
    YEAR(Order_Date) AS [Year],
    SUM(Profit) AS UnroundedProfit
FROM dbo.RetailSales
GROUP BY YEAR(Order_Date)
ORDER BY YEAR(Order_Date);
    
    -- Compare yearly profit totals with the overall total

SELECT
    'Sum of Yearly Profits' AS Comparison,
    SUM(YearlyProfit) AS ProfitTotal
FROM (
    SELECT
        YEAR(Order_Date) AS [Year],
        SUM(Profit) AS YearlyProfit
    FROM dbo.RetailSales
    GROUP BY YEAR(Order_Date)
) AS YearlyTotals

UNION ALL

SELECT
    'Overall Profit' AS Comparison,
    SUM(Profit) AS ProfitTotal
FROM dbo.RetailSales;

-- ============================================
-- QUESTION 5C: MONTHLY SALES, PROFIT AND MARGIN
-- Purpose: Analyse monthly profitability.
-- ============================================

SELECT
    FORMAT(Order_Date, 'MMM-yyyy') AS [Month-Year],

    CAST(
        ROUND(SUM(Sales), 2)
        AS DECIMAL(18,2)
    ) AS TotalSales,

    CAST(
        ROUND(SUM(Profit), 2)
        AS DECIMAL(18,2)
    ) AS TotalProfit,

    CAST(
        ROUND(
            SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0),
            2
        ) AS DECIMAL(10,2)
    ) AS ProfitMarginPercent

FROM dbo.RetailSales

GROUP BY
    YEAR(Order_Date),
    MONTH(Order_Date),
    FORMAT(Order_Date, 'MMM-yyyy')

ORDER BY
    YEAR(Order_Date),
    MONTH(Order_Date);

    -- QUESTION 6: PROFITABILITY BY CATEGORY AND SUB-CATEGORY

SELECT
    CASE
        WHEN GROUPING(Category) = 1 THEN 'Grand Total'
        ELSE Category
    END AS Category,

    CASE
        WHEN GROUPING(Sub_Category) = 1
             AND GROUPING(Category) = 0
            THEN 'Category Total'
        WHEN GROUPING(Sub_Category) = 1
             AND GROUPING(Category) = 1
            THEN ''
        ELSE Sub_Category
    END AS SubCategory,

    CAST(ROUND(SUM(Sales), 2) AS DECIMAL(18,2))
        AS TotalSales,

    CAST(ROUND(SUM(Profit), 2) AS DECIMAL(18,2))
        AS TotalProfit,

    CAST(
        ROUND(
            SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0),
            2
        ) AS DECIMAL(10,2)
    ) AS ProfitMarginPercent

FROM dbo.RetailSales

GROUP BY ROLLUP(Category, Sub_Category)

ORDER BY
    GROUPING(Category),
    Category,
    GROUPING(Sub_Category),
    Sub_Category;