/*
=========================================================
Name: Boswell Simalambo
Course: EC_IT143
Assignment: 5.2 Final Project – My Communities Analysis
Community: Digitalfix Solutions
Description: Questions and answers related to
customers, technicians, repairs, and repair revenue.
=========================================================
*/

USE MyCommunitiesDB;
GO

---------------------------------------------------------
-- Question 1
-- Author: Boswell Simalambo
-- Question:
-- How many repairs were completed by each technician?
---------------------------------------------------------

SELECT
    TechnicianID,
    COUNT(RepairID) AS TotalRepairs
FROM dbo.Repairs
GROUP BY TechnicianID
ORDER BY TotalRepairs DESC;
GO

---------------------------------------------------------
-- Question 2
-- Author: Elena Lucia Cahua Valverde
-- Question:
-- Which technician was the first to be hired
-- by the company?
---------------------------------------------------------

SELECT TOP 1
    TechnicianID,
    TechnicianName,
    HireDate
FROM dbo.Technicians
ORDER BY HireDate ASC;
GO

---------------------------------------------------------
-- Question 3
-- Author: Sylivia Amongin
-- Question:
-- Which technician generated the most total repair
-- revenue for completed repairs?
---------------------------------------------------------

SELECT
    t.TechnicianName,
    SUM(r.RepairCost) AS TotalRevenue
FROM dbo.Repairs r
INNER JOIN dbo.Technicians t
    ON r.TechnicianID = t.TechnicianID
WHERE r.Status = 'Completed'
GROUP BY t.TechnicianName
ORDER BY TotalRevenue DESC;
GO

---------------------------------------------------------
-- Question 4
-- Author: Boswell Simalambo
-- Question:
-- Which device types are repaired most often?
---------------------------------------------------------

SELECT
    DeviceType,
    COUNT(*) AS RepairCount
FROM dbo.Repairs
GROUP BY DeviceType
ORDER BY RepairCount DESC;
GO