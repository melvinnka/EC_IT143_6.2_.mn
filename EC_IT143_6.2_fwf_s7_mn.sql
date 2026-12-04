--Assignment: Fun with Functions
--Author: Melvin Nkandu

-- Step 7
-- 0 results expected:

WITH cte_test AS
(
SELECT
ContactName,
LEFT(ContactName,
CHARINDEX(' ', ContactName)-1) AS AdHocResult,
dbo.fn_first_name(ContactName) AS UDFResult
FROM dbo.t_w3_schools_customers
)
 
SELECT *
FROM cte_test
WHERE AdHocResult <> UDFResult;
Should return:
Plain Text
0 rows
-------------------------------------------------------------
