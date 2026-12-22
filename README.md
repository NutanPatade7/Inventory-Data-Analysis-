# Inventory Data Analysis Dashboard (SQL Server & Power BI)

## 📊 Project Overview

An end-to-end inventory analytics project combining **Microsoft SQL Server (T-SQL)** for data validation, cleaning, and environment-based table joins (`test_env` and `prod`) with **Microsoft Power BI** for interactive reporting[cite: 11, 12]. The workflow integrates product catalog details (`Products (1).csv`) with both test and production inventory datasets to monitor product availability, customer demand, and pricing via custom **DAX** measures.

---

## 📁 Repository Structure

```
├── prod power bi report.pbix                 # Main production Power BI dashboard file
├── Prod+Env+Inventory+Dataset.csv              # Production environment inventory records
├── Test+Environment+Inventory+Dataset (1).csv  # Test environment inventory records
├── Products (1).csv                            # Product dimension lookup table
├── DAX+Formulae+Inventory+Data+Analysis.xlsx   # Documentation of DAX measures used in Power BI
├── Inventory_SQL_Script.sql                    # T-SQL script for test_env & prod cleaning/joins
└── README.md                                   # Project documentation
```

---

## 📋 Dataset Overview

The project uses three CSV datasets loaded into SQL Server:

* **`Products (1).csv` (`[dbo].[Products ]`):** Product dimension table containing `Product_ID`, `Product_Name`, and `Unit_Price`.
* **`Test+Environment+Inventory+Dataset (1).csv` (`[dbo].[Test Environment Inventory Dataset]`):** Test environment records tracking `Product_ID`, `Order_Date_DD_MM_YYYY`, `Availability`, and `Demand`.
* **`Prod+Env+Inventory+Dataset.csv` (`[dbo].[Prod Env Inventory Dataset]`):** Production environment records tracking `Product_ID`, `Order_Date_DD_MM_YYYY`, `Availability`, and `Demand`.
* **`DAX+Formulae+Inventory+Data+Analysis.xlsx`:** Reference spreadsheet documenting the DAX formulas implemented in the Power BI report.

---

## 🧹 SQL Data Cleaning & Transformation

The T-SQL workflow manages two separate SQL Server databases—**`test_env`** and **`prod`**—to validate, standardize, and enrich inventory data before reporting:

### 1. Test Environment (`test_env`)
* Created and switched to the `test_env` database.
* Explored distinct values across `Product_ID`, `Order_Date_DD_MM_YYYY`, `Availability`, and `Demand` in `[dbo].[Test Environment Inventory Dataset]`.
* Performed a `LEFT JOIN` between `[dbo].[Test Environment Inventory Dataset]` and `[dbo].[Products ]` on `Product_ID`, materializing the enriched result into **`new_table`** (`Product_ID`, `Order_Date_DD_MM_YYYY`, `Availability`, `Demand`, `Product_Name`, `Unit_Price`).

### 2. Production Environment (`prod`)
* Created and switched to the `prod` database.
* Checked `[dbo].[Prod Env Inventory Dataset]` for `NULL` or blank (`' '`) values in `Order_Date_DD_MM_YYYY`.
* Audited distinct `Product_ID` values and corrected invalid/remapped IDs:
  * Updated `Product_ID = 21` → **`7`**
  * Updated `Product_ID = 22` → **`11`**
* Verified distinct values for `Availability` and `Demand` in ascending order.
* Performed a `LEFT JOIN` with `[dbo].[Products ]` on `Product_ID` and saved the combined dataset into **`new_table`** for Power BI ingestion.

---

## 🛠️ Tools & Technologies

* **Microsoft SQL Server (T-SQL)** – Database creation (`test_env`, `prod`), data profiling, ID correction, and `LEFT JOIN` ETL[cite: 12]
* **Microsoft Power BI Desktop** – Data modeling, DAX calculations, and interactive dashboard reporting (`prod power bi report.pbix`)
* **DAX (Data Analysis Expressions)** – Custom KPIs and measures documented in `DAX+Formulae+Inventory+Data+Analysis.xlsx`
* **Microsoft Excel / CSV** – Source data storage and formula documentation

---

