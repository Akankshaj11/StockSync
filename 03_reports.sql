USE stocksync;
-- 1. Low stock
SELECT * FROM products WHERE stock_quantity < 10;
-- 2. Order details
SELECT o.order_id,c.name,o.order_date,o.status FROM orders o JOIN customers c ON c.customer_id=o.customer_id;
-- 3. Completed revenue
SELECT COALESCE(SUM(i.quantity*i.unit_price),0) AS revenue FROM order_items i JOIN orders o ON o.order_id=i.order_id WHERE o.status='Completed';
-- 4. Completed order count
SELECT COUNT(*) AS completed_orders FROM orders WHERE status='Completed';
-- 5. Monthly sales
SELECT DATE_FORMAT(o.order_date,'%Y-%m') AS sales_month,SUM(i.quantity*i.unit_price) AS revenue FROM orders o JOIN order_items i ON i.order_id=o.order_id WHERE o.status='Completed' GROUP BY sales_month ORDER BY sales_month;
-- 6. Best sellers
SELECT p.product_name,SUM(i.quantity) AS units_sold FROM products p JOIN order_items i ON i.product_id=p.product_id JOIN orders o ON o.order_id=i.order_id WHERE o.status='Completed' GROUP BY p.product_id,p.product_name ORDER BY units_sold DESC;
-- 7. Top customers
SELECT c.name,SUM(i.quantity*i.unit_price) AS revenue FROM customers c JOIN orders o ON o.customer_id=c.customer_id JOIN order_items i ON i.order_id=o.order_id WHERE o.status='Completed' GROUP BY c.customer_id,c.name ORDER BY revenue DESC LIMIT 5;
-- 8. Customers without any orders
SELECT c.* FROM customers c LEFT JOIN orders o ON o.customer_id=c.customer_id WHERE o.order_id IS NULL;
-- 9. Products never sold in a completed order
SELECT p.* FROM products p WHERE NOT EXISTS (SELECT 1 FROM order_items i JOIN orders o ON o.order_id=i.order_id WHERE i.product_id=p.product_id AND o.status='Completed');
-- 10. Category revenue
SELECT c.category_name,SUM(i.quantity*i.unit_price) AS revenue FROM categories c JOIN products p ON p.category_id=c.category_id JOIN order_items i ON i.product_id=p.product_id JOIN orders o ON o.order_id=i.order_id WHERE o.status='Completed' GROUP BY c.category_id,c.category_name;
CREATE OR REPLACE VIEW completed_sales AS SELECT o.order_id,o.order_date,c.name,p.product_name,i.quantity,i.unit_price,i.quantity*i.unit_price AS line_total FROM orders o JOIN customers c ON c.customer_id=o.customer_id JOIN order_items i ON i.order_id=o.order_id JOIN products p ON p.product_id=i.product_id WHERE o.status='Completed';
SELECT * FROM completed_sales;
