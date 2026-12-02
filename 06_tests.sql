USE stocksync;
-- Run statements individually on fresh sample data, before benchmark.
SELECT SUM(line_total) AS baseline_revenue FROM completed_sales; -- expected 66000
CALL GetSalesReport('2026-11-01','2026-11-30'); -- expected 51000 and 3000
SELECT stock_quantity FROM products WHERE product_id=3; -- 8
CALL PlaceOrder(1,3,2); -- success
SELECT stock_quantity FROM products WHERE product_id=3; -- 6
-- Expected errors below: uncomment and execute one at a time.
-- CALL PlaceOrder(1,3,999); -- insufficient stock
-- CALL PlaceOrder(1,3,0); -- invalid quantity
-- CALL PlaceOrder(999,3,1); -- invalid customer; rollback restores stock
-- UPDATE products SET price=-1 WHERE product_id=3; -- check constraint
-- INSERT INTO customers(name,email) VALUES('Duplicate','asha@example.com'); -- unique constraint
-- CALL GetSalesReport('2026-12-01','2026-11-01'); -- invalid dates
SELECT stock_quantity FROM products WHERE product_id=3; -- still 6 after failed tests
-- Diagnostic: completed orders missing line items (expected empty).
SELECT o.order_id FROM orders o LEFT JOIN order_items i ON i.order_id=o.order_id WHERE o.status='Completed' AND i.item_id IS NULL;
