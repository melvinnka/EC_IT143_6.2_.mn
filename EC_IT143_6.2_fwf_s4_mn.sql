--Assignment: Fun with Functions
--Author: Melvin Nkandu

-- Step 4 (Research)
--Include documentation:

-- URL:
-- https://learn.microsoft.com/en-us/sql/t-sql/functions/charindex-transact-sql
Test:

SELECT
ContactName,
LEFT(ContactName,
CHARINDEX(' ', ContactName)-1) AS FirstName
FROM dbo.t_w3_schools_customers;
---------------------------------------
