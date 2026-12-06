/*
===============================================================================
DDL Script: Create Silver Tables
===============================================================================
Script Purpose:
    This script creates tables in the 'silver' schema, dropping existing tables 
    if they already exist.
===============================================================================
*/
PRINT '>> Creating table: silver.Bill_of_Materials';
DROP TABLE IF EXISTS silver.Bill_of_Materials;
CREATE TABLE silver.Bill_of_Materials(
  BOM_ID VARCHAR(50),
  Product_ID VARCHAR(50),
  Material_ID VARCHAR(50),
  Component_Type VARCHAR(50),
  Quantity_per_Case FLOAT,
  Unit_of_Measure VARCHAR(50),
  Scrap_Allowance_Pct FLOAT,
  BOM_Version VARCHAR(50),
  Effective_From DATE,
  Effective_To DATE,
  Is_Critical_Component VARCHAR(50),
  BOM_Status VARCHAR(50),
  Required_Quantity_Including_Scrap FLOAT,
  Scrap_Allowance_Quantity FLOAT
);
PRINT '>> Done: silver.Bill_of_Materials created Successfully';
PRINT '..............................................';
PRINT '>> Creating table: silver.Brand';
DROP TABLE IF EXISTS silver.Brands;
CREATE TABLE silver.Brands(
    Brand_ID VARCHAR(50), 
    Brand_Name VARCHAR(50), 
    Business_Category VARCHAR(50),
    Primary_Sub_Category VARCHAR(50), 
    Product_Family VARCHAR(50), 
    Brand_Scope VARCHAR(50), 
    Brand_Positioning VARCHAR(50), 
    Price_Tier VARCHAR(50), 
    Has_Zero_or_Low_Sugar_Variant VARCHAR(50), 
    Markets_Covered INT, 
    Simulated_Market_Coverage VARCHAR(500), 
    Number_of_SKUs INT, 
    Brand_Status VARCHAR(50),
);
PRINT '>> Done: silver.Brand created Successfully';
PRINT '..............................................';
PRINT '>> Creating table: silver.Cities'
DROP TABLE IF EXISTS silver.Cities;
CREATE TABLE silver.Cities(
   City_ID VARCHAR(50),
   City_Name VARCHAR(50),
   Region_ID VARCHAR(50),
   Country_ID VARCHAR(50),
   City_Tier VARCHAR(50),
   Urban_Classification VARCHAR(50),
   Is_Port_City VARCHAR(50),
   Is_National_Capital VARCHAR(50),
   Logistics_Zone VARCHAR(50),
   City_Status VARCHAR(50),
);
PRINT '>> Done: silver.Cities created Successfully';
PRINT '..............................................';
PRINT '>> Creating table: silver.Countries';
DROP TABLE IF EXISTS silver.Countries;
CREATE TABLE silver.Countries(
  Country_ID VARCHAR(50),
  Country_Name VARCHAR(50),
  ISO_Code VARCHAR(50),
  Continent VARCHAR(50),
  PepsiCo_Reporting_Division VARCHAR(50),
  Market_Type VARCHAR(50),
  Hemisphere VARCHAR(50),
  Currency_Code VARCHAR(50),
  Currency_Name VARCHAR(50),
  Avg_FX_Rate_per_USD_2025 Float,
  Price_Index_vs_US Float,
  Time_Zone VARCHAR(50),
  Country_Status VARCHAR(50),
);
PRINT '>> Done: silver.Countries created Successfully';
PRINT '..............................................';
PRINT '>> Creating table: silver.Customers';
DROP TABLE IF EXISTS silver.Customers;
CREATE TABLE silver.Customers(
  Customer_ID VARCHAR(50),
  Customer_Name VARCHAR(50),
  Customer_Type VARCHAR(50),
  Sales_Channel VARCHAR(50),
  Country_ID VARCHAR(50),
  Region_ID VARCHAR(50),
  City_ID VARCHAR(50),
  Serving_Warehouse_ID VARCHAR(50),
  Customer_Tier VARCHAR(50),
  Credit_Limit_USD INT,
  Payment_Terms VARCHAR(50),
  Currency VARCHAR(50),
  Customer_Since VARCHAR(50),
  Customer_Status VARCHAR(50),
);
PRINT '>> Done: silver.Customers created Successfully';
PRINT '..............................................';
PRINT '>> Creating table: silver.Deliveries';
DROP TABLE IF EXISTS silver.Deliveries;
CREATE TABLE silver.Deliveries(
  Delivery_ID VARCHAR(50),
  Sales_Order_ID VARCHAR(50),
  Customer_ID VARCHAR(50),
  Warehouse_ID VARCHAR(50),
  Delivery_Sequence INT,
  Shipment_Date VARCHAR(50),
  Expected_Delivery_Date VARCHAR(50),
  Actual_Delivery_Date VARCHAR(50),
  Transport_Mode VARCHAR(50),
  Carrier VARCHAR(50),
  Vehicle_Type VARCHAR(50),
  Distance_km INT,
  Total_Cases_Shipped FLOAT,
  Total_Gross_Weight_kg FLOAT,
  Freight_Cost_USD FLOAT,
  POD_Capture_Method VARCHAR(50),
  Delivery_Status VARCHAR(50),
  Delay_Reason VARCHAR(50),
);
PRINT '>> Done: silver.Deliveries created Successfully';
PRINT '..............................................';
PRINT '>> Creating table: silver.Delivery_Lines';
DROP TABLE IF EXISTS silver.Delivery_Lines;
CREATE TABLE silver.Delivery_Lines(
  Delivery_Line_ID VARCHAR(50),
  Delivery_ID VARCHAR(50),
  Sales_Order_Line_ID VARCHAR(50),
  Product_ID VARCHAR(50),
  Shipped_Qty_Cases INT,
  Delivered_Qty_Cases INT,
  Damaged_Qty_Cases INT,
  Returned_Qty_Cases INT,
  Batch_Number VARCHAR(50),
  Best_Before_Date VARCHAR(50),
  Line_Status VARCHAR(50),
);
PRINT '>> Done: silver.Delivery_Lines created Successfully';
PRINT '..............................................';
PRINT '>> Creating table: silver.Employees';
DROP TABLE IF EXISTS silver.Employees;
CREATE TABLE silver.Employees(
  Employee_ID VARCHAR(50),
  First_Name VARCHAR(50),
  Last_Name VARCHAR(50),
  Gender VARCHAR(50),
  Factory_ID VARCHAR(50),
  Department VARCHAR(50),
  Job_Title VARCHAR(50),
  Job_Level VARCHAR(50),
  Manager_Employee_ID VARCHAR(50),
  Employment_Type VARCHAR(50),
  Hire_Date DATE ,
  Shift_Pattern VARCHAR(50),
  Annual_Base_Salary_USD INT,
  Employee_Status VARCHAR(50),
  Termination_Date VARCHAR(50),
);
PRINT '>> Done: silver.Employees created Successfully';
PRINT '..............................................';
PRINT '>> Creating table: silver.Factories';
DROP TABLE IF EXISTS silver.Factories;
CREATE TABLE silver.Factories(
  Factory_ID VARCHAR(50),
  Factory_Name VARCHAR(50),
  Country_ID VARCHAR(50),
  City_ID VARCHAR(50),
  Factory_Type VARCHAR(50),
  Line_Types VARCHAR(500),
  Number_of_Production_Lines INT , 
  Site_Area_sqm INT ,
  Built_Up_Area_sqm INT ,
  Commissioning_Year INT ,
  Annual_Design_Capacity_Million_Units Float , 
  Operating_Shifts_per_Day Float ,
  Food_Safety_Certification VARCHAR(50),
  Environmental_Certification VARCHAR(50),
  Factory_Status VARCHAR(50),
);
PRINT '>> Done: silver.Factories created Successfully';
PRINT '..............................................';
PRINT '>> Creating table: silver.Goods_Receipts';
DROP TABLE IF EXISTS silver.Goods_Receipts;
CREATE TABLE silver.Goods_Receipts(
  Goods_Receipt_ID VARCHAR(50),
  Purchase_Order_ID VARCHAR(50),
  Supplier_ID VARCHAR(50),
  Warehouse_ID VARCHAR(50),
  Receipt_Sequence INT,
  Receipt_Date VARCHAR(50),
  Expected_Delivery_Date DATE,
  Days_Late INT,
  Delivery_Note_Number VARCHAR(50),
  Received_Amount FLOAT,
  Accepted_Amount FLOAT,
  Rejected_Amount FLOAT,
  Currency VARCHAR(50),
  Received_Amount_USD FLOAT,
  Inspection_Result VARCHAR(50),
  Rejection_Reason VARCHAR(50),
  Received_By_Employee_ID VARCHAR(50),
  GR_Status VARCHAR(50),
);
PRINT '>> Done: silver.Goods_Receipts created Successfully';
PRINT '..............................................';
PRINT '>> Creating table: silver.Inventory_Snapshots';
DROP TABLE IF EXISTS silver.Inventory_Snapshots;
CREATE TABLE silver.Inventory_Snapshots(
  Snapshot_ID VARCHAR(50),
  Snapshot_Date VARCHAR(50),
  Fiscal_Month VARCHAR(50),
  Warehouse_ID VARCHAR(50),
  Item_Type VARCHAR(50),
  Product_ID VARCHAR(50),
  Material_ID VARCHAR(50),
  Unit_of_Measure VARCHAR(50),
  Opening_Stock FLOAT,
  Quantity_Received FLOAT,
  Quantity_Issued FLOAT,
  Adjustment_Quantity FLOAT,
  Closing_Stock FLOAT,
  Unit_Cost_USD FLOAT,
  Closing_Stock_Value_USD FLOAT,
  Stock_Status VARCHAR(50),
  Calculated_Inventory_Value_USD FLOAT,
  Stock_Reconciliation_Diff INT,
);
PRINT '>> Done: silver.Inventory_Snapshots created Successfully';
PRINT '..............................................';
PRINT '>> Creating table: silver.Inventory_Transactions';
DROP TABLE IF EXISTS silver.Inventory_Transactions;
CREATE TABLE silver.Inventory_Transactions(
  Inventory_Transaction_ID VARCHAR(50),
  Transaction_Date VARCHAR(50),
  Warehouse_ID VARCHAR(50),
  Item_Type VARCHAR(50),
  Product_ID VARCHAR(50),
  Material_ID VARCHAR(50),
  Transaction_Type VARCHAR(50),
  Direction VARCHAR(50),
  Quantity FLOAT,
  Unit_of_Measure VARCHAR(50),
  Unit_Cost_USD FLOAT,
  Transaction_Value_USD FLOAT,
  Reference_Document_Type VARCHAR(50),
  Reference_Document_ID VARCHAR(50),
  Counterparty_Warehouse_ID VARCHAR(50),
  Reason_Code VARCHAR(50),
  Posted_By_Employee_ID VARCHAR(50),
  Transaction_Category VARCHAR(50),

);
PRINT '>> Done: silver.Inventory_Transactions created Successfully';
PRINT '..............................................';
PRINT '>> Creating table: silver.Machines';
DROP TABLE IF EXISTS silver.Machines;
CREATE TABLE silver.Machines (
  Machine_ID VARCHAR(50),
  Production_Line_ID VARCHAR(50),
  Factory_ID VARCHAR(50),
  Machine_Name VARCHAR(50),
  Machine_Type VARCHAR(50),
  Manufacturer VARCHAR(50),
  Model_Number VARCHAR(50),
  Serial_Number VARCHAR(50),
  Installation_Date DATE,
  Rated_Capacity_per_Hour INT,
  Power_kW FLOAT,
  Criticality VARCHAR(50),
  Maintenance_Strategy VARCHAR(50),
  PM_Interval_Days INT,
  Machine_Status VARCHAR(50),
);
PRINT '>> Done: silver.Machines created Successfully';
PRINT '..............................................';
PRINT '>> Creating table: silver.Maintenance_Records';
DROP TABLE IF EXISTS silver.Maintenance_Records;
CREATE TABLE silver.Maintenance_Records(
  Maintenance_ID VARCHAR(50),
  Work_Order_Number VARCHAR(50),
  Machine_ID VARCHAR(50),
  Production_Line_ID VARCHAR(50),
  Factory_ID VARCHAR(50),
  Maintenance_Type VARCHAR(50),
  Priority VARCHAR(50),
  Failure_Category VARCHAR(50),
  Description VARCHAR(500),
  Start_DateTime VARCHAR(50),
  End_DateTime VARCHAR(50),
  Downtime_Hours Float ,
  Technician_Employee_ID VARCHAR(50),
  Labor_Hours Float ,
  Spare_Parts_Cost_USD Float ,
  Labor_Cost_USD Float ,
  Total_Cost_USD Float,
  Maintenance_Status VARCHAR(50),
);
PRINT '>> Done: silver.Maintenance_Records created Successfully';
PRINT '..............................................';
PRINT '>> Creating table: silver.Materials';
DROP TABLE IF EXISTS silver.Materials;
CREATE TABLE silver.Materials(
  Material_ID VARCHAR(50),
  Material_Code VARCHAR(50),
  Material_Name VARCHAR(225),
  Material_Category VARCHAR(50),
  Material_Type VARCHAR(50),
  Unit_of_Measure VARCHAR(50),
  Standard_Cost_USD Float,
  Primary_Supplier_ID VARCHAR(50),
  Shelf_Life_Days Float,
  Storage_Condition VARCHAR(50),
  Allergen_Declaration VARCHAR(50),
  Hazard_Classification VARCHAR(50),
  Material_Status VARCHAR(50),
);
PRINT '>> Done: silver.Material created Successfully';
PRINT '..............................................';
PRINT '>> Creating table: silver.Material_Consumption';
DROP TABLE IF EXISTS silver.Material_Consumption;
CREATE TABLE silver.Material_Consumption(
  Consumption_ID VARCHAR(50),
  Production_Order_ID VARCHAR(50),
  Material_ID VARCHAR(50),
  BOM_ID VARCHAR(50),
  Factory_ID VARCHAR(50),
  Issue_Warehouse_ID VARCHAR(50),
  Consumption_Date VARCHAR(50),
  Unit_of_Measure VARCHAR(50),
  Standard_Quantity FLOAT,
  Actual_Quantity FLOAT,
  Variance_Quantity FLOAT,
  Unit_Cost_USD FLOAT,
  Actual_Cost_USD FLOAT,
  Variance_Cost_USD FLOAT,
  Variance_Reason VARCHAR(50),
  Material_Lot_Number VARCHAR(50),
  Consumption_Variance_Pct FLOAT,
  Consumption_Performance_Status VARCHAR(50),
  Is_Overconsumption CHAR(2),
  Consumption_Variance_Cost_Pct FLOAT
);
PRINT '>> Done: silver.Material_Consumption created Successfully';
PRINT '..............................................';
PRINT '>> Creating table: silver.Production_Lines';
DROP TABLE IF EXISTS silver.Production_Lines;
CREATE TABLE silver.Production_Lines (
  Production_Line_ID VARCHAR(50),
  Factory_ID VARCHAR(50),
  Line_Name VARCHAR(50),
  Line_Type VARCHAR(50),
  Product_Category VARCHAR(50),
  Design_Capacity_Units_per_Hour INT,
  Shifts_per_Day INT,
  Commissioning_Year INT,
  Automation_Level VARCHAR(50),
  OEE_Target_Pct FLOAT,
  Line_Supervisor_Employee_ID VARCHAR(50),
  Line_Status VARCHAR(50),
);
PRINT '>> Done: silver.Production_Lines created Successfully';
PRINT '..............................................';
PRINT '>> Creating table: silver.Production_Orders';
DROP TABLE IF EXISTS silver.Production_Orders;
CREATE TABLE silver.Production_Orders(
  Production_Order_ID VARCHAR(50),
  Plan_ID VARCHAR(50),
  Factory_ID VARCHAR(50),
  Production_Line_ID VARCHAR(50),
  Product_ID VARCHAR(50),
  Batch_Number VARCHAR(50),
  Order_Release_Date DATE,
  Scheduled_Start_Date DATE,
  Scheduled_End_Date DATE,
  Actual_Start_Date DATE,
  Actual_End_Date DATE,
  Start_Delay_Days FLOAT,
  Delay_Reason VARCHAR(50),
  Planned_Quantity_Cases INT,
  Actual_Quantity_Cases INT,
  Good_Quantity_Cases INT,
  Rejected_Quantity_Cases INT,
  Order_Status VARCHAR(50),
);
PRINT '>> Done: silver.Production_Orders created Successfully';
PRINT '..............................................';
PRINT '>> Creating table: silver.Production_Plans';
DROP TABLE IF EXISTS silver.Production_Plans;
CREATE TABLE silver.Production_Plans(
  Plan_ID VARCHAR(50),
  Factory_ID VARCHAR(50),
  Production_Line_ID VARCHAR(50),
  Product_ID VARCHAR(50),
  Plan_Month VARCHAR(50),
  Planned_Start_Date DATE,
  Planned_End_Date DATE,
  Demand_Forecast_Cases INT,
  Planned_Quantity_Cases INT,
  Number_of_Orders INT,
  Planner_Employee_ID VARCHAR(50),
  Plan_Version VARCHAR(50),
  Priority VARCHAR(50),
  Plan_Created_Date VARCHAR(50),
  Plan_Status VARCHAR(50),
);
PRINT '>> Done: silver.Production_Plans created Successfully';
PRINT '..............................................';
PRINT '>> Creating table: silver.Production_Quality_Checks';
DROP TABLE IF EXISTS silver.Production_Quality_Checks;
CREATE TABLE silver.Production_Quality_Checks(
  QC_Check_ID VARCHAR(50),
  Production_Order_ID VARCHAR(50),
  Production_Record_ID VARCHAR(50),
  Check_DateTime datetime2(0),
  Check_Stage VARCHAR(50),
  Parameter VARCHAR(50),
  Unit VARCHAR(50),
  Target_Value FLOAT,
  Lower_Spec_Limit FLOAT,
  Upper_Spec_Limit FLOAT,
  Measured_Value FLOAT,
  Sample_Size INT,
  Defects_Found INT,
  Result VARCHAR(50),
  Disposition VARCHAR(50),
  Inspector_Employee_ID VARCHAR(50),
);
PRINT '>> Done: silver.Production_Quality_Checks created Successfully';
PRINT '..............................................';
PRINT '>> Creating table: silver.Production_Records';
DROP TABLE IF EXISTS silver.Production_Records;
CREATE TABLE silver.Production_Records(
  Production_Record_ID VARCHAR(50),
  Production_Order_ID VARCHAR(50),
  Production_Line_ID VARCHAR(50),
  Production_Date VARCHAR(50),
  Shift VARCHAR(50),
  Shift_Supervisor_Employee_ID VARCHAR(50),
  Planned_Qty_Cases INT,
  Actual_Qty_Cases INT,
  Good_Qty_Cases INT,
  Rejected_Qty_Cases INT,
  Run_Time_Minutes INT,
  Downtime_Minutes INT,
  Downtime_Reason VARCHAR(50),
  Maintenance_ID VARCHAR(50),
  Record_Status VARCHAR(50),
);
PRINT '>> Done: silver.Production_Records created Successfully';
PRINT '..............................................';
PRINT '>> Creating table: silver.Products';
DROP TABLE IF EXISTS silver.Products;
CREATE TABLE silver.Products(
  Product_ID VARCHAR(50),
  Product_Name VARCHAR(500),
  Brand_ID VARCHAR(50),
  Product_Category VARCHAR(50),
  Sub_Category VARCHAR(50),
  Flavor VARCHAR(50),
  Package_Type VARCHAR(50),
  Net_Content INT ,
  Content_UoM VARCHAR(50),
  Units_per_Case INT ,
  Case_Gross_Weight_kg Float,
  Shelf_Life_Days INT ,
  Production_Line_Type VARCHAR(50),
  Sourcing_Type VARCHAR(50),
  Standard_Cost_USD_per_Unit Float,
  List_Price_USD_per_Unit Float,
  Launch_Date VARCHAR(50),
  Product_Status VARCHAR(50),
  Standard_Cost_USD_per_Case Float ,
  List_Price_USD_per_Case Float ,
  Gross_Margin_Pct Float ,
  Shelf_Life_Category VARCHAR(50)
);
PRINT '>> Done: silver.Products created Successfully';
PRINT '..............................................';
PRINT '>> Creating table: silver.Purchase_Orders';
DROP TABLE IF EXISTS silver.Purchase_Orders;
CREATE TABLE silver.Purchase_Orders (
  Purchase_Order_ID VARCHAR(50),
  Supplier_ID VARCHAR(50),
  Factory_ID VARCHAR(50),
  Ship_To_Warehouse_ID VARCHAR(50),
  Buyer_Employee_ID VARCHAR(50),
  Order_Date DATE,
  Expected_Delivery_Date DATE,
  Incoterm VARCHAR(50),
  Payment_Terms VARCHAR(50),
  Currency VARCHAR(50),
  FX_Rate_per_USD Float,
  Number_of_Lines INT,
  PO_Amount Float,
  PO_Amount_USD Float,
  PO_Status VARCHAR(50),
);
PRINT '>> Done: silver.Purchase_Orders created Successfully';
PRINT '..............................................';
PRINT '>> Creating table: silver.Purchase_Order_Lines';
DROP TABLE IF EXISTS silver.Purchase_Order_Lines;
CREATE TABLE silver.Purchase_Order_Lines (
  PO_Line_ID VARCHAR(50),
  Purchase_Order_ID VARCHAR(50),
  Line_Number INT,
  Material_ID VARCHAR(50),
  Ordered_Quantity INT,
  Unit_of_Measure VARCHAR(50),
  Unit_Price FLOAT,
  Currency VARCHAR(50),
  Line_Amount FLOAT,
  Line_Amount_USD FLOAT,
  Received_Quantity FLOAT,
  Accepted_Quantity FLOAT,
  Rejected_Quantity FLOAT,
  Open_Quantity FLOAT,
  Line_Status VARCHAR(50),
  Fulfillment_Rate_Pct FLOAT,
  Acceptance_Rate_Pct FLOAT ,
  Rejection_Rate_Pct FLOAT 
);
PRINT '>> Done: silver.Purchase_Order_Lines created Successfully';
PRINT '..............................................';
PRINT '>> Creating table: silver.Regions';
DROP TABLE IF EXISTS silver.Regions;
CREATE TABLE silver.Regions (
  Region_ID VARCHAR(50),
  Country_ID VARCHAR(50),
  Region_Name VARCHAR(50),
  Region_Type VARCHAR(50),
  Region_Code VARCHAR(50),
  Sales_Zone VARCHAR(50),
  Has_PepsiCo_Factory VARCHAR(50),
  Has_Distribution_Center VARCHAR(50),
  Distribution_Priority VARCHAR(50),
  Region_Status VARCHAR(50),
);
PRINT '>> Done: silver.Regions created Successfully';
PRINT '..............................................';
PRINT '>> Creating table: silver.Sales_Orders';
DROP TABLE IF EXISTS silver.Sales_Orders;
CREATE TABLE silver.Sales_Orders(
  Sales_Order_ID VARCHAR(50),
  Customer_ID VARCHAR(50),
  Order_Date DATE,
  Requested_Delivery_Date DATE,
  Fulfillment_Warehouse_ID VARCHAR(50),
  Fulfillment_Method VARCHAR(50),
  Sales_Channel VARCHAR(50),
  Order_Source VARCHAR(50),
  Currency VARCHAR(50),
  FX_Rate_per_USD FLOAT,
  Number_of_Lines INT,
  Gross_Amount FLOAT,
  Discount_Amount FLOAT,
  Net_Amount FLOAT,
  Net_Amount_USD FLOAT,
  Order_Status VARCHAR(50),
);
PRINT '>> Done: silver.Sales_Orders created Successfully';
PRINT '..............................................';
PRINT '>> Creating table: silver.Sales_Order_Lines';
DROP TABLE IF EXISTS silver.Sales_Order_Lines;
CREATE TABLE silver.Sales_Order_Lines(
  Sales_Order_Line_ID VARCHAR(50),
  Sales_Order_ID VARCHAR(50),
  Line_Number INT,
  Product_ID VARCHAR(50),
  Ordered_Qty_Cases INT,
  Unit_Price_per_Case FLOAT,
  Gross_Amount FLOAT,
  Discount_Pct FLOAT,
  Discount_Amount FLOAT,
  Net_Amount FLOAT,
  Net_Amount_USD FLOAT,
  Promotion_Type VARCHAR(50),
  Delivered_Qty_Cases INT,
  Line_Status VARCHAR(50),
  Undelivered_Qty_Cases FLOAT ,
  Fulfillment_Rate_Pct FLOAT
);
PRINT '>> Done: silver.Sales_Order_Lines created Successfully';
PRINT '..............................................';
PRINT '>> Creating table: silver.Suppliers';
DROP TABLE IF EXISTS silver.Suppliers;
CREATE TABLE silver.Suppliers(
  Supplier_ID VARCHAR(50),
  Supplier_Name VARCHAR(225),
  Supplier_Category VARCHAR(50),
  Supplier_Type VARCHAR(50),
  Country_ID VARCHAR(50),
  City_ID VARCHAR(50),
  Currency VARCHAR(50),
  Payment_Terms VARCHAR(50),
  Lead_Time_Days INT,
  Supplier_Tier VARCHAR(50),
  Certification VARCHAR(50),
  Contract_Start_Date VARCHAR(50),
  Contract_End_Date VARCHAR(50),
  Contract_Status VARCHAR(50),
);
PRINT '>> Done: silver.Supplier created Successfully';
PRINT '..............................................';
PRINT '>> Creating table: silver.Warehouses';
DROP TABLE IF EXISTS silver.Warehouses;
CREATE TABLE silver.Warehouses(
  Warehouse_ID VARCHAR(50),
  Warehouse_Name VARCHAR(50),
  Warehouse_Type VARCHAR(50),
  Factory_ID VARCHAR(50),
  City_ID VARCHAR(50),
  Country_ID VARCHAR(50),
  Storage_Class VARCHAR(50),
  Capacity_Pallets INT,
  Area_sqm INT,
  Dock_Doors INT,
  Racking_Type VARCHAR(50),
  Operating_Model VARCHAR(50),
  Warehouse_Manager_Employee_ID VARCHAR(50),
  Opened_Year SMALLINT,
  Warehouse_Status VARCHAR(50),
);

PRINT '>> Done: silver.Warehouses created Successfully';
PRINT '..............................................';