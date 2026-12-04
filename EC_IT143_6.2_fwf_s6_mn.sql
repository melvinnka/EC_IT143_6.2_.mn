--Assignment: Fun with Triggers
--Author: Melvin Nkandu

-- Step 6
-- Q2: How do I keep track of who modified a record?
-- Add column:

---------------------------------------------------------
ALTER TABLE dbo.t_hello_world
ADD last_modified_by VARCHAR(50)
DEFAULT SUSER_NAME();
 
Then modify trigger:
SQL
ALTER TRIGGER trg_hello_world_last_mod
ON dbo.t_hello_world
AFTER UPDATE
AS
 
UPDATE dbo.t_hello_world
SET
last_modified_date = GETDATE(),
last_modified_by = SUSER_NAME()
WHERE my_message IN
(
SELECT my_message
FROM inserted
);
GO
--------------------------------------------------