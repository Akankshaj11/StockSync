USE stocksync;
-- Stock values represent current stock AFTER the historical sales below.
INSERT INTO categories(category_name) VALUES ('Electronics'),('Accessories');
INSERT INTO products(product_name,category_id,price,stock_quantity) VALUES ('Laptop',1,50000,20),('Mouse',2,500,100),('Keyboard',2,1000,8),('Monitor',1,12000,4),('USB Cable',2,200,50);
INSERT INTO customers(name,email,phone) VALUES ('Asha','asha@example.com','9000000001'),('Ravi','ravi@example.com','9000000002'),('Neha','neha@example.com','9000000003'),('Dev','dev@example.com','9000000004');
INSERT INTO orders(customer_id,order_date,status) VALUES (1,'2026-11-01','Completed'),(2,'2026-11-10','Completed'),(1,'2026-12-01','Completed'),(3,'2026-12-01','Cancelled');
INSERT INTO order_items(order_id,product_id,quantity,unit_price) VALUES (1,1,1,50000),(1,2,2,500),(2,3,3,1000),(3,4,1,12000),(4,2,1,500);
