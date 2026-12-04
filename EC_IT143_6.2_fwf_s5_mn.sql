--Assignment: Fun with Functions
--Author: Melvin Nkandu

-- Step 5 (Create UDF)

CREATE FUNCTION dbo.fn_first_name
(
@contact_name VARCHAR(100)
)
RETURNS VARCHAR(50)
AS
BEGIN
 
RETURN LEFT(
@contact_name,
CHARINDEX(' ', @contact_name)-1
)
 
END;
GO
----------------------------------
