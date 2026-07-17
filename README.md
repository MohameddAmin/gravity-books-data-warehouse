# 📚 Gravity Books – Data Warehouse & BI Project

A complete end-to-end Data Warehouse solution for a fictional online bookstore ("Gravity Books"), covering ETL, dimensional modeling, OLAP cubes, and business intelligence dashboards using the Microsoft BI stack (SSIS, SSAS, SQL Server, Power BI).

---

## 🧱 Architecture Overview

```
Source System  →  STG (Staging)  →  DWH (Star Schema)  →  SSAS (Cube)  →  Power BI
                     │                    │
                  SSIS ETL           SCD Type 2 Dimensions
```

## 🚀 Tech Stack

| Layer | Tool |
|---|---|
| ETL | SQL Server Integration Services (SSIS) |
| Data Warehouse | SQL Server (T-SQL) |
| OLAP / Semantic Layer | SQL Server Analysis Services (SSAS - Multidimensional) |
| Reporting / Dashboards | Power BI |

## 🗂️ Repository Structure

```
├── SQL Queries/            # DDL & transformation scripts
│   ├── STG.sql              # Staging layer tables
│   ├── DWH.sql               # Star schema (dimensions + facts)
│   ├── Date.sql / time.sql   # Date & Time dimension generation
│   ├── create egyptian holidays.sql
│   └── ...
├── gravity_books_SSIS/       # SSIS ETL project (.dtsx packages)
│   └── gravity_books/
│       ├── Main.dtsx                 # Master control flow
│       ├── Book.dtsx, Author.dtsx, Customer.dtsx, Address.dtsx
│       ├── Bridge_Book_Author.dtsx, Bridge_Customer_Address.dtsx
│       ├── shipping_method.dtsx
│       └── Fact_Order.dtsx, Fact_Order_History.dtsx
├── gravity_books_SSAS/       # SSAS OLAP cube project
│   └── gravity_books_ssas/
│       ├── Dim Date.dim, Dim_Order.dim, Customer.dim, Book.dim, ...
│       └── Gravity Books Fact_Orders.cube / Fact_History.cube
├── Dashboards/                # Power BI reports
│   ├── GravityBooksDWH.pbix
│   └── GravityBooksDWH2.pbix
└── Pictures/                  # Dashboard screenshots
```

## ⭐ Data Model (Star Schema)

![DWH Data Model](Pictures/DWH_Modeling.png)

**Dimensions:** `Address`, `Book`, `Author`, `Customer`, `Shipping_Method`, `Dim_Date`, `Dim_Time`
**Bridges (many-to-many):** `Bridge_Book_Author`, `Bridge_Customer_Address`
**Facts:**
- `Fact_Orders` – order-line grain, linked to `Book`, `Customer`, `Address`, `Shipping_Method`, `Dim_Date`, `Dim_Time`
- `Fact_Order_History` – order lifecycle tracking with multiple role-playing date keys (`order_received_date_key`, `pending_delivery_date_key`, `delivery_in_progress_date_key`, `delivered_date_key`, `cancelled_date_key`, `returned_date_key`), all referencing `Dim_Date`

Key design choices:
- **Role-playing dimension**: `Dim_Date` is reused multiple times in `Fact_Order_History` to track each stage of an order's lifecycle (received → pending → in progress → delivered / cancelled / returned).
- **Slowly Changing Dimensions (SCD Type 2)** implemented on all dimension tables (`start_date`, `end_date`) to track historical attribute changes.
- **Surrogate keys** (`*_sk`) used throughout for full independence from source system IDs.
- **Watermark-based incremental loading** (`STG.etl_watermark`) to track last successful load per table and support incremental ETL runs.
- **Data quality separation**: invalid vs. valid records isolated in staging (`order_history_invalid_records` / `order_history_valid_records`).

## 🔄 ETL Process (SSIS)

- `Main.dtsx` orchestrates the load order (dimensions → bridges → facts).
- Each dimension package extracts from source, applies SCD Type 2 logic, and loads into `DWH`.
- `Fact_Order.dtsx` and `Fact_Order_History.dtsx` load transactional/fact data with lookups against dimension surrogate keys.

## 📊 OLAP Cube (SSAS)

Two cubes are built on top of the warehouse:
- **Fact_Orders cube** – order-line level analysis (sales, quantity, revenue)
- **Fact_History cube** – historical order status tracking

## 📈 Dashboards (Power BI)

Interactive dashboards analyzing sales performance, customer geography, top books/authors, and order trends over time.

![Dashboard Preview](Pictures/2.png)

## ▶️ How to Run

1. Restore the source database and run `SQL Queries/STG.sql` then `DWH.sql` to create the staging and warehouse schemas.
2. Run `Date.sql` and `time.sql` to populate the Date/Time dimensions.
3. Open `gravity_books_SSIS/gravity_books.sln` in Visual Studio (SSDT), configure connection managers, and execute `Main.dtsx`.
4. Deploy the `gravity_books_SSAS` project to an SSAS instance and process the cubes.
5. Open the `.pbix` files in Power BI Desktop and refresh the data source connection.

## 📌 Notes

- Built as a learning/portfolio project to demonstrate a full Kimball-style dimensional modeling pipeline from source to BI.
