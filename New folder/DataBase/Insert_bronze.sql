/*
===============================================================================
Stored Procedure: Load Bronze Layer (Source -> Bronze)
===============================================================================
Script Purpose:
    This stored procedure loads data into the 'bronze' schema from external CSV files. 
    It performs the following actions:
    - Truncates the bronze tables before loading data.
    - Uses the `BULK INSERT` command to load data from csv Files to bronze tables.

Usage Example:
    EXEC bronze.load_bronze;
===============================================================================
*/

CREATE OR  ALTER PROCEDURE bronze.load_bronze AS
BEGIN

PRINT'>>DONE.....';
PRINT '>> INSERTING Bill_of_Materials';
BULK INSERT bronze.Bill_of_Materials
FROM 'C:\Users\Abdu\Desktop\Projects\Graduation\Data_Goup\Bill_of_Materials.csv'
WITH(
	TABLOCK,
	FIRSTROW = 2,
	FIELDTERMINATOR = ';'
);
PRINT'>>DONE.....';

PRINT '>> INSERTING Brands';
BULK INSERT bronze.Brands
FROM 'C:\Users\Abdu\Desktop\Projects\Graduation\Data_Goup\Brands.csv'
WITH(
	TABLOCK,
	FIRSTROW = 2,
	FIELDTERMINATOR = ';'
);
PRINT'>>DONE.....';

PRINT '>> INSERTING Cities';
BULK INSERT bronze.Cities
FROM 'C:\Users\Abdu\Desktop\Projects\Graduation\Data_Goup\Cities.csv'
WITH(
	TABLOCK,
	FIRSTROW = 2,
	FIELDTERMINATOR = ';'
);
PRINT'>>DONE.....';

PRINT '>> INSERTING Countries';
BULK INSERT bronze.Countries
FROM 'C:\Users\Abdu\Desktop\Projects\Graduation\Data_Goup\Countries.csv'
WITH(
	TABLOCK,
	FIRSTROW = 2,
	FIELDTERMINATOR = ';'
);
PRINT'>>DONE.....';

PRINT '>> INSERTING Customers';
BULK INSERT bronze.Customers
FROM 'C:\Users\Abdu\Desktop\Projects\Graduation\Data_Goup\Customers.csv'
WITH(
	TABLOCK,
	FIRSTROW = 2,
	FIELDTERMINATOR = ';'
);
PRINT'>>DONE.....';

PRINT '>> INSERTING Deliveries';
BULK INSERT bronze.Deliveries
FROM 'C:\Users\Abdu\Desktop\Projects\Graduation\Data_Goup\Deliveries.csv'
WITH(
	TABLOCK,
	FIRSTROW = 2,
	FIELDTERMINATOR = ';'
);
PRINT'>>DONE.....';

PRINT '>> INSERTING Delivery_Lines';
BULK INSERT bronze.Delivery_Lines
FROM 'C:\Users\Abdu\Desktop\Projects\Graduation\Data_Goup\Delivery_Lines.csv'
WITH(
	TABLOCK,
	FIRSTROW = 2,
	FIELDTERMINATOR = ';'
);
PRINT'>>DONE.....';

PRINT '>> INSERTING Employees';
BULK INSERT bronze.Employees
FROM 'C:\Users\Abdu\Desktop\Projects\Graduation\Data_Goup\Employees.csv'
WITH(
	TABLOCK,
	FIRSTROW = 2,
	FIELDTERMINATOR = ';'
);
PRINT'>>DONE.....';

PRINT '>> INSERTING Factories';
BULK INSERT bronze.Factories
FROM 'C:\Users\Abdu\Desktop\Projects\Graduation\Data_Goup\Factories.csv'
WITH(
	TABLOCK,
	FIRSTROW = 2,
	FIELDTERMINATOR = ';'
);
PRINT'>>DONE.....';

PRINT '>> INSERTING Goods_Receipts';
BULK INSERT bronze.Goods_Receipts
FROM 'C:\Users\Abdu\Desktop\Projects\Graduation\Data_Goup\Goods_Receipts.csv'
WITH(
	TABLOCK,
	FIRSTROW = 2,
	FIELDTERMINATOR = ';'
);
PRINT'>>DONE.....';

PRINT '>> INSERTING Inventory_Snapshots';
BULK INSERT bronze.Inventory_Snapshots
FROM 'C:\Users\Abdu\Desktop\Projects\Graduation\Data_Goup\Inventory_Snapshots.csv'
WITH(
	TABLOCK,
	FIRSTROW = 2,
	FIELDTERMINATOR = ';'
);
PRINT'>>DONE.....';

PRINT '>> INSERTING Inventory_Transactions';
BULK INSERT bronze.Inventory_Transactions
FROM 'C:\Users\Abdu\Desktop\Projects\Graduation\Data_Goup\Inventory_Transactions.csv'
WITH(
	TABLOCK,
	FIRSTROW = 2,
	FIELDTERMINATOR = ';'
);
PRINT'>>DONE.....';

PRINT '>> INSERTING Machines';
BULK INSERT bronze.Machines
FROM 'C:\Users\Abdu\Desktop\Projects\Graduation\Data_Goup\Machines.csv'
WITH(
	TABLOCK,
	FIRSTROW = 2,
	FIELDTERMINATOR = ';'
);
PRINT'>>DONE.....';

PRINT '>> INSERTING Maintenance_Records';
BULK INSERT bronze.Maintenance_Records
FROM 'C:\Users\Abdu\Desktop\Projects\Graduation\Data_Goup\Maintenance_Records.csv'
WITH(
	TABLOCK,
	FIRSTROW = 2,
	FIELDTERMINATOR = ';'
);
PRINT'>>DONE.....';

