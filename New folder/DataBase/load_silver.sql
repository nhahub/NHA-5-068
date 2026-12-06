CREATE OR ALTER PROCEDURE silver.load_silver AS
BEGIN

PRINT'Cleaning and Inserting bronze.Bill_of_Materials into Silver.Bill_of_Materials';

TRUNCATE TABLE silver.Bill_of_Materials;
INSERT INTO silver.Bill_of_Materials (
    BOM_ID,
    Product_ID,
    Material_ID,
    Component_Type,
    Quantity_per_Case,
    Unit_of_Measure,
    Scrap_Allowance_Pct,
    BOM_Version,
    Effective_From,
    Effective_To,
    Is_Critical_Component,
    BOM_Status,
    Required_Quantity_Including_Scrap,
    Scrap_Allowance_Quantity
)
SELECT
    BOM_ID,
    Product_ID,
    Material_ID,
    Component_Type,
    Quantity_per_Case,
    Unit_of_Measure,
    Scrap_Allowance_Pct,
    BOM_Version,
    Effective_From,
    Effective_To,
    Is_Critical_Component,
    BOM_Status,
    Required_Quantity_Including_Scrap,
    Scrap_Allowance_Quantity
FROM (
    SELECT
        BOM_ID,
        Product_ID,
        Material_ID,
        Component_Type,
        Quantity_per_Case,
        CASE UPPER(TRIM(Unit_of_Measure))
            WHEN 'EA' THEN 'Each'
            WHEN 'L'  THEN 'Liter'
            WHEN 'M2' THEN 'Square Meter'
            WHEN 'KG' THEN 'Kilogram'
            ELSE Unit_of_Measure
        END AS Unit_of_Measure,
        Scrap_Allowance_Pct,
        BOM_Version,
        Effective_From,
        Effective_To,
        Is_Critical_Component,
        BOM_Status,
        Quantity_per_Case * (1 + Scrap_Allowance_Pct) AS Required_Quantity_Including_Scrap,
        Quantity_per_Case * Scrap_Allowance_Pct AS Scrap_Allowance_Quantity
    FROM bronze.Bill_of_Materials
) AS src;

PRINT'DONE...';
PRINT '..............................................';

PRINT'Cleaning and Inserting bronze.Brand into Silver.Brand';
TRUNCATE TABLE silver.Brands;
INSERT INTO silver.Brands (
    Brand_ID,
    Brand_Name,
    Business_Category,
    Primary_Sub_Category,
    Product_Family,
    Brand_Scope,
    Brand_Positioning,
    Price_Tier,
    Has_Zero_or_Low_Sugar_Variant,
    Markets_Covered,
    Simulated_Market_Coverage,
    Number_of_SKUs,
    Brand_Status
)
SELECT
    Brand_ID,
    Brand_Name,
    Business_Category,
    Primary_Sub_Category,
    Product_Family,
    Brand_Scope,
    Brand_Positioning,
    Price_Tier,
    Has_Zero_or_Low_Sugar_Variant,
    Markets_Covered,
    Simulated_Market_Coverage,
    Number_of_SKUs,
    Brand_Status
FROM (
    SELECT
        Brand_ID,
        Brand_Name,
        Business_Category,
        Primary_Sub_Category,
        Product_Family,
        Brand_Scope,
        Brand_Positioning,
        Price_Tier,
        Has_Zero_or_Low_Sugar_Variant,
        Markets_Covered,
        Simulated_Market_Coverage,
        Number_of_SKUs,
        Brand_Status
    FROM bronze.Brands
) AS src;

PRINT'DONE...';
PRINT '..............................................';


PRINT'Cleaning and Inserting bronze.Cities into Silver.Cities';
TRUNCATE TABLE silver.Cities;
INSERT INTO silver.Cities (
    City_ID,
    City_Name,
    Region_ID,
    Country_ID,
    City_Tier,
    Urban_Classification,
    Is_Port_City,
    Is_National_Capital,
    Logistics_Zone,
    City_Status
)
SELECT
    City_ID,
    City_Name,
    Region_ID,
    Country_ID,
    City_Tier,
    Urban_Classification,
    Is_Port_City,
    Is_National_Capital,
    Logistics_Zone,
    City_Status
FROM (
    SELECT
        City_ID,
        City_Name,
        Region_ID,
        Country_ID,
        City_Tier,
        Urban_Classification,
        Is_Port_City,
        Is_National_Capital,
        Logistics_Zone,
        City_Status
    FROM bronze.Cities
) AS src;

PRINT'DONE...';
PRINT '..............................................';

PRINT'Cleaning and Inserting bronze.Countries into Silver.Countries';
TRUNCATE TABLE silver.Countries;
INSERT INTO silver.Countries (
    Country_ID,
    Country_Name,
    ISO_Code,
    Continent,
    PepsiCo_Reporting_Division,
    Market_Type,
    Hemisphere,
    Currency_Code,
    Currency_Name,
    Avg_FX_Rate_per_USD_2025,
    Price_Index_vs_US,
    Time_Zone,
    Country_Status
)
SELECT
    Country_ID,
    Country_Name,
    ISO_Code,
    Continent,
    PepsiCo_Reporting_Division,
    Market_Type,
    Hemisphere,
    Currency_Code,
    Currency_Name,
    Avg_FX_Rate_per_USD_2025,
    Price_Index_vs_US,
    Time_Zone,
    Country_Status
FROM (
    SELECT
        Country_ID,
        Country_Name,
        ISO_Code,
        Continent,
        PepsiCo_Reporting_Division,
        Market_Type,
        Hemisphere,
        Currency_Code,
        Currency_Name,
        Avg_FX_Rate_per_USD_2025,
        Price_Index_vs_US,
        Time_Zone,
        Country_Status
    FROM bronze.Countries
) AS src;

PRINT'DONE...';
PRINT '..............................................';

PRINT'Cleaning and Inserting bronze.Customers into Silver.Customers';
TRUNCATE TABLE silver.Customers;
INSERT INTO silver.Customers (
    Customer_ID,
    Customer_Name,
    Customer_Type,
    Sales_Channel,
    Country_ID,
    Region_ID,
    City_ID,
    Serving_Warehouse_ID,
    Customer_Tier,
    Credit_Limit_USD,
    Payment_Terms,
    Currency,
    Customer_Since,
    Customer_Status
)
SELECT
    Customer_ID,
    Customer_Name,
    Customer_Type,
    Sales_Channel,
    Country_ID,
    Region_ID,
    City_ID,
    Serving_Warehouse_ID,
    Customer_Tier,
    Credit_Limit_USD,
    Payment_Terms,
    Currency,
    Customer_Since,
    Customer_Status
FROM (
    SELECT
        Customer_ID,
        Customer_Name,
        Customer_Type,
        Sales_Channel,
        Country_ID,
        Region_ID,
        City_ID,
        Serving_Warehouse_ID,
        Customer_Tier,
        Credit_Limit_USD,
        Payment_Terms,
        Currency,
        Customer_Since,
        Customer_Status
    FROM bronze.Customers
) AS src;

PRINT'DONE...';
PRINT '..............................................';

PRINT'Cleaning and Inserting bronze.Deliveries into Silver.Deliveries';
TRUNCATE TABLE silver.Deliveries;
INSERT INTO silver.Deliveries (
    Delivery_ID,
    Sales_Order_ID,
    Customer_ID,
    Warehouse_ID,
    Delivery_Sequence,
    Shipment_Date,
    Expected_Delivery_Date,
    Actual_Delivery_Date,
    Transport_Mode,
    Carrier,
    Vehicle_Type,
    Distance_km,
    Total_Cases_Shipped,
    Total_Gross_Weight_kg,
    Freight_Cost_USD,
    POD_Capture_Method,
    Delivery_Status,
    Delay_Reason
)
SELECT
    Delivery_ID,
    Sales_Order_ID,
    Customer_ID,
    Warehouse_ID,
    Delivery_Sequence,
    Shipment_Date,
    Expected_Delivery_Date,
    Actual_Delivery_Date,
    Transport_Mode,
    Carrier,
    Vehicle_Type,
    Distance_km,
    Total_Cases_Shipped,
    Total_Gross_Weight_kg,
    Freight_Cost_USD,
    POD_Capture_Method,
    Delivery_Status,
    Delay_Reason
FROM (
    SELECT
        Delivery_ID,
        Sales_Order_ID,
        Customer_ID,
        Warehouse_ID,
        Delivery_Sequence,
        Shipment_Date,
        Expected_Delivery_Date,
        Actual_Delivery_Date,
        Transport_Mode,
        Carrier,
        Vehicle_Type,
        Distance_km,
        Total_Cases_Shipped,
        Total_Gross_Weight_kg,
        Freight_Cost_USD,
        POD_Capture_Method,
        Delivery_Status,
        CASE
            WHEN Delay_Reason IS NULL
              OR UPPER(Delay_Reason) IN ('', 'NULL', 'NAN', 'NONE')
                THEN 'No Delay'
            ELSE Delay_Reason
        END AS Delay_Reason
    FROM bronze.Deliveries
) AS src;

PRINT'DONE...';
PRINT '..............................................';



PRINT'Cleaning and Inserting bronze.Delivery_Lines into Silver.Delivery_Lines';
TRUNCATE TABLE silver.Delivery_Lines;
INSERT INTO silver.Delivery_Lines (
    Delivery_Line_ID,
    Delivery_ID,
    Sales_Order_Line_ID,
    Product_ID,
    Shipped_Qty_Cases,
    Delivered_Qty_Cases,
    Damaged_Qty_Cases,
    Returned_Qty_Cases,
    Batch_Number,
    Best_Before_Date,
    Line_Status
)
SELECT
    Delivery_Line_ID,
    Delivery_ID,
    Sales_Order_Line_ID,
    Product_ID,
    Shipped_Qty_Cases,
    Delivered_Qty_Cases,
    Damaged_Qty_Cases,
    Returned_Qty_Cases,
    Batch_Number,
    Best_Before_Date,
    Line_Status
FROM (
    SELECT
        Delivery_Line_ID,
        Delivery_ID,
        Sales_Order_Line_ID,
        Product_ID,
        Shipped_Qty_Cases,
        Delivered_Qty_Cases,
        Damaged_Qty_Cases,
        Returned_Qty_Cases,
        Batch_Number,
        Best_Before_Date,
        Line_Status
    FROM bronze.Delivery_Lines
) AS src;

PRINT'DONE...';
PRINT '..............................................';

PRINT'Cleaning and Inserting bronze.Employees into Silver.Employees';
TRUNCATE TABLE silver.Employees;
INSERT INTO silver.Employees (
    Employee_ID,
    First_Name,
    Last_Name,
    Gender,
    Factory_ID,
    Department,
    Job_Title,
    Job_Level,
    Manager_Employee_ID,
    Employment_Type,
    Hire_Date,
    Shift_Pattern,
    Annual_Base_Salary_USD,
    Employee_Status,
    Termination_Date
)
SELECT
    Employee_ID,
    First_Name,
    Last_Name,
    Gender,
    Factory_ID,
    Department,
    Job_Title,
    Job_Level,
    Manager_Employee_ID,
    Employment_Type,
    Hire_Date,
    Shift_Pattern,
    Annual_Base_Salary_USD,
    Employee_Status,
    Termination_Date
FROM (
    SELECT
        Employee_ID,
        First_Name,
        Last_Name,
        Gender,
        Factory_ID,
        Department,
        Job_Title,
        Job_Level,
        Manager_Employee_ID,
        Employment_Type,
        Hire_Date,
        Shift_Pattern,
        Annual_Base_Salary_USD,
        Employee_Status,
        Termination_Date
    FROM bronze.Employees
) AS src;

PRINT'DONE...';
PRINT '..............................................';

PRINT'Cleaning and Inserting bronze.Factories into Silver.Factories';
TRUNCATE TABLE silver.Factories;
INSERT INTO silver.Factories (
    Factory_ID,
    Factory_Name,
    Country_ID,
    City_ID,
    Factory_Type,
    Line_Types,
    Number_of_Production_Lines,
    Site_Area_sqm,
    Built_Up_Area_sqm,
    Commissioning_Year,
    Annual_Design_Capacity_Million_Units,
    Operating_Shifts_per_Day,
    Food_Safety_Certification,
    Environmental_Certification,
    Factory_Status
)
SELECT
    Factory_ID,
    Factory_Name,
    Country_ID,
    City_ID,
    Factory_Type,
    Line_Types,
    Number_of_Production_Lines,
    Site_Area_sqm,
    Built_Up_Area_sqm,
    Commissioning_Year,
    Annual_Design_Capacity_Million_Units,
    Operating_Shifts_per_Day,
    Food_Safety_Certification,
    Environmental_Certification,
    Factory_Status
FROM (
    SELECT
        Factory_ID,
        Factory_Name,
        Country_ID,
        City_ID,
        Factory_Type,
        Line_Types,
        Number_of_Production_Lines,
        Site_Area_sqm,
        Built_Up_Area_sqm,
        Commissioning_Year,
        Annual_Design_Capacity_Million_Units,
        Operating_Shifts_per_Day,
        Food_Safety_Certification,
        Environmental_Certification,
        Factory_Status
    FROM bronze.Factories
) AS src;

PRINT'DONE...';
PRINT '..............................................';

PRINT'Cleaning and Inserting bronze.Goods_Receipts into Silver.Goods_Receipts';
TRUNCATE TABLE silver.Goods_Receipts;
INSERT INTO silver.Goods_Receipts (
    Goods_Receipt_ID,
    Purchase_Order_ID,
    Supplier_ID,
    Warehouse_ID,
    Receipt_Sequence,
    Receipt_Date,
    Expected_Delivery_Date,
    Days_Late,
    Delivery_Note_Number,
    Received_Amount,
    Accepted_Amount,
    Rejected_Amount,
    Currency,
    Received_Amount_USD,
    Inspection_Result,
    Rejection_Reason,
    Received_By_Employee_ID,
    GR_Status
)
SELECT
    Goods_Receipt_ID,
    Purchase_Order_ID,
    Supplier_ID,
    Warehouse_ID,
    Receipt_Sequence,
    Receipt_Date,
    Expected_Delivery_Date,
    Days_Late,
    Delivery_Note_Number,
    Received_Amount,
    Accepted_Amount,
    Rejected_Amount,
    Currency,
    Received_Amount_USD,
    Inspection_Result,
    Rejection_Reason,
    Received_By_Employee_ID,
    GR_Status
FROM (
    SELECT
        Goods_Receipt_ID,
        Purchase_Order_ID,
        Supplier_ID,
        Warehouse_ID,
        Receipt_Sequence,
        Receipt_Date,
        Expected_Delivery_Date,
        Days_Late,
        Delivery_Note_Number,
        Received_Amount,
        Accepted_Amount,
        Rejected_Amount,
        Currency,
        Received_Amount_USD,
        Inspection_Result,
        CASE
            WHEN Rejection_Reason IS NULL
              OR UPPER(Rejection_Reason) IN ('', 'NULL', 'NAN', 'NONE')
                THEN 'No Rejection'
            ELSE Rejection_Reason
        END AS Rejection_Reason,
        Received_By_Employee_ID,
        GR_Status
    FROM bronze.Goods_Receipts
) AS src;
PRINT'DONE...';
PRINT '..............................................';

PRINT'Cleaning and Inserting bronze.Inventory_Snapshots into Silver.Inventory_Snapshots';
TRUNCATE TABLE silver.Inventory_Snapshots;
INSERT INTO silver.Inventory_Snapshots (
    Snapshot_ID,
    Snapshot_Date,
    Fiscal_Month,
    Warehouse_ID,
    Item_Type,
    Product_ID,
    Material_ID,
    Unit_of_Measure,
    Opening_Stock,
    Quantity_Received,
    Quantity_Issued,
    Adjustment_Quantity,
    Closing_Stock,
    Unit_Cost_USD,
    Closing_Stock_Value_USD,
    Stock_Status,
    Calculated_Inventory_Value_USD,
    Stock_Reconciliation_Diff
)
SELECT
    Snapshot_ID,
    Snapshot_Date,
    Fiscal_Month,
    Warehouse_ID,
    Item_Type,
    Product_ID,
    Material_ID,
    Unit_of_Measure,
    Opening_Stock,
    Quantity_Received,
    Quantity_Issued,
    Adjustment_Quantity,
    Closing_Stock,
    Unit_Cost_USD,
    Closing_Stock_Value_USD,
    Stock_Status,
    Calculated_Inventory_Value_USD,
    Stock_Reconciliation_Diff
FROM (
    SELECT
        Snapshot_ID,
        Snapshot_Date,
        Fiscal_Month,
        Warehouse_ID,
        Item_Type,
        Product_ID,
        Material_ID,
        CASE UPPER(Unit_of_Measure)
            WHEN 'EA' THEN 'Each'
            WHEN 'L'  THEN 'Liter'
            WHEN 'M2' THEN 'Square Meter'
            WHEN 'KG' THEN 'Kilogram'
            ELSE Unit_of_Measure
        END AS Unit_of_Measure,
        Opening_Stock,
        Quantity_Received,
        Quantity_Issued,
        Adjustment_Quantity,
        Closing_Stock,
        Unit_Cost_USD,
        Closing_Stock_Value_USD,
        Stock_Status,
        Closing_Stock * Unit_Cost_USD AS Calculated_Inventory_Value_USD,
        CAST(
            ROUND(
                Opening_Stock
                + Quantity_Received
                - Quantity_Issued
                + Adjustment_Quantity
                - Closing_Stock,
                0
            ) AS INT
        ) AS Stock_Reconciliation_Diff
    FROM bronze.Inventory_Snapshots
) AS src;
PRINT'DONE...';
PRINT '..............................................';

PRINT'Cleaning and Inserting bronze.Inventory_Transactions into Silver.Inventory_Transactions';
TRUNCATE TABLE silver.Inventory_Transactions;
INSERT INTO silver.Inventory_Transactions (
    Inventory_Transaction_ID,
    Transaction_Date,
    Warehouse_ID,
    Item_Type,
    Product_ID,
    Material_ID,
    Transaction_Type,
    Direction,
    Quantity,
    Unit_of_Measure,
    Unit_Cost_USD,
    Transaction_Value_USD,
    Reference_Document_Type,
    Reference_Document_ID,
    Counterparty_Warehouse_ID,
    Reason_Code,
    Posted_By_Employee_ID,
    Transaction_Category
)
SELECT
    Inventory_Transaction_ID,
    Transaction_Date,
    Warehouse_ID,
    Item_Type,
    Product_ID,
    Material_ID,
    Transaction_Type,
    Direction,
    Quantity,
    Unit_of_Measure,
    Unit_Cost_USD,
    Transaction_Value_USD,
    Reference_Document_Type,
    Reference_Document_ID,
    Counterparty_Warehouse_ID,
    Reason_Code,
    Posted_By_Employee_ID,
    Transaction_Category
FROM (
    SELECT
        Inventory_Transaction_ID,
        Transaction_Date,
        Warehouse_ID,
        Item_Type,
        Product_ID,
        Material_ID,
        Transaction_Type,
        Direction,
        CASE
            WHEN Direction = 'IN' THEN ABS(Quantity)
            WHEN Direction = 'OUT' THEN -ABS(Quantity)
            ELSE Quantity
        END AS Quantity,
        CASE UPPER(Unit_of_Measure)
            WHEN 'EA' THEN 'Each'
            WHEN 'L'  THEN 'Liter'
            WHEN 'M2' THEN 'Square Meter'
            WHEN 'KG' THEN 'Kilogram'
            ELSE Unit_of_Measure
        END AS Unit_of_Measure,
        Unit_Cost_USD,
        Transaction_Value_USD,
        Reference_Document_Type,
        Reference_Document_ID,
        Counterparty_Warehouse_ID,
        Reason_Code,
        Posted_By_Employee_ID,
        CASE
            WHEN Transaction_Type = 'Goods Receipt'
                THEN 'Procurement'
            WHEN Transaction_Type = 'Sales Dispatch'
                THEN 'Customer Demand'
            WHEN Transaction_Type = 'Production Issue'
                THEN 'Production Consumption'
            WHEN Transaction_Type = 'Production Receipt'
                THEN 'Production Output'
            WHEN Transaction_Type IN (
                'Stock Transfer In',
                'Stock Transfer Out'
            )
                THEN 'Internal Transfer'
            WHEN Transaction_Type = 'Stock Adjustment'
                THEN 'Inventory Adjustment'
            ELSE Transaction_Type
        END AS Transaction_Category
    FROM bronze.Inventory_Transactions
) AS src;
PRINT'DONE...';
PRINT '..............................................';


PRINT'Cleaning and Inserting bronze.Machines into Silver.Machines';
TRUNCATE TABLE silver.Machines;
INSERT INTO silver.Machines (
    Machine_ID,
    Production_Line_ID,
    Factory_ID,
    Machine_Name,
    Machine_Type,
    Manufacturer,
    Model_Number,
    Serial_Number,
    Installation_Date,
    Rated_Capacity_per_Hour,
    Power_kW,
    Criticality,
    Maintenance_Strategy,
    PM_Interval_Days,
    Machine_Status
)
SELECT
    Machine_ID,
    Production_Line_ID,
    Factory_ID,
    Machine_Name,
    Machine_Type,
    Manufacturer,
    Model_Number,
    Serial_Number,
    Installation_Date,
    Rated_Capacity_per_Hour,
    Power_kW,
    Criticality,
    Maintenance_Strategy,
    PM_Interval_Days,
    Machine_Status
FROM (
    SELECT
        Machine_ID,
        Production_Line_ID,
        Factory_ID,
        Machine_Name,
        Machine_Type,
        Manufacturer,
        Model_Number,
        Serial_Number,
        Installation_Date,
        Rated_Capacity_per_Hour,
        Power_kW,
        Criticality,
        Maintenance_Strategy,
        PM_Interval_Days,
        Machine_Status
    FROM bronze.Machines
) AS src;


PRINT'DONE...';
PRINT '..............................................';


PRINT'Cleaning and Inserting bronze.Maintenance_Records into Silver.Maintenance_Records';
TRUNCATE TABLE silver.Maintenance_Records;
INSERT INTO silver.Maintenance_Records (
    Maintenance_ID,
    Work_Order_Number,
    Machine_ID,
    Production_Line_ID,
    Factory_ID,
    Maintenance_Type,
    Priority,
    Failure_Category,
    Description,
    Start_DateTime,
    End_DateTime,
    Downtime_Hours,
    Technician_Employee_ID,
    Labor_Hours,
    Spare_Parts_Cost_USD,
    Labor_Cost_USD,
    Total_Cost_USD,
    Maintenance_Status
)
SELECT
    Maintenance_ID,
    Work_Order_Number,
    Machine_ID,
    Production_Line_ID,
    Factory_ID,
    Maintenance_Type,
    Priority,
    Failure_Category,
    Description,
    Start_DateTime,
    End_DateTime,
    Downtime_Hours,
    Technician_Employee_ID,
    Labor_Hours,
    Spare_Parts_Cost_USD,
    Labor_Cost_USD,
    Total_Cost_USD,
    Maintenance_Status
FROM (
    SELECT
        Maintenance_ID,
        Work_Order_Number,
        Machine_ID,
        Production_Line_ID,
        Factory_ID,
        Maintenance_Type,
        Priority,
        Failure_Category,
        Description,
        Start_DateTime,
        End_DateTime,
        Downtime_Hours,
        Technician_Employee_ID,
        Labor_Hours,
        Spare_Parts_Cost_USD,
        Labor_Cost_USD,
        Total_Cost_USD,
        Maintenance_Status
    FROM bronze.Maintenance_Records
) AS src;

PRINT'DONE...';
PRINT '..............................................';

PRINT'Cleaning and Inserting bronze.Materials into Silver.Materials';
TRUNCATE TABLE silver.Materials;
INSERT INTO silver.Materials (
    Material_ID,
    Material_Code,
    Material_Name,
    Material_Category,
    Material_Type,
    Unit_of_Measure,
    Standard_Cost_USD,
    Primary_Supplier_ID,
    Shelf_Life_Days,
    Storage_Condition,
    Allergen_Declaration,
    Hazard_Classification,
    Material_Status
)
SELECT
    Material_ID,
    Material_Code,
    Material_Name,
    Material_Category,
    Material_Type,
    Unit_of_Measure,
    Standard_Cost_USD,
    Primary_Supplier_ID,
    Shelf_Life_Days,
    Storage_Condition,
    Allergen_Declaration,
    Hazard_Classification,
    Material_Status
FROM (
    SELECT
        Material_ID,
        Material_Code,
        Material_Name,
        Material_Category,
        Material_Type,
        CASE UPPER(Unit_of_Measure)
            WHEN 'EA' THEN 'Each'
            WHEN 'L'  THEN 'Liter'
            WHEN 'M2' THEN 'Square Meter'
            WHEN 'KG' THEN 'Kilogram'
            ELSE Unit_of_Measure
        END AS Unit_of_Measure,
        Standard_Cost_USD,
        Primary_Supplier_ID,
        CASE
            WHEN Material_Category = 'Utility & Gas' THEN NULL
            ELSE Shelf_Life_Days
        END AS Shelf_Life_Days,
        Storage_Condition,
        Allergen_Declaration,
        Hazard_Classification,
        Material_Status
    FROM bronze.Materials
) AS src;

PRINT'DONE...';
PRINT '..............................................';

PRINT'Cleaning and Inserting bronze.Material_Consumption into Silver.Material_Consumption';
TRUNCATE TABLE silver.Material_Consumption;
INSERT INTO silver.Material_Consumption (
    Consumption_ID,
    Production_Order_ID,
    Material_ID,
    BOM_ID,
    Factory_ID,
    Issue_Warehouse_ID,
    Consumption_Date,
    Unit_of_Measure,
    Standard_Quantity,
    Actual_Quantity,
    Variance_Quantity,
    Unit_Cost_USD,
    Actual_Cost_USD,
    Variance_Cost_USD,
    Variance_Reason,
    Material_Lot_Number,
    Consumption_Variance_Pct,
    Consumption_Performance_Status,
    Is_Overconsumption,
    Consumption_Variance_Cost_Pct
)
SELECT
    Consumption_ID,
    Production_Order_ID,
    Material_ID,
    BOM_ID,
    Factory_ID,
    Issue_Warehouse_ID,
    Consumption_Date,
    Unit_of_Measure,
    Standard_Quantity,
    Actual_Quantity,
    Variance_Quantity,
    Unit_Cost_USD,
    Actual_Cost_USD,
    Variance_Cost_USD,
    Variance_Reason,
    Material_Lot_Number,
    Consumption_Variance_Pct,
    Consumption_Performance_Status,
    Is_Overconsumption,
    Consumption_Variance_Cost_Pct
FROM (
    SELECT
        Consumption_ID,
        Production_Order_ID,
        Material_ID,
        BOM_ID,
        Factory_ID,
        Issue_Warehouse_ID,
        Consumption_Date,
        CASE UPPER(Unit_of_Measure)
            WHEN 'EA' THEN 'Each'
            WHEN 'L'  THEN 'Liter'
            WHEN 'M2' THEN 'Square Meter'
            WHEN 'KG' THEN 'Kilogram'
            ELSE Unit_of_Measure
        END AS Unit_of_Measure,
        Standard_Quantity,
        Actual_Quantity,
        Variance_Quantity,
        Unit_Cost_USD,
        Actual_Cost_USD,
        Variance_Cost_USD,
        Variance_Reason,
        Material_Lot_Number,
        (Actual_Quantity - Standard_Quantity) * 100.0
            / NULLIF(Standard_Quantity, 0) AS Consumption_Variance_Pct,
        CASE
            WHEN Actual_Quantity > Standard_Quantity
                THEN 'Overconsumption'
            WHEN Actual_Quantity < Standard_Quantity
                THEN 'Underconsumption'
            ELSE 'Matched Standard'
        END AS Consumption_Performance_Status,
        CASE
            WHEN Variance_Quantity > 0 THEN '1'
            ELSE '0'
        END AS Is_Overconsumption,
        Variance_Cost_USD * 100.0
            / NULLIF(Standard_Quantity * Unit_Cost_USD, 0) AS Consumption_Variance_Cost_Pct
    FROM bronze.Material_Consumption
) AS src;
PRINT'DONE...';
PRINT '..............................................';



PRINT'Cleaning and Inserting bronze.Production_Lines into Silver.Production_Lines';
TRUNCATE TABLE silver.Production_Lines;
INSERT INTO silver.Production_Lines (
    Production_Line_ID,
    Factory_ID,
    Line_Name,
    Line_Type,
    Product_Category,
    Design_Capacity_Units_per_Hour,
    Shifts_per_Day,
    Commissioning_Year,
    Automation_Level,
    OEE_Target_Pct,
    Line_Supervisor_Employee_ID,
    Line_Status
)
SELECT
    Production_Line_ID,
    Factory_ID,
    Line_Name,
    Line_Type,
    Product_Category,
    Design_Capacity_Units_per_Hour,
    Shifts_per_Day,
    Commissioning_Year,
    Automation_Level,
    OEE_Target_Pct,
    Line_Supervisor_Employee_ID,
    Line_Status
FROM (
    SELECT
        Production_Line_ID,
        Factory_ID,
        Line_Name,
        Line_Type,
        Product_Category,
        Design_Capacity_Units_per_Hour,
        Shifts_per_Day,
        Commissioning_Year,
        Automation_Level,
        OEE_Target_Pct,
        Line_Supervisor_Employee_ID,
        Line_Status
    FROM bronze.Production_Lines
) AS src;

PRINT'DONE...';
PRINT '..............................................';


PRINT'Cleaning and Inserting bronze.Production_Orders into Silver.Production_Orders';
TRUNCATE TABLE silver.Production_Orders;
INSERT INTO silver.Production_Orders (
    Production_Order_ID,
    Plan_ID,
    Factory_ID,
    Production_Line_ID,
    Product_ID,
    Batch_Number,
    Order_Release_Date,
    Scheduled_Start_Date,
    Scheduled_End_Date,
    Actual_Start_Date,
    Actual_End_Date,
    Start_Delay_Days,
    Delay_Reason,
    Planned_Quantity_Cases,
    Actual_Quantity_Cases,
    Good_Quantity_Cases,
    Rejected_Quantity_Cases,
    Order_Status
)
SELECT
    Production_Order_ID,
    Plan_ID,
    Factory_ID,
    Production_Line_ID,
    Product_ID,
    Batch_Number,
    Order_Release_Date,
    Scheduled_Start_Date,
    Scheduled_End_Date,
    Actual_Start_Date,
    Actual_End_Date,
    Start_Delay_Days,
    Delay_Reason,
    Planned_Quantity_Cases,
    Actual_Quantity_Cases,
    Good_Quantity_Cases,
    Rejected_Quantity_Cases,
    Order_Status
FROM (
    SELECT
        Production_Order_ID,
        Plan_ID,
        Factory_ID,
        Production_Line_ID,
        Product_ID,
        Batch_Number,
        Order_Release_Date,
        Scheduled_Start_Date,
        Scheduled_End_Date,
        Actual_Start_Date,
        Actual_End_Date,
        Start_Delay_Days,
        Delay_Reason,
        Planned_Quantity_Cases,
        Actual_Quantity_Cases,
        Good_Quantity_Cases,
        Rejected_Quantity_Cases,
        Order_Status
    FROM bronze.Production_Orders
) AS src;


PRINT'DONE...';
PRINT '..............................................';




