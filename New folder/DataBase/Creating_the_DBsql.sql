USE MASTER ;

IF EXISTS (SELECT 1 FROM SYS.databases WHERE name = 'Supply_Chain')
BEGIN
	PRINT 'Database exists. Dropping...';
	ALTER DATABASE Supply_Chain SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
	DROP DATABASE Supply_Chain;
	PRINT 'Database dropped Successfully.';
END;
PRINT '..............................................';
PRINT 'Creating Database ...';
CREATE DATABASE Supply_Chain;
USE Supply_Chain;
PRINT'Creating Database Done Successfully';
PRINT '..............................................';
------------------------------------------------
PRINT'Creating Schemas...';
GO
CREATE SCHEMA bronze;
GO
CREATE SCHEMA silver;
GO 
CREATE SCHEMA gold ;
GO
PRINT'Schemas Created Successfully';

