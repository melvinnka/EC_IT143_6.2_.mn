--Assignment: Fun with Functions
--Author: Melvin Nkandu

--Step 3 (Ad Hoc Query)

SELECT
ContactName,
LEFT(ContactName,
CHARINDEX(' ', ContactName)-1) AS FirstName
FROM dbo.t_w3_schools_customers;
-----------------------------------------------------------------------