PRINT'Cleaning and Inserting bronze.Production_Plans into Silver.Production_Plans';
TRUNCATE TABLE silver.Production_Plans;
INSERT INTO silver.Production_Plans (
    Plan_ID,
    Factory_ID,
    Production_Line_ID,
    Product_ID,
    Plan_Month,
    Planned_Start_Date,
    Planned_End_Date,
    Demand_Forecast_Cases,
    Planned_Quantity_Cases,
    Number_of_Orders,
    Planner_Employee_ID,
    Plan_Version,
    Priority,
    Plan_Created_Date,
    Plan_Status
)
SELECT
    Plan_ID,
    Factory_ID,
    Production_Line_ID,
    Product_ID,
    Plan_Month,
    Planned_Start_Date,
    Planned_End_Date,
    Demand_Forecast_Cases,
    Planned_Quantity_Cases,
    Number_of_Orders,
    Planner_Employee_ID,
    Plan_Version,
    Priority,
    Plan_Created_Date,
    Plan_Status
FROM (
    SELECT
        Plan_ID,
        Factory_ID,
        Production_Line_ID,
        Product_ID,
        Plan_Month,
        Planned_Start_Date,
        Planned_End_Date,
        Demand_Forecast_Cases,
        Planned_Quantity_Cases,
        Number_of_Orders,
        Planner_Employee_ID,
        Plan_Version,
        Priority,
        Plan_Created_Date,
        Plan_Status
    FROM bronze.Production_Plans
) AS src;

PRINT'DONE...';
PRINT '..............................................';

PRINT'Cleaning and Inserting bronze.Production_Quality_Checks into Silver.Production_Quality_Checks';
TRUNCATE TABLE silver.Production_Quality_Checks;
INSERT INTO silver.Production_Quality_Checks (
    QC_Check_ID,
    Production_Order_ID,
    Production_Record_ID,
    Check_DateTime,
    Check_Stage,
    Parameter,
    Unit,
    Target_Value,
    Lower_Spec_Limit,
    Upper_Spec_Limit,
    Measured_Value,
    Sample_Size,
    Defects_Found,
    Result,
    Disposition,
    Inspector_Employee_ID
)
SELECT
    QC_Check_ID,
    Production_Order_ID,
    Production_Record_ID,
    Check_DateTime,
    Check_Stage,
    Parameter,
    Unit,
    Target_Value,
    Lower_Spec_Limit,
    Upper_Spec_Limit,
    Measured_Value,
    Sample_Size,
    Defects_Found,
    Result,
    Disposition,
    Inspector_Employee_ID
FROM (
    SELECT
        QC_Check_ID,
        Production_Order_ID,
        Production_Record_ID,
        TRY_CAST(Check_DateTime AS DATETIME2(0)) AS Check_DateTime,
        Check_Stage,
        Parameter,
        Unit,
        Target_Value,
        Lower_Spec_Limit,
        Upper_Spec_Limit,
        Measured_Value,
        Sample_Size,
        Defects_Found,
        Result,
        Disposition,
        Inspector_Employee_ID
    FROM bronze.Production_Quality_Checks
) AS src;

PRINT'DONE...';
PRINT '..............................................';


PRINT'Cleaning and Inserting bronze.Production_Records into Silver.Production_Records';
TRUNCATE TABLE silver.Production_Records;
INSERT INTO silver.Production_Records (
    Production_Record_ID,
    Production_Order_ID,
    Production_Line_ID,
    Production_Date,
    Shift,
    Shift_Supervisor_Employee_ID,
    Planned_Qty_Cases,
    Actual_Qty_Cases,
    Good_Qty_Cases,
    Rejected_Qty_Cases,
    Run_Time_Minutes,
    Downtime_Minutes,
    Downtime_Reason,
    Maintenance_ID,
    Record_Status
)
SELECT
    Production_Record_ID,
    Production_Order_ID,
    Production_Line_ID,
    Production_Date,
    Shift,
    Shift_Supervisor_Employee_ID,
    Planned_Qty_Cases,
    Actual_Qty_Cases,
    Good_Qty_Cases,
    Rejected_Qty_Cases,
    Run_Time_Minutes,
    Downtime_Minutes,
    Downtime_Reason,
    Maintenance_ID,
    Record_Status
FROM (
    SELECT
        Production_Record_ID,
        Production_Order_ID,
        Production_Line_ID,
        Production_Date,
        Shift,
        Shift_Supervisor_Employee_ID,
        Planned_Qty_Cases,
        Actual_Qty_Cases,
        Good_Qty_Cases,
        Rejected_Qty_Cases,
        Run_Time_Minutes,
        Downtime_Minutes,
        CASE
            WHEN Downtime_Reason IS NULL
              OR UPPER(LTRIM(RTRIM(Downtime_Reason))) IN ('', 'NULL', 'NAN', 'NONE')
                THEN 'No Downtime'
            ELSE LTRIM(RTRIM(Downtime_Reason))
        END AS Downtime_Reason,
        Maintenance_ID,
        Record_Status
    FROM bronze.Production_Records
) AS src;

PRINT'DONE...';
PRINT '..............................................';


PRINT'Cleaning and Inserting bronze.Products into Silver.Products';
TRUNCATE TABLE silver.Products;
INSERT INTO silver.Products (
    Product_ID,
    Product_Name,
    Brand_ID,
    Product_Category,
    Sub_Category,
    Flavor,
    Package_Type,
    Net_Content,
    Content_UoM,
    Units_per_Case,
    Case_Gross_Weight_kg,
    Shelf_Life_Days,
    Production_Line_Type,
    Sourcing_Type,
    Standard_Cost_USD_per_Unit,
    List_Price_USD_per_Unit,
    Launch_Date,
    Product_Status,
    Standard_Cost_USD_per_Case,
    List_Price_USD_per_Case,
    Gross_Margin_Pct,
    Shelf_Life_Category
)
SELECT
    Product_ID,
    Product_Name,
    Brand_ID,
    Product_Category,
    Sub_Category,
    Flavor,
    Package_Type,
    Net_Content,
    Content_UoM,
    Units_per_Case,
    Case_Gross_Weight_kg,
    Shelf_Life_Days,
    Production_Line_Type,
    Sourcing_Type,
    Standard_Cost_USD_per_Unit,
    List_Price_USD_per_Unit,
    Launch_Date,
    Product_Status,
    Standard_Cost_USD_per_Case,
    List_Price_USD_per_Case,
    Gross_Margin_Pct,
    Shelf_Life_Category
