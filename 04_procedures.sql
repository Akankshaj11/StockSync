USE stocksync;
DELIMITER //
CREATE PROCEDURE GetSalesReport(IN p_start DATE, IN p_end DATE)
BEGIN
 IF p_start IS NULL OR p_end IS NULL OR p_start > p_end THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Invalid date range'; END IF;
 SELECT o.order_id,o.order_date,c.name,SUM(i.quantity*i.unit_price) AS total FROM orders o JOIN customers c ON c.customer_id=o.customer_id JOIN order_items i ON i.order_id=o.order_id WHERE o.status='Completed' AND o.order_date BETWEEN p_start AND p_end GROUP BY o.order_id,o.order_date,c.name ORDER BY o.order_date,o.order_id;
END //
-- Beginner scope: one product per new order. Historical orders may contain multiple items.
CREATE PROCEDURE PlaceOrder(IN p_customer INT, IN p_product INT, IN p_quantity INT)
BEGIN
 DECLARE v_price DECIMAL(12,2);
 DECLARE v_order INT;
 DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
 START TRANSACTION;
 IF p_quantity IS NULL OR p_quantity <= 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Quantity must be positive'; END IF;
 -- Atomic update prevents two orders from overselling the same stock.
 UPDATE products SET stock_quantity=stock_quantity-p_quantity WHERE product_id=p_product AND stock_quantity>=p_quantity;
 IF ROW_COUNT()=0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Product missing or insufficient stock'; END IF;
 SELECT price INTO v_price FROM products WHERE product_id=p_product;
 INSERT INTO orders(customer_id,order_date,status) VALUES(p_customer,CURRENT_DATE(),'Completed');
 SET v_order=LAST_INSERT_ID();
 INSERT INTO order_items(order_id,product_id,quantity,unit_price) VALUES(v_order,p_product,p_quantity,v_price);
 COMMIT;
 SELECT v_order AS new_order_id;
END //
DELIMITER ;