PRINT '>> INSERTING Materials';
BULK INSERT bronze.Materials
FROM 'C:\Users\Abdu\Desktop\Projects\Graduation\Data_Goup\Materials.csv'
WITH(
	TABLOCK,
	FIRSTROW = 2,
	FIELDTERMINATOR = ';'
);
PRINT'>>DONE.....';

PRINT '>> INSERTING Material_Consumption';
BULK INSERT bronze.Material_Consumption
FROM 'C:\Users\Abdu\Desktop\Projects\Graduation\Data_Goup\Material_Consumption.csv'
WITH(
	TABLOCK,
	FIRSTROW = 2,
	FIELDTERMINATOR = ';'
);
PRINT'>>DONE.....';

PRINT '>> INSERTING Production_Lines';
BULK INSERT bronze.Production_Lines
FROM 'C:\Users\Abdu\Desktop\Projects\Graduation\Data_Goup\Production_Lines.csv'
WITH(
	TABLOCK,
	FIRSTROW = 2,
	FIELDTERMINATOR = ';'
);
PRINT'>>DONE.....';

PRINT '>> INSERTING Production_Orders';
BULK INSERT bronze.Production_Orders
FROM 'C:\Users\Abdu\Desktop\Projects\Graduation\Data_Goup\Production_Orders.csv'
WITH(
	TABLOCK,
	FIRSTROW = 2,
	FIELDTERMINATOR = ';'
);
PRINT'>>DONE.....';

PRINT '>> INSERTING Production_Plans';
BULK INSERT bronze.Production_Plans
FROM 'C:\Users\Abdu\Desktop\Projects\Graduation\Data_Goup\Production_Plans.csv'
WITH(
	TABLOCK,
	FIRSTROW = 2,
	FIELDTERMINATOR = ';'
);
PRINT'>>DONE.....';

PRINT '>> INSERTING Production_Quality_Checks';
BULK INSERT bronze.Production_Quality_Checks
FROM 'C:\Users\Abdu\Desktop\Projects\Graduation\Data_Goup\Production_Quality_Checks.csv'
WITH(
	TABLOCK,
	FIRSTROW = 2,
	FIELDTERMINATOR = ';'
);
PRINT'>>DONE.....';

PRINT '>> INSERTING Production_Records';
BULK INSERT bronze.Production_Records
FROM 'C:\Users\Abdu\Desktop\Projects\Graduation\Data_Goup\Production_Records.csv'
WITH(
	TABLOCK,
	FIRSTROW = 2,
	FIELDTERMINATOR = ';'
);
PRINT'>>DONE.....';

PRINT '>> INSERTING Products';
BULK INSERT bronze.Products
FROM 'C:\Users\Abdu\Desktop\Projects\Graduation\Data_Goup\Products.csv'
WITH(
	TABLOCK,
	FIRSTROW = 2,
	FIELDTERMINATOR = ';'
);
PRINT'>>DONE.....';

PRINT '>> INSERTING Purchase_Orders';
BULK INSERT bronze.Purchase_Orders
FROM 'C:\Users\Abdu\Desktop\Projects\Graduation\Data_Goup\Purchase_Orders.csv'
WITH(
	TABLOCK,
	FIRSTROW = 2,
	FIELDTERMINATOR = ';'
);
PRINT'>>DONE.....';

PRINT '>> INSERTING Purchase_Order_Lines';
BULK INSERT bronze.Purchase_Order_Lines
FROM 'C:\Users\Abdu\Desktop\Projects\Graduation\Data_Goup\Purchase_Order_Lines.csv'
WITH(
	TABLOCK,
	FIRSTROW = 2,
	FIELDTERMINATOR = ';'
);
PRINT'>>DONE.....';

PRINT '>> INSERTING Regions';
BULK INSERT bronze.Regions
FROM 'C:\Users\Abdu\Desktop\Projects\Graduation\Data_Goup\Regions.csv'
WITH(
	TABLOCK,
	FIRSTROW = 2,
	FIELDTERMINATOR = ';'
);
PRINT'>>DONE.....';

PRINT '>> INSERTING Sales_Orders';
BULK INSERT bronze.Sales_Orders
FROM 'C:\Users\Abdu\Desktop\Projects\Graduation\Data_Goup\Sales_Orders.csv'
WITH(
	TABLOCK,
	FIRSTROW = 2,
	FIELDTERMINATOR = ';'
);
PRINT'>>DONE.....'

PRINT '>> INSERTING Sales_Order_Lines';
BULK INSERT bronze.Sales_Order_Lines
FROM 'C:\Users\Abdu\Desktop\Projects\Graduation\Data_Goup\Sales_Order_Lines.csv'
WITH(
	TABLOCK,
	FIRSTROW = 2,
	FIELDTERMINATOR = ';'
);
PRINT'>>DONE.....';

PRINT '>> INSERTING Suppliers';
BULK INSERT bronze.Suppliers
FROM 'C:\Users\Abdu\Desktop\Projects\Graduation\Data_Goup\Suppliers.csv'
WITH(
	TABLOCK,
	FIRSTROW = 2,
	FIELDTERMINATOR = ';'
);
PRINT'>>DONE.....';

PRINT '>> INSERTING Warehouses';
BULK INSERT bronze.Warehouses
FROM 'C:\Users\Abdu\Desktop\Projects\Graduation\Data_Goup\Warehouses.csv'
WITH(
	TABLOCK,
	FIRSTROW = 2,
	FIELDTERMINATOR = ';'
);
PRINT'>>DONE.....';

END;
