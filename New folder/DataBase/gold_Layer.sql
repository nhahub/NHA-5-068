IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'gold')
    EXEC('CREATE SCHEMA gold;');
GO

-- ============================================================================
-- DIMENSIONS (9)
-- ============================================================================

PRINT '>> Creating gold.dim_products...';
GO
DROP VIEW IF EXISTS gold.dim_products;
GO
CREATE VIEW gold.dim_products AS
SELECT
    p.*,
    b.Brand_Name
FROM silver.Products AS p
LEFT JOIN silver.Brands AS b
    ON p.Brand_ID = b.Brand_ID;
GO
PRINT '>> Done: gold.dim_products';
GO  

PRINT '>> Creating gold.dim_date...';
GO

CREATE OR ALTER VIEW gold.dim_date AS
WITH Tally AS (
    SELECT TOP (DATEDIFF(DAY, '2025-01-01', '2026-12-31') + 1)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) - 1 AS DayOffset
    FROM sys.all_objects AS a
    CROSS JOIN sys.all_objects AS b
),
Dates AS (
    SELECT
        DATEADD(DAY, DayOffset, CAST('2025-01-01' AS DATE)) AS Full_Date
    FROM Tally
)
SELECT
    Full_Date,
    YEAR(Full_Date)                                                AS Calendar_Year,
    DATEPART(QUARTER, Full_Date)                                   AS Calendar_Quarter,
    CONCAT('Q', DATEPART(QUARTER, Full_Date))                      AS Quarter_Name,
    CONCAT('Q', DATEPART(QUARTER, Full_Date), '-', YEAR(Full_Date)) AS Year_Quarter,
    MONTH(Full_Date)                                               AS Calendar_Month,
    FORMAT(Full_Date, 'yyyy-MM')                                   AS Month_Year,
    DATENAME(MONTH, Full_Date)                                     AS Month_Name,
    LEFT(DATENAME(MONTH, Full_Date), 3)                            AS Month_Short,
    DAY(Full_Date)                                                 AS Day_of_Month,
    ((DATEPART(WEEKDAY, Full_Date) + @@DATEFIRST - 2) % 7) + 1     AS Day_of_Week,
    DATENAME(WEEKDAY, Full_Date)                                   AS Day_Name,
    LEFT(DATENAME(WEEKDAY, Full_Date), 3)                          AS Day_Short,
    DATEPART(ISO_WEEK, Full_Date)                                  AS ISO_Week_of_Year,
    CASE
        WHEN ((DATEPART(WEEKDAY, Full_Date) + @@DATEFIRST - 2) % 7) + 1 IN (6, 7) THEN 1
        ELSE 0
    END                                                            AS Is_Weekend,
    CASE
        WHEN EOMONTH(Full_Date) = Full_Date THEN 1
        ELSE 0
    END                                                            AS Is_Month_End
FROM Dates;
GO

PRINT '>> Done: gold.dim_date';
GO

PRINT '>> Creating gold.dim_geography...';
GO
DROP VIEW IF EXISTS gold.dim_geography;
GO
CREATE VIEW gold.dim_geography AS
SELECT
    -- Grain & Keys
    ci.City_ID,
    ci.Region_ID,
    COALESCE(ci.Country_ID, r.Country_ID) AS Country_ID,

    -- City Attributes (from silver.Cities)
    ci.City_Name,
    ci.City_Tier,
    ci.Urban_Classification,
    ci.Is_Port_City,
    ci.Is_National_Capital,
    ci.Logistics_Zone,
    ci.City_Status,

    -- Region Attributes (from silver.Regions)
    r.Region_Name,
    r.Region_Type,
    r.Region_Code,
    r.Sales_Zone,
    r.Has_PepsiCo_Factory,
    r.Has_Distribution_Center,
    r.Distribution_Priority,
    r.Region_Status,

    -- Country Attributes (from silver.Countries)
    co.Country_Name,
    co.ISO_Code,
    co.Continent,
    co.PepsiCo_Reporting_Division,
    co.Market_Type,
    co.Hemisphere,
    co.Currency_Code,
    co.Currency_Name,
    co.Avg_FX_Rate_per_USD_2025,
    co.Price_Index_vs_US,
    co.Time_Zone,
    co.Country_Status
FROM silver.Cities AS ci
LEFT JOIN silver.Regions AS r
    ON ci.Region_ID = r.Region_ID
LEFT JOIN silver.Countries AS co
    ON COALESCE(ci.Country_ID, r.Country_ID) = co.Country_ID;
GO
PRINT '>> Done: gold.dim_geography';
GO


PRINT '>> Creating gold.dim_customers...';
GO
DROP VIEW IF EXISTS gold.dim_customers;
GO
CREATE VIEW gold.dim_customers AS
SELECT *
FROM silver.Customers;
GO
PRINT '>> Done: gold.dim_customers';
GO

PRINT '>> Creating gold.dim_warehouses...';
GO
DROP VIEW IF EXISTS gold.dim_warehouses;
GO
CREATE VIEW gold.dim_warehouses AS
SELECT *
FROM silver.Warehouses;
GO
PRINT '>> Done: gold.dim_warehouses';
GO

PRINT '>> Creating gold.dim_factories...';
GO
DROP VIEW IF EXISTS gold.dim_factories;
GO
CREATE VIEW gold.dim_factories AS
SELECT *
FROM silver.Factories;
GO
PRINT '>> Done: gold.dim_factories';
GO

PRINT '>> Creating gold.dim_suppliers...';
GO
DROP VIEW IF EXISTS gold.dim_suppliers;
GO
CREATE VIEW gold.dim_suppliers AS
SELECT *
FROM silver.Suppliers;
GO
PRINT '>> Done: gold.dim_suppliers';
GO

PRINT '>> Creating gold.dim_employees...';
GO
DROP VIEW IF EXISTS gold.dim_employees;
GO
CREATE VIEW gold.dim_employees AS
SELECT *
FROM silver.Employees;
GO
PRINT '>> Done: gold.dim_employees';
GO

PRINT '>> Creating gold.dim_materials...';
GO
DROP VIEW IF EXISTS gold.dim_materials;
GO
CREATE VIEW gold.dim_materials AS
SELECT *
FROM silver.Materials;
GO
PRINT '>> Done: gold.dim_materials';
GO

PRINT '>> Creating gold.dim_machines...';
GO
DROP VIEW IF EXISTS gold.dim_machines;
GO
CREATE VIEW gold.dim_machines AS
SELECT *
FROM silver.Machines;
GO
PRINT '>> Done: gold.dim_machines';
GO

PRINT '>> Creating gold.dim_bill_of_materials...';
GO
DROP VIEW IF EXISTS gold.dim_bill_of_materials;
GO
CREATE VIEW gold.dim_bill_of_materials AS
SELECT *
FROM silver.Bill_of_Materials;
GO
PRINT '>> Done: gold.dim_bill_of_materials';
GO

PRINT '>> Creating gold.dim_goods_receipts...';
GO
DROP VIEW IF EXISTS gold.dim_goods_receipts;
GO
CREATE VIEW gold.dim_goods_receipts AS
SELECT *
FROM silver.Goods_Receipts;
GO
PRINT '>> Done: gold.dim_goods_receipts';
GO

PRINT '>> Creating gold.dim_maintenance_records...';
GO
DROP VIEW IF EXISTS gold.dim_maintenance_records;
GO
CREATE VIEW gold.dim_maintenance_records AS
SELECT *
FROM silver.Maintenance_Records;
GO
PRINT '>> Done: gold.dim_maintenance_records';
GO

PRINT '>> Creating gold.dim_material_consumption...';
GO
DROP VIEW IF EXISTS gold.dim_material_consumption;
GO
CREATE VIEW gold.dim_material_consumption AS
SELECT *
FROM silver.Material_Consumption;
GO
PRINT '>> Done: gold.dim_material_consumption';
GO

PRINT '>> Creating gold.dim_deliveries...';
GO
DROP VIEW IF EXISTS gold.dim_deliveries;
GO
CREATE VIEW gold.dim_deliveries AS
SELECT
    -- Dimension Key & Foreign Keys
    Delivery_ID,
    Sales_Order_ID,
    Customer_ID,
    Warehouse_ID,

    -- Shipment & Routing Attributes
    Delivery_Sequence,
    TRY_CAST(Shipment_Date AS DATE)          AS Shipment_Date,
    TRY_CAST(Expected_Delivery_Date AS DATE) AS Expected_Delivery_Date,
    TRY_CAST(Actual_Delivery_Date AS DATE)   AS Actual_Delivery_Date,
    Transport_Mode,
    Carrier,
    Vehicle_Type,
    POD_Capture_Method,
    Delivery_Status,
    Delay_Reason
FROM silver.Deliveries;
GO
PRINT '>> Done: gold.dim_deliveries';
GO

-- ============================================================================
-- FACTS (5)
-- ============================================================================

PRINT '>> Creating gold.fact_sales...';
GO
DROP VIEW IF EXISTS gold.fact_sales;

GO
DROP VIEW IF EXISTS gold.fact_sales;
GO
CREATE VIEW gold.fact_sales AS
SELECT
    -- Grain & Keys
    sol.Sales_Order_Line_ID,
    so.Sales_Order_ID,
    sol.Line_Number,
    so.Customer_ID,
    sol.Product_ID,
    so.Fulfillment_Warehouse_ID,

    -- Dates & Order Attributes (from silver.Sales_Orders)
    CAST(so.Order_Date AS DATE)                                     AS Order_Date,
    CAST(so.Requested_Delivery_Date AS DATE)                        AS Requested_Delivery_Date,
    so.Fulfillment_Method,
    so.Sales_Channel,
    so.Order_Source,
    so.Currency,
    so.FX_Rate_per_USD,
    so.Number_of_Lines,
    so.Order_Status,

    -- Line Attributes (from silver.Sales_Order_Lines)
    sol.Promotion_Type,
    sol.Line_Status,

    -- Line-Level Quantities, Fulfillment, Pricing & Amounts
    sol.Ordered_Qty_Cases,
    sol.Delivered_Qty_Cases,
    sol.Undelivered_Qty_Cases,
    sol.Fulfillment_Rate_Pct,
    sol.Unit_Price_per_Case,
    sol.Gross_Amount                                                AS Line_Gross_Amount,
    sol.Discount_Pct,
    sol.Discount_Amount                                             AS Line_Discount_Amount,
    sol.Net_Amount                                                  AS Line_Net_Amount,
    sol.Net_Amount_USD                                              AS Line_Net_Amount_USD,

    -- Order Header-Level Amounts (repeated per line; deduplicate by Sales_Order_ID before summing)
    so.Gross_Amount                                                 AS Order_Gross_Amount,
    so.Discount_Amount                                              AS Order_Discount_Amount,
    so.Net_Amount                                                   AS Order_Net_Amount,
    so.Net_Amount_USD                                               AS Order_Net_Amount_USD
FROM silver.Sales_Orders AS so
INNER JOIN silver.Sales_Order_Lines AS sol
    ON so.Sales_Order_ID = sol.Sales_Order_ID;
GO
PRINT '>> Done: gold.fact_sales';
GO

PRINT '>> Creating gold.fact_purchase_orders...';
GO
DROP VIEW IF EXISTS gold.fact_purchase_orders;
GO
CREATE VIEW gold.fact_purchase_orders AS
SELECT
    -- Grain & Keys
    pol.PO_Line_ID,
    po.Purchase_Order_ID,
    pol.Line_Number,
    po.Supplier_ID,
    po.Factory_ID,
    po.Ship_To_Warehouse_ID,
    po.Buyer_Employee_ID,
    pol.Material_ID,

    -- Dates & PO Header Attributes (from silver.Purchase_Orders)
    CAST(po.Order_Date AS DATE)                                     AS Order_Date,
    CAST(po.Expected_Delivery_Date AS DATE)                        AS Expected_Delivery_Date,
    po.Incoterm,
    po.Payment_Terms,
    po.Currency                                                     AS PO_Currency,
    po.FX_Rate_per_USD,
    po.Number_of_Lines,
    po.PO_Status,

    -- PO Line Attributes & UoM (from silver.Purchase_Order_Lines)
    pol.Unit_of_Measure,
    pol.Currency                                                     AS Line_Currency,
    pol.Line_Status,

    -- Line-Level Quantities, Rates, Pricing & Amounts
    pol.Ordered_Quantity,
    pol.Received_Quantity,
    pol.Accepted_Quantity,
    pol.Rejected_Quantity,
    pol.Open_Quantity,
    pol.Fulfillment_Rate_Pct,
    pol.Acceptance_Rate_Pct,
    pol.Rejection_Rate_Pct,
    pol.Unit_Price,
    pol.Line_Amount,
    pol.Line_Amount_USD,

    -- PO Header-Level Amounts (repeated per line; deduplicate by Purchase_Order_ID before summing)
    po.PO_Amount,
    po.PO_Amount_USD
FROM silver.Purchase_Orders AS po
INNER JOIN silver.Purchase_Order_Lines AS pol
    ON po.Purchase_Order_ID = pol.Purchase_Order_ID;
GO
PRINT '>> Done: gold.fact_purchase_orders';
GO

PRINT '>> Creating gold.fact_production...';
GO
DROP VIEW IF EXISTS gold.fact_production;
GO
CREATE VIEW gold.fact_production AS
WITH Record_QC AS (
    SELECT
        pr.Production_Record_ID,
        pr.Production_Order_ID,
        pr.Production_Line_ID,
        CAST(pr.Production_Date AS DATE)                            AS Production_Date,
        pr.Shift,
        pr.Shift_Supervisor_Employee_ID,
        pr.Maintenance_ID,
        pr.Record_Status,
        pr.Downtime_Reason,
        pr.Planned_Qty_Cases                                        AS Shift_Planned_Qty_Cases,
        pr.Actual_Qty_Cases                                         AS Shift_Actual_Qty_Cases,
        pr.Good_Qty_Cases                                           AS Shift_Good_Qty_Cases,
        pr.Rejected_Qty_Cases                                       AS Shift_Rejected_Qty_Cases,
        pr.Run_Time_Minutes,
        pr.Downtime_Minutes,
        qc.QC_Check_ID,
        qc.Check_DateTime,
        qc.Check_Stage,
        qc.Parameter                                                AS QC_Parameter,
        qc.Unit                                                     AS QC_Unit,
        qc.Target_Value                                             AS QC_Target_Value,
        qc.Lower_Spec_Limit                                         AS QC_Lower_Spec_Limit,
        qc.Upper_Spec_Limit                                         AS QC_Upper_Spec_Limit,
        qc.Measured_Value                                           AS QC_Measured_Value,
        qc.Sample_Size                                              AS QC_Sample_Size,
        qc.Defects_Found                                            AS QC_Defects_Found,
        qc.Result                                                   AS QC_Result,
        qc.Disposition                                              AS QC_Disposition,
        qc.Inspector_Employee_ID
    FROM silver.Production_Records AS pr
    LEFT JOIN silver.Production_Quality_Checks AS qc
        ON pr.Production_Record_ID = qc.Production_Record_ID
),
Plan_Orders AS (
    SELECT
        po.Production_Order_ID,
        po.Plan_ID,
        po.Factory_ID,
        po.Production_Line_ID                                       AS Order_Production_Line_ID,
        po.Product_ID,
        po.Batch_Number,
        po.Order_Release_Date,
        po.Scheduled_Start_Date,
        po.Scheduled_End_Date,
        po.Actual_Start_Date,
        po.Actual_End_Date,
        po.Start_Delay_Days,
        po.Delay_Reason                                             AS Order_Delay_Reason,
        po.Order_Status,
        po.Planned_Quantity_Cases                                   AS Order_Planned_Quantity_Cases,
        po.Actual_Quantity_Cases                                    AS Order_Actual_Quantity_Cases,
        po.Good_Quantity_Cases                                      AS Order_Good_Quantity_Cases,
        po.Rejected_Quantity_Cases                                  AS Order_Rejected_Quantity_Cases,
        pp.Plan_Month,
        pp.Planned_Start_Date,
        pp.Planned_End_Date,
        pp.Demand_Forecast_Cases,
        pp.Planned_Quantity_Cases                                   AS Plan_Planned_Quantity_Cases,
        pp.Number_of_Orders                                         AS Plan_Number_of_Orders,
        pp.Planner_Employee_ID,
        pp.Plan_Version,
        pp.Priority                                                 AS Plan_Priority,
        pp.Plan_Created_Date,
        pp.Plan_Status
    FROM silver.Production_Orders AS po
    LEFT JOIN silver.Production_Plans AS pp
        ON po.Plan_ID = pp.Plan_ID
)
SELECT
    -- Grain & Keys
    rq.Production_Record_ID,
    rq.Production_Order_ID,
    po.Plan_ID,
    rq.QC_Check_ID,
    rq.Production_Line_ID,
    po.Factory_ID,
    po.Product_ID,
    rq.Shift_Supervisor_Employee_ID,
    po.Planner_Employee_ID,
    rq.Inspector_Employee_ID,
    rq.Maintenance_ID,

    -- Dates & Attributes
    rq.Production_Date,
    rq.Shift,
    rq.Record_Status,
    rq.Downtime_Reason,
    po.Batch_Number,
    po.Order_Status,
    po.Order_Delay_Reason,
    po.Plan_Month,
    po.Plan_Version,
    po.Plan_Priority,
    po.Plan_Status,
    rq.QC_Result,
    rq.QC_Disposition,
    rq.Check_Stage,

    -- Shift & QC Measures (additive at Production_Record_ID grain)
    rq.Shift_Planned_Qty_Cases,
    rq.Shift_Actual_Qty_Cases,
    rq.Shift_Good_Qty_Cases,
    rq.Shift_Rejected_Qty_Cases,
    rq.Run_Time_Minutes,
    rq.Downtime_Minutes,
    rq.QC_Sample_Size,
    rq.QC_Defects_Found,

    -- Order & Plan Reference Measures (deduplicate by ID before summing)
    po.Order_Planned_Quantity_Cases,
    po.Order_Actual_Quantity_Cases,
    po.Order_Good_Quantity_Cases,
    po.Order_Rejected_Quantity_Cases,
    po.Start_Delay_Days,
    po.Demand_Forecast_Cases,
    po.Plan_Planned_Quantity_Cases
