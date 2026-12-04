--Assignment: Fun with Triggers
--Author: Melvin Nkandu

-- Step 3

ALTER TABLE dbo.t_hello_world
ADD last_modified_date DATETIME
DEFAULT GETDATE();

