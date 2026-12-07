# Supply Chain Analytics: Inventory Optimization & Demand Analysis

DEPI project, Professional Data Analysis Track.

An analytics project on a simulated PepsiCo operational dataset (30 tables covering procurement, production, warehousing, sales and delivery). The data is cleaned with Python, loaded into SQL Server using a bronze / silver / gold (medallion) design, and presented in a 7-page Power BI report.

## Team

| Member | Responsibilities |
| --- | --- |
| Mohamed Alaa Eldin Mohamed Abdel Ghany | Data cleaning and preparation, documentation, presentation |
| Abdelrahman Sayed Abdelnaby | SQL database (bronze, silver, gold), data model, DAX measures, Power BI dashboard |

## Business questions

- What is the current stock health?
- Where is excess capital tied up (overstock)?
- What drives demand by product, channel and customer?
- How well is demand fulfilled?

## Project flow

Excel workbook (30 sheets) → Python and pandas (cleaning, CSV export with `;` separator) → SQL Server database `Supply_Chain`:
**bronze** (raw load) → **silver** (cleaned and enriched tables) → **gold** (fact and dimension views) → Power BI data model and DAX measures → 7-page report

## Database layers (SQL Server)

| Layer | What it holds | How it is built |
| --- | --- | --- |
| bronze | 30 tables, a copy of the CSV files (mostly text columns) | `BULK INSERT` inside `bronze.load_bronze` (truncate and reload) |
| silver | 30 typed tables with cleaning and derived columns | `silver.load_silver` |
| gold | 6 fact views and 15 dimension views for reporting | `CREATE VIEW` in `gold_Layer.sql` |

Main silver transformations:
- Unit of measure standardized (`EA` → Each, `L` → Liter, `M2` → Square Meter, `KG` → Kilogram).
- Empty reasons labeled by meaning: `No Delay`, `No Rejection`, `No Downtime`.
- Inventory snapshots: `Calculated_Inventory_Value_USD` and `Stock_Reconciliation_Diff` (opening + received − issued + adjustments − closing).
- Inventory transactions: quantity signed by direction (IN positive, OUT negative) and a `Transaction_Category` (Procurement, Customer Demand, Production Consumption, Production Output, Internal Transfer, Inventory Adjustment).
- Sales lines: `Undelivered_Qty_Cases` and `Fulfillment_Rate_Pct`.
- Products: cost and price per case, `Gross_Margin_Pct`, `Shelf_Life_Category`.
- Purchase lines: fulfillment, acceptance and rejection rates.
- Material consumption: variance %, performance status, over-consumption flag.
- Bill of materials: required quantity including scrap.

Gold highlights: `dim_date` (2025-01-01 to 2026-12-31), `dim_geography` (city + region + country), `dim_products` (with brand name), and facts `fact_sales`, `fact_purchase_orders`, `fact_production`, `fact_inventory_snapshots`, `fact_inventory_transactions`, `fact_deliveries`.

## Repository contents

| File | Description |
| --- | --- |
| `Project_Supply_chain.zip` | Project files: [list the notebook, SQL scripts and .pbix inside] |
| `Supply_chain presentaion.pdf` | Final presentation |
| `InfoGraph.png` | Project infographic |
| [documentation file] | Project documentation |

SQL scripts:

| Script | Purpose |
| --- | --- |
| `Creating_the_DB.sql` | Drops and creates the `Supply_Chain` database and the `bronze`, `silver`, `gold` schemas |
| `Bronze_DDL.sql` | Creates the bronze tables |
| `Silver_DDL.sql` | Creates the silver tables |
| `Insert_bronze.sql` | Creates `bronze.load_bronze` (BULK INSERT from CSV) |
| `load_silver.sql` | Creates `silver.load_silver` (cleaning and derived columns) |
| `gold_Layer.sql` | Creates the gold views |

## Tech stack

Python, pandas, Jupyter, Excel, CSV, SQL Server (T-SQL), Power BI, DAX

## System requirements

- Python 3.x with `pandas`, `openpyxl` and `jupyter`
- Microsoft SQL Server (T-SQL; uses `BULK INSERT`, `TRY_CAST`, `FORMAT`) and SSMS or Azure Data Studio. [add version]
- Power BI Desktop (Windows)

## How to run

1. Clone the repository and unzip `Project_Supply_chain.zip`.
2. Install the libraries: `pip install pandas openpyxl jupyter`
3. Open `Data.ipynb` and update the dataset path and output folder path at the top. Create the output folder first.
4. Run all notebook cells in order. This exports each sheet to a CSV file and cleans it.
5. In SQL Server, run in this order:
   1. `Creating_the_DB.sql`
   2. `Bronze_DDL.sql`
   3. `Silver_DDL.sql`
   4. `Insert_bronze.sql`, then edit the CSV folder path inside it (it points to one computer), then `EXEC bronze.load_bronze;`
   5. `load_silver.sql`, then `EXEC silver.load_silver;`
   6. `gold_Layer.sql`
6. Open `dashboard.pbix`, point the data source to your `Supply_Chain` database (gold views), and select Refresh.

## Data cleaning summary

Python:
- Each of the 30 sheets is saved as a CSV file with a `;` separator.
- The first column (ID) of every table is checked for duplicates. None were found.
- Spaces are trimmed from headers and values.
- Missing values are labeled by meaning, for example `No Delay`, `Not Rejected`, `No Promotion`.
- Inventory transactions get a `Ref_Doc_Status` column: `Linked`, `No Source Document` or `Missing Link`.

SQL (silver): see the list under Database layers.

## Data model

6 fact views and 15 dimension views in the `gold` schema. The main facts are sales, inventory snapshots and inventory transactions, linked to date, product, customer and warehouse dimensions.

## Dashboard pages

1. Inventory Health and Executive Overview
2. Inventory Flow and Movement
3. Stockout Risk, Excess Capital and Demand Alignment
4. Demand Overview, Seasonality and Order Momentum
5. Demand Overview
6. Product Demand Analysis
7. Customer and Market Demand Analysis

## Known limitations

- Quantities may use different units of measure, so totals are indicative.
- Gross sales and discount values mix currencies; net sales are reported in USD.
- File paths in the notebook and in `Insert_bronze.sql` are specific to one computer and must be updated.
- Forecasting, safety stock and reorder points are future work.
