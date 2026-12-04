--Assignment: Fun with Triggers
--Author: Melvin Nkandu

-- Step 5
-- Test
-------------------------------------------------------

INSERT INTO dbo.t_hello_world
(
my_message
)
VALUES
(
'Hello World3'
);
 
SELECT *
FROM dbo.t_hello_world;
 
UPDATE dbo.t_hello_world
SET my_message = 'Hello World4'
WHERE my_message = 'Hello World3';
 
SELECT *
FROM dbo.t_hello_world;
------------------------------------------------------

