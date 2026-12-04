--Assignment: Fun with Triggers
--Author: Melvin Nkandu

-- Step 4
-- Create Trigger:
------------------------------------------------
CREATE TRIGGER trg_hello_world_last_mod
ON dbo.t_hello_world
AFTER UPDATE
AS
 
UPDATE dbo.t_hello_world
SET last_modified_date = GETDATE()
WHERE my_message IN
(
SELECT my_message
FROM inserted
);
GO
------------------------------------------

