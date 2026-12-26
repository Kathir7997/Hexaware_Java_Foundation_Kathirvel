USE retail_inventory_db;

DROP PROCEDURE IF EXISTS sp_reserve_order;
DELIMITER $$
CREATE PROCEDURE sp_reserve_order(
    IN p_customer VARCHAR(60),
    IN p_product_id INT,
    IN p_qty INT
)
BEGIN
    DECLARE v_stock INT;
    DECLARE v_price DECIMAL(10, 2);
    DECLARE v_order_id INT;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'ROLLBACK: SQL error during order reservation' AS reservation_status;
    END;

    START TRANSACTION;

    SELECT stock_qty, price INTO v_stock, v_price
    FROM products
    WHERE product_id = p_product_id
    FOR UPDATE;

    IF v_stock < p_qty OR p_qty <= 0 THEN
        ROLLBACK;
        SELECT CONCAT('ROLLBACK: Insufficient stock (available ', v_stock, ', requested ', p_qty, ')') AS reservation_status;
    ELSE
        UPDATE products
        SET stock_qty = stock_qty - p_qty
        WHERE product_id = p_product_id;

        INSERT INTO orders (customer_name, order_status, order_date, total_amount)
        VALUES (p_customer, 'RESERVED', CURDATE(), v_price * p_qty);

        SET v_order_id = LAST_INSERT_ID();

        INSERT INTO order_items (order_id, product_id, qty, line_total)
        VALUES (v_order_id, p_product_id, p_qty, v_price * p_qty);

        COMMIT;
        SELECT CONCAT('COMMIT: Reserved order ', v_order_id, ' for ', p_customer) AS reservation_status;
    END IF;
END$$
DELIMITER ;

CALL sp_reserve_order('Aarav Mehta', 1, 3);
SELECT product_id, product_name, stock_qty FROM products WHERE product_id IN (1, 4);

CALL sp_reserve_order('Divya Nair', 4, 10);
SELECT product_id, product_name, stock_qty FROM products WHERE product_id IN (1, 4);
SELECT COUNT(*) AS total_orders FROM orders;

DROP TABLE IF EXISTS non_tx_stock;
CREATE TABLE non_tx_stock (
    product_id INT PRIMARY KEY,
    stock_qty INT NOT NULL
) ENGINE=MyISAM;

INSERT INTO non_tx_stock VALUES (4, 4);

START TRANSACTION;
UPDATE non_tx_stock SET stock_qty = stock_qty - 2 WHERE product_id = 4;
ROLLBACK;
SELECT product_id, stock_qty AS myisam_stock_after_rollback FROM non_tx_stock;

/*
output
Valid reservation (Aarav Mehta, 3x Wireless Mouse): COMMIT: Reserved order 1 for Aarav Mehta | product 1 stock 15 -> 12
Insufficient stock (Divya Nair, 10x Keyboard Pro): ROLLBACK: Insufficient stock (available 4, requested 10) | product 4 stays 4, total_orders stays 1
MyISAM non-transactional table after ROLLBACK: stock_qty = 2 (ROLLBACK ignored by MyISAM)

we built an innodb reservation procedure that locks stock inserts order and line items and commits atomically
when requested quantity exceeds available stock the transaction rolls back leaving stock and order counts untouched
we also showed that a non transactional myisam table ignores rollback and leaves stock wrongly reduced
*/
