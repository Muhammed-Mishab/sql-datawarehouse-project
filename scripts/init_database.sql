/*
===============================================================================
Script: Create Database and Schemas
===============================================================================
Description:
    This script initializes the DataWarehouse database. If the database already
    exists, it is dropped and recreated. The script then creates the Bronze
    and Silver schemas to organize the data warehouse layers.

WARNING:
    Running this script permanently deletes the existing DataWarehouse
    database and all its data. Ensure that proper backups are available
    before execution.
===============================================================================
*/


USE master;
GO

--Drop and recreate the 'Datawarehouse' databse
IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'DataWarehouse')
BEGIN
    ALTER DATABSE DataWarehouse SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE DataWarehouse;
END

-- Create the 'DataWarehouse' database
CREATE DATABASE DataWarehouse;
GO 

USE DataWarehouse;
GO

  --Create Schemas
CREATE SCHEMA Bronze;
GO

CREATE SCHEMA Silver;
GO

CREATE SCHEMA Gold;
GO