FROM Record_QC AS rq
LEFT JOIN Plan_Orders AS po
    ON rq.Production_Order_ID = po.Production_Order_ID;
GO
PRINT '>> Done: gold.fact_production';
GO

PRINT '>> Creating gold.fact_inventory_snapshots...';
GO
DROP VIEW IF EXISTS gold.fact_inventory_snapshots;
GO
CREATE VIEW gold.fact_inventory_snapshots AS
SELECT
    -- Grain & Keys
    Snapshot_ID,
    Warehouse_ID,
    Item_Type,
    Product_ID,
    Material_ID,

    -- Dates, Period & Attributes
    CAST(Snapshot_Date AS DATE)                                     AS Snapshot_Date,
    Fiscal_Month,
    Unit_of_Measure,
    Stock_Status,
    CASE
        WHEN Closing_Stock > 0 AND Stock_Status = 'Available' THEN 'Available'
        WHEN Closing_Stock > 0                                THEN 'Restricted / Low'
        ELSE 'Unavailable'
    END                                                             AS Availability_Flag,

    -- Period Flow & Stock Balance Measures (remember: closing balances are non-additive across dates)
    Opening_Stock,
    Quantity_Received,
    Quantity_Issued,
    Adjustment_Quantity,
    Closing_Stock,
    Unit_Cost_USD,
    Closing_Stock_Value_USD,
    Calculated_Inventory_Value_USD,
    Stock_Reconciliation_Diff
FROM silver.Inventory_Snapshots;
GO
PRINT '>> Done: gold.fact_inventory_snapshots';
GO

PRINT '>> Creating gold.fact_inventory_transactions...';
GO
DROP VIEW IF EXISTS gold.fact_inventory_transactions;
GO
CREATE VIEW gold.fact_inventory_transactions AS
SELECT
    -- Grain & Keys
    Inventory_Transaction_ID,
    Warehouse_ID,
    Counterparty_Warehouse_ID,
    Item_Type,
    Product_ID,
    Material_ID,
    Posted_By_Employee_ID,

    -- Dates, Transaction Classification & References
    CAST(Transaction_Date AS DATE)                                     AS Transaction_Date,
    Transaction_Type,
    Transaction_Category,
    Direction,
    Unit_of_Measure,
    Reference_Document_Type,
    Reference_Document_ID,
    Reason_Code,

    -- Movement & Valuation Measures
    Quantity,
    Unit_Cost_USD,
    Transaction_Value_USD,
    CASE
        WHEN UPPER(Direction) = 'IN'  THEN  ABS(CAST(Transaction_Value_USD AS FLOAT))
        WHEN UPPER(Direction) = 'OUT' THEN -ABS(CAST(Transaction_Value_USD AS FLOAT))
        ELSE CAST(Transaction_Value_USD AS FLOAT)
    END                                                                AS Signed_Transaction_Value_USD
FROM silver.Inventory_Transactions;
GO
PRINT '>> Done: gold.fact_inventory_transactions';
GO

PRINT '>> Creating gold.fact_deliveries...';
GO
DROP VIEW IF EXISTS gold.fact_deliveries;
GO
CREATE VIEW gold.fact_deliveries AS
SELECT
    -- Grain & Keys
    dl.Delivery_Line_ID,
    d.Delivery_ID,
    dl.Sales_Order_Line_ID,
    d.Sales_Order_ID,
    d.Customer_ID,
    d.Warehouse_ID,
    dl.Product_ID,

    -- Dates & Delivery Header Attributes (from silver.Deliveries)
    TRY_CAST(d.Shipment_Date AS DATE)          AS Shipment_Date,
    TRY_CAST(d.Expected_Delivery_Date AS DATE) AS Expected_Delivery_Date,
    TRY_CAST(d.Actual_Delivery_Date AS DATE)   AS Actual_Delivery_Date,
    d.Delivery_Sequence,
    d.Transport_Mode,
    d.Carrier,
    d.Vehicle_Type,
    d.POD_Capture_Method,
    d.Delivery_Status,
    d.Delay_Reason,

    -- Delivery Line Attributes (from silver.Delivery_Lines)
    dl.Batch_Number,
    TRY_CAST(dl.Best_Before_Date AS DATE)     AS Best_Before_Date,
    dl.Line_Status,

    -- Line-Level Case Quantities & Derived Quality/Loss Metrics
    dl.Shipped_Qty_Cases,
    dl.Delivered_Qty_Cases,
    dl.Damaged_Qty_Cases,
    dl.Returned_Qty_Cases,
    (CAST(dl.Shipped_Qty_Cases AS FLOAT) - CAST(dl.Delivered_Qty_Cases AS FLOAT)) AS Undelivered_Qty_Cases,
    CASE
        WHEN NULLIF(CAST(dl.Shipped_Qty_Cases AS FLOAT), 0) IS NULL THEN NULL
        ELSE (CAST(dl.Delivered_Qty_Cases AS FLOAT) / CAST(dl.Shipped_Qty_Cases AS FLOAT)) * 100.0
    END                                        AS Delivery_Success_Rate_Pct,

    -- Shipment Header Measures (repeated per line; deduplicate by Delivery_ID before summing)
    d.Distance_km,
    TRY_CAST(d.Total_Cases_Shipped AS INT)     AS Total_Cases_Shipped,
    d.Total_Gross_Weight_kg,
    d.Freight_Cost_USD
FROM silver.Delivery_Lines AS dl
INNER JOIN silver.Deliveries AS d
    ON dl.Delivery_ID = d.Delivery_ID;
GO
PRINT '>> Done: gold.fact_deliveries';
GO

