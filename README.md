# StockSync – Inventory and Sales Reporting System
A beginner-friendly, SQL-only retail database portfolio project for a SQL trainee role. Requires MySQL 8.0.16+ and MySQL Workbench. No frontend or backend needed.

## Setup
Open Workbench, connect to a local MySQL server, open each SQL file and execute in this order: 01_schema, 02_sample_data, 03_reports, 04_procedures, 06_tests. Run 05_optimization last on a disposable database copy (it adds synthetic historical sales). Use a fresh database for each full run; scripts are not designed for repeated execution. Do not run against an existing business database.

## Database relationships
Categories 1:N Products; Customers 1:N Orders; Orders 1:N Order_Items; Products 1:N Order_Items. Primary keys identify records; foreign keys prevent orphan references. Unit price is stored in order items to preserve historical prices. Stock is kept in products for simplicity.

## Demo
1. Run low-stock and monthly sales reports in 03_reports.sql.
2. CALL GetSalesReport('2026-11-01','2026-11-30');
3. CALL PlaceOrder(1,3,2); -- sells two keyboards, stock 8 to 6 on fresh data.
4. Try an excessive quantity and an invalid customer; verify stock stays 6.
5. Compare EXPLAIN before and after indexing. Record actual results.

## Scope and limitations
New orders support one product per call and are immediately completed; no payment, cancellation workflow, authentication or supplier management. Historical sample data includes multi-item and cancelled orders. Only completed orders count as revenue. Direct table edits are not protected by application permissions; use the procedure for new sales. MySQL execution has not been verified in the authoring environment; expected test outcomes are provided for local verification.

## Interview guide
- JOIN combines related tables; LEFT JOIN keeps unmatched records.
- GROUP BY groups rows; SUM calculates totals; WHERE filters rows.
- A stored procedure is reusable SQL logic with parameters.
- A transaction groups operations; COMMIT saves and ROLLBACK reverses them on failure.
- An index can speed up selective searches at the cost of storage and write overhead.
- EXPLAIN shows the optimizer's execution plan, not actual elapsed time.
- A view is a saved query, not a separate copy of the data.
- Troubleshooting example: invalid customer causes a foreign-key error after stock update; the exception handler rolls back the update.

## Resume (after local verification)
Developed a MySQL inventory and sales reporting database using relational constraints, joins, parameterized stored procedures and transactions. Implemented reporting views and evaluated query execution plans with indexing.

## Source control
Create a GitHub repository and commit these files. Add screenshots of actual report outputs, successful and failed tests, and EXPLAIN results. GitHub is a transferable source-control skill, not direct experience with TFS or YSR.
