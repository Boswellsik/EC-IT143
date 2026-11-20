CREATE VIEW v_GreenfitFarmerRevenue
AS

SELECT
    c.CustomerID,
    c.FirstName,
    c.LastName,
    SUM(cp.Revenue) AS TotalRevenue
FROM Customers c
INNER JOIN CropProduction cp
    ON c.CustomerID = cp.CustomerID
GROUP BY
    c.CustomerID,
    c.FirstName,
    c.LastName;
GO