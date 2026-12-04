--Assignment: Fun with Functions
--Author: Melvin Nkandu
-- Step 8

-- Q2: How do I extract the last name from ContactName?
Create second function:
SQL
CREATE FUNCTION dbo.fn_last_name
(
@contact_name VARCHAR(100)
)
RETURNS VARCHAR(50)
AS
BEGIN
 
RETURN RIGHT(
@contact_name,
LEN(@contact_name)
- CHARINDEX(' ', @contact_name)
) 
END;
GO

--Test:

SELECT
ContactName,
dbo.fn_last_name(ContactName) AS LastName
FROM dbo.t_w3_schools_customers;
--------------------------------