FROM (
    SELECT
        Product_ID,
        Product_Name,
        Brand_ID,
        Product_Category,
        Sub_Category,
        Flavor,
        Package_Type,
        Net_Content,
        Content_UoM,
        Units_per_Case,
        Case_Gross_Weight_kg,
        Shelf_Life_Days,
        Production_Line_Type,
        Sourcing_Type,
        Standard_Cost_USD_per_Unit,
        List_Price_USD_per_Unit,
        Launch_Date,
        Product_Status,
        Standard_Cost_USD_per_Unit * Units_per_Case AS Standard_Cost_USD_per_Case,
        List_Price_USD_per_Unit * Units_per_Case AS List_Price_USD_per_Case,
        (List_Price_USD_per_Unit - Standard_Cost_USD_per_Unit) * 100.0
            / NULLIF(List_Price_USD_per_Unit, 0) AS Gross_Margin_Pct,
        CASE
            WHEN TRY_CAST(Shelf_Life_Days AS INT) BETWEEN 90 AND 120
                THEN 'Short Shelf Life'
            WHEN TRY_CAST(Shelf_Life_Days AS INT) BETWEEN 150 AND 270
                THEN 'Medium Shelf Life'
            WHEN TRY_CAST(Shelf_Life_Days AS INT) BETWEEN 365 AND 540
                THEN 'Long Shelf Life'
            ELSE 'Other / Out of Range'
        END AS Shelf_Life_Category
    FROM bronze.Products
) AS src;

PRINT'DONE...';
PRINT '..............................................';


PRINT'Cleaning and Inserting bronze.Purchase_Orders into Silver.Purchase_Orders';
TRUNCATE TABLE silver.Purchase_Orders;
INSERT INTO silver.Purchase_Orders (
    Purchase_Order_ID,
    Supplier_ID,
    Factory_ID,
    Ship_To_Warehouse_ID,
    Buyer_Employee_ID,
    Order_Date,
    Expected_Delivery_Date,
    Incoterm,
    Payment_Terms,
    Currency,
    FX_Rate_per_USD,
    Number_of_Lines,
    PO_Amount,
    PO_Amount_USD,
    PO_Status
)
SELECT
    Purchase_Order_ID,
    Supplier_ID,
    Factory_ID,
    Ship_To_Warehouse_ID,
    Buyer_Employee_ID,
    Order_Date,
    Expected_Delivery_Date,
    Incoterm,
    Payment_Terms,
    Currency,
    FX_Rate_per_USD,
    Number_of_Lines,
    PO_Amount,
    PO_Amount_USD,
    PO_Status
FROM (
    SELECT
        Purchase_Order_ID,
        Supplier_ID,
        Factory_ID,
        Ship_To_Warehouse_ID,
        Buyer_Employee_ID,
        Order_Date,
        Expected_Delivery_Date,
        Incoterm,
        Payment_Terms,
        Currency,
        FX_Rate_per_USD,
        Number_of_Lines,
        PO_Amount,
        PO_Amount_USD,
        PO_Status
    FROM bronze.Purchase_Orders
) AS src;


PRINT'DONE...';
PRINT '..............................................';


PRINT'Cleaning and Inserting bronze.Purchase_Order_Lines into Silver.Purchase_Order_Lines';
TRUNCATE TABLE silver.Purchase_Order_Lines;
INSERT INTO silver.Purchase_Order_Lines (
    PO_Line_ID,
    Purchase_Order_ID,
    Line_Number,
    Material_ID,
    Ordered_Quantity,
    Unit_of_Measure,
    Unit_Price,
    Currency,
    Line_Amount,
    Line_Amount_USD,
    Received_Quantity,
    Accepted_Quantity,
    Rejected_Quantity,
    Open_Quantity,
    Line_Status,
    Fulfillment_Rate_Pct,
    Acceptance_Rate_Pct,
    Rejection_Rate_Pct
)
SELECT
    PO_Line_ID,
    Purchase_Order_ID,
    Line_Number,
    Material_ID,
    Ordered_Quantity,
    Unit_of_Measure,
    Unit_Price,
    Currency,
    Line_Amount,
    Line_Amount_USD,
    Received_Quantity,
    Accepted_Quantity,
    Rejected_Quantity,
    Open_Quantity,
    Line_Status,
    Fulfillment_Rate_Pct,
    Acceptance_Rate_Pct,
    Rejection_Rate_Pct
FROM (
    SELECT
        PO_Line_ID,
        Purchase_Order_ID,
        Line_Number,
        Material_ID,
        Ordered_Quantity,
        CASE UPPER(Unit_of_Measure)
            WHEN 'EA' THEN 'Each'
            WHEN 'L'  THEN 'Liter'
            WHEN 'M2' THEN 'Square Meter'
            WHEN 'KG' THEN 'Kilogram'
            ELSE Unit_of_Measure
        END AS Unit_of_Measure,
        Unit_Price,
        Currency,
        Line_Amount,
        Line_Amount_USD,
        Received_Quantity,
        Accepted_Quantity,
        Rejected_Quantity,
        Open_Quantity,
        Line_Status,
        CAST(
            100.0 * Received_Quantity /
            NULLIF(Ordered_Quantity, 0)
            AS DECIMAL(10, 2)
        ) AS Fulfillment_Rate_Pct,
        CAST(
            100.0 * Accepted_Quantity /
            NULLIF(Received_Quantity, 0)
            AS DECIMAL(10, 2)
        ) AS Acceptance_Rate_Pct,
        CAST(
            100.0 * Rejected_Quantity /
            NULLIF(Received_Quantity, 0)
            AS DECIMAL(10, 2)
        ) AS Rejection_Rate_Pct
    FROM bronze.Purchase_Order_Lines
) AS src;

PRINT'DONE...';
PRINT '..............................................';




PRINT'Cleaning and Inserting bronze.Regions into Silver.Regions';
TRUNCATE TABLE silver.Regions;
INSERT INTO silver.Regions (
    Region_ID,
    Country_ID,
    Region_Name,
    Region_Type,
    Region_Code,
    Sales_Zone,
    Has_PepsiCo_Factory,
    Has_Distribution_Center,
    Distribution_Priority,
    Region_Status
)
SELECT
    Region_ID,
    Country_ID,
    Region_Name,
    Region_Type,
    Region_Code,
    Sales_Zone,
    Has_PepsiCo_Factory,
    Has_Distribution_Center,
    Distribution_Priority,
    Region_Status
FROM (
    SELECT
        Region_ID,
        Country_ID,
        Region_Name,
        Region_Type,
        Region_Code,
        Sales_Zone,
        Has_PepsiCo_Factory,
        Has_Distribution_Center,
        Distribution_Priority,
        Region_Status
    FROM bronze.Regions
) AS src;

PRINT'DONE...';
PRINT '..............................................';



PRINT'Cleaning and Inserting bronze.Sales_Orders into Silver.Sales_Orders';
TRUNCATE TABLE silver.Sales_Orders;
INSERT INTO silver.Sales_Orders (
    Sales_Order_ID,
    Customer_ID,
    Order_Date,
    Requested_Delivery_Date,
    Fulfillment_Warehouse_ID,
    Fulfillment_Method,
    Sales_Channel,
    Order_Source,
    Currency,
    FX_Rate_per_USD,
    Number_of_Lines,
    Gross_Amount,
    Discount_Amount,
    Net_Amount,
    Net_Amount_USD,
    Order_Status
)
SELECT
    Sales_Order_ID,
    Customer_ID,
    Order_Date,
    Requested_Delivery_Date,
    Fulfillment_Warehouse_ID,
    Fulfillment_Method,
    Sales_Channel,
    Order_Source,
    Currency,
    FX_Rate_per_USD,
    Number_of_Lines,
    Gross_Amount,
    Discount_Amount,
    Net_Amount,
    Net_Amount_USD,
    Order_Status
FROM (
    SELECT
        Sales_Order_ID,
        Customer_ID,
        Order_Date,
        Requested_Delivery_Date,
        Fulfillment_Warehouse_ID,
        Fulfillment_Method,
        Sales_Channel,
        Order_Source,
        Currency,
        FX_Rate_per_USD,
        Number_of_Lines,
        Gross_Amount,
        Discount_Amount,
        Net_Amount,
        Net_Amount_USD,
        Order_Status
    FROM bronze.Sales_Orders
) AS src;

PRINT'DONE...';
PRINT '..............................................';

PRINT'Cleaning and Inserting bronze.Sales_Order_Lines into Silver.Sales_Order_Lines';
TRUNCATE TABLE silver.Sales_Order_Lines;
INSERT INTO silver.Sales_Order_Lines (
    Sales_Order_Line_ID,
    Sales_Order_ID,
    Line_Number,
    Product_ID,
    Ordered_Qty_Cases,
    Unit_Price_per_Case,
    Gross_Amount,
    Discount_Pct,
    Discount_Amount,
    Net_Amount,
    Net_Amount_USD,
    Promotion_Type,
    Delivered_Qty_Cases,
    Line_Status,
    Undelivered_Qty_Cases,
    Fulfillment_Rate_Pct
)
SELECT
    Sales_Order_Line_ID,
    Sales_Order_ID,
    Line_Number,
    Product_ID,
    Ordered_Qty_Cases,
    Unit_Price_per_Case,
    Gross_Amount,
    Discount_Pct,
    Discount_Amount,
    Net_Amount,
    Net_Amount_USD,
    Promotion_Type,
    Delivered_Qty_Cases,
    Line_Status,
    Undelivered_Qty_Cases,
    Fulfillment_Rate_Pct
FROM (
    SELECT
        Sales_Order_Line_ID,
        Sales_Order_ID,
        Line_Number,
        Product_ID,
        Ordered_Qty_Cases,
        Unit_Price_per_Case,
        Gross_Amount,
        Discount_Pct,
        Discount_Amount,
        Net_Amount,
        Net_Amount_USD,
        Promotion_Type,
        Delivered_Qty_Cases,
        Line_Status,
        CASE
            WHEN Line_Status = 'Cancelled' THEN NULL
            ELSE Ordered_Qty_Cases - Delivered_Qty_Cases
        END AS Undelivered_Qty_Cases,
        CASE
            WHEN Line_Status = 'Cancelled' THEN NULL
            ELSE CAST(
                100.0 * Delivered_Qty_Cases /
                NULLIF(Ordered_Qty_Cases, 0)
                AS DECIMAL(10, 2)
            )
        END AS Fulfillment_Rate_Pct
    FROM bronze.Sales_Order_Lines
) AS src;


PRINT'DONE...';
PRINT '..............................................';



PRINT'Cleaning and Inserting bronze.Suppliers into Silver.Suppliers';
TRUNCATE TABLE silver.Suppliers;
INSERT INTO silver.Suppliers (
    Supplier_ID,
    Supplier_Name,
    Supplier_Category,
    Supplier_Type,
    Country_ID,
    City_ID,
    Currency,
    Payment_Terms,
    Lead_Time_Days,
    Supplier_Tier,
    Certification,
    Contract_Start_Date,
    Contract_End_Date,
    Contract_Status
)
SELECT
    Supplier_ID,
    Supplier_Name,
    Supplier_Category,
    Supplier_Type,
    Country_ID,
    City_ID,
    Currency,
    Payment_Terms,
    Lead_Time_Days,
    Supplier_Tier,
    Certification,
    Contract_Start_Date,
    Contract_End_Date,
    Contract_Status
FROM (
    SELECT
        Supplier_ID,
        Supplier_Name,
        Supplier_Category,
        Supplier_Type,
        Country_ID,
        City_ID,
        Currency,
        Payment_Terms,
        Lead_Time_Days,
        Supplier_Tier,
        Certification,
        Contract_Start_Date,
        Contract_End_Date,
        Contract_Status
    FROM bronze.Suppliers
) AS src;

PRINT'DONE...';
PRINT '..............................................';

PRINT'Cleaning and Inserting bronze.Warehouses into Silver.Warehouses';
TRUNCATE TABLE silver.Warehouses;
INSERT INTO silver.Warehouses (
    Warehouse_ID,
    Warehouse_Name,
    Warehouse_Type,
    Factory_ID,
    City_ID,
    Country_ID,
    Storage_Class,
    Capacity_Pallets,
    Area_sqm,
    Dock_Doors,
    Racking_Type,
    Operating_Model,
    Warehouse_Manager_Employee_ID,
    Opened_Year,
    Warehouse_Status
)
SELECT
    Warehouse_ID,
    Warehouse_Name,
    Warehouse_Type,
    Factory_ID,
    City_ID,
    Country_ID,
    Storage_Class,
    Capacity_Pallets,
    Area_sqm,
    Dock_Doors,
    Racking_Type,
    Operating_Model,
    Warehouse_Manager_Employee_ID,
    Opened_Year,
    Warehouse_Status
FROM (
    SELECT
        Warehouse_ID,
        Warehouse_Name,
        Warehouse_Type,
        Factory_ID,
        City_ID,
        Country_ID,
        Storage_Class,
        Capacity_Pallets,
        Area_sqm,
        Dock_Doors,
        Racking_Type,
        Operating_Model,
        Warehouse_Manager_Employee_ID,
        Opened_Year,
        Warehouse_Status
    FROM bronze.Warehouses
) AS src;

PRINT'DONE...';
PRINT '..............................................';

END ;

