--Assignment: Fun with Functions
--Author: Melvin Nkandu

----------------------------------
-- Step 6
-- Compare results:

SELECT
ContactName,
 
LEFT(ContactName,
CHARINDEX(' ', ContactName)-1) AS AdHocResult,
 
dbo.fn_first_name(ContactName) AS UDFResult
 
FROM dbo.t_w3_schools_customers;
----------------------------------------------
