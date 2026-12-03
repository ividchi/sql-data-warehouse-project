/*
===================================================================
Create Database Schemas
====================================================================
Script Purpose:
  This script creates a new database named 'DataWarehouse' after checcking if it already exist.
  if the database exist, it is droped and recreated. Additionally, the script sets up three schemas
  within the database: 'bronze', 'silver', and 'gold'.
Warning:
  Running this script will drop the entire 'DataWarehoue' database if it already exist.
  All data in the database will be permanently deleted. Proceed with caution and ensure 
  you have proper backup before running this script.
*/

USE master;
GO
-- Drop and recreate the 'DataWarehouse' databasse
IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'DataWarehouse')
BEGIN
	ALTER DATABASE DataWarehoue SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
	DROP DATABASE DataWarehouse;
END;
GO
-- create the DataWarehouse database
CREATE DATABASE DataWarehouse;
GO

USE DataWarehouse;
GO

--create schemas
CREATE SCHEMA bronze;
GO
CREATE SCHEMA silver;
GO
CREATE SCHEMA gold;
GO
