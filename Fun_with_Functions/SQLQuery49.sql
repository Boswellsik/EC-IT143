SELECT
    ContactName,
    dbo.fn_GetFirstName(ContactName) AS FirstName
FROM dbo.t_w3_schools_customers;