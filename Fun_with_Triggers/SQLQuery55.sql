CREATE TRIGGER trg_LastModified
ON dbo.t_w3_schools_customers
AFTER UPDATE
AS
BEGIN

SET NOCOUNT ON;

UPDATE c
SET
    LastModifiedDate = GETDATE(),
    LastModifiedBy = SUSER_NAME()

FROM dbo.t_w3_schools_customers c
INNER JOIN inserted i
    ON c.CustomerID = i.CustomerID;

END
GO