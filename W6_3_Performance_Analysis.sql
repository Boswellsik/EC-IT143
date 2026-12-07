USE AdventureWorks2022;
GO

/* ============================================
   Query 1 - Person.Address
   ============================================ */

SELECT *
FROM Person.Address
WHERE City = 'Bothell';
GO

CREATE NONCLUSTERED INDEX IX_Address_City
ON Person.Address (City);
GO

SELECT *
FROM Person.Address
WHERE City = 'Bothell';
GO

/* ============================================
   Query 2 - Person.Person
   ============================================ */

SELECT *
FROM Person.Person
WHERE FirstName = 'John';
GO

CREATE NONCLUSTERED INDEX IX_Person_FirstName
ON Person.Person (FirstName);
GO

SELECT *
FROM Person.Person
WHERE FirstName = 'John';
GO
