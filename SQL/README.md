# SQL Source Codes

This directory contains the technical backbone of the project, including the database structure and the analytical scripts.

## File Descriptions

### 1. `database_dump.sql`
* **Type:** Full Database Export (Dump)
* **Description:** This file contains the complete schema definition (CREATE TABLE statements) and the inserted data (INSERT statements).
* **Usage:** Run this file first to recreate the entire database environment on your local machine. It handles table creation, primary/foreign key constraints, and data population.

### 2. `analysis_queries.sql`
* **Type:** Data Manipulation & Analysis Script
* **Description:** A collection of SQL queries designed to extract meaningful insights from the database.
* **Key Queries Include:**
    * **Total Sales by Year:** Tracks industry growth over time.
    * **Top Selling Games:** Lists the most successful titles globally.
    * **Sales by Genre:** Analyzes which genres generate the most revenue.
    * **High-Rated Games:** Filters games with high critic scores to compare quality vs. sales.
    * **Views & Procedures:** Definitions for `Yearly_Sales` (View) and `Get_Sales_By_Year` (Stored Procedure).

## How to Execute
If you are using **MySQL Workbench**:
1.  Open `database_dump.sql` and click the **Lightning Bolt** icon to build the database.
2.  Open `analysis_queries.sql` to run specific analysis blocks individually.