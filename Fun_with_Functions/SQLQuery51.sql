CREATE FUNCTION dbo.fn_GetLastName
(
    @ContactName VARCHAR(100)
)
RETURNS VARCHAR(100)
AS
BEGIN

    DECLARE @LastName VARCHAR(100);

    SET @LastName =
        RIGHT(
            @ContactName,
            LEN(@ContactName)
            - CHARINDEX(' ', @ContactName)
        );

    RETURN @LastName;

END
GO
