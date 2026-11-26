/*
=========================================================
Name: Boswell Simalambo
Course: EC_IT143
Assignment: 5.2 Final Project – My Communities Analysis
Community: Greenfit Agro Energy Solutions
Description: Questions and answers related to farmers,
irrigation systems, crop production, and revenue.
=========================================================
*/

USE MyCommunitiesDB;
GO

---------------------------------------------------------
-- Question 1
-- Author: Boswell Simalambo
-- Question:
-- How many farmers are registered in each village?
---------------------------------------------------------

SELECT
    Village,
    COUNT(CustomerID) AS TotalFarmers
FROM dbo.Customers
GROUP BY Village
ORDER BY TotalFarmers DESC;
GO

---------------------------------------------------------
-- Question 2
-- Author: Brendon Wasi
-- Question:
-- Which farmers made the most money from their crops,
-- and what crops did they grow?
---------------------------------------------------------

SELECT
    c.FirstName,
    c.LastName,
    cp.CropType,
    SUM(cp.Revenue) AS TotalRevenue
FROM dbo.Customers c
INNER JOIN dbo.CropProduction cp
    ON c.CustomerID = cp.CustomerID
GROUP BY
    c.FirstName,
    c.LastName,
    cp.CropType
ORDER BY TotalRevenue DESC;
GO

---------------------------------------------------------
-- Question 3
-- Author: Boswell Simalambo
-- Question:
-- How many irrigation systems are active?
---------------------------------------------------------

SELECT
    Status,
    COUNT(SystemID) AS TotalSystems
FROM dbo.IrrigationSystems
GROUP BY Status;
GO

---------------------------------------------------------
-- Question 4
-- Author: Boswell Simalambo
-- Question:
-- Which crop types generate the most revenue?
---------------------------------------------------------

SELECT
    CropType,
    SUM(Revenue) AS TotalRevenue
FROM dbo.CropProduction
GROUP BY CropType
ORDER BY TotalRevenue DESC;
GO