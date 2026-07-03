-- ============================================================
-- Little Lemon SQL – Complete Query & Procedure Collection
-- ============================================================

-- Task 1: Create orders_view
CREATE OR REPLACE VIEW orders_view AS
SELECT 
    order_id,
    quantity,
    item_price * quantity AS total_cost
FROM Order_items
WHERE quantity > 2;

-- Test:
-- SELECT * FROM OrdersView;


-- Task 2: JOIN across Customers, Orders, Order_items, Menu_item
-- Customers with orders costing more than $150
-- Sorted by cost ascending
SELECT 
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS full_name,
    o.order_id,
    o.total_cost,
    mi.item_name AS menu_item_name,
    mi.category
FROM Orders o
JOIN Customer c 
    ON o.customer_id = c.customer_id
JOIN Order_items oi
    ON o.order_id = oi.order_id
JOIN Menu_item mi
    ON oi.menu_item_id = mi.menu_item_id
WHERE o.total_cost > 150
ORDER BY o.total_cost ASC;


-- Task 3: ANY + Subquery
-- Menu items with quantity > 2 in any order
SELECT item_name
FROM Menu_item
WHERE menu_item_id = ANY (
    SELECT menu_item_id
    FROM Order_items
    WHERE quantity > 2
);

-- ============================================================
-- Stored Procedures & Prepared Statements
-- ============================================================

-- Task 1: Stored Procedure – get_max_quantity
DELIMITER //
CREATE PROCEDURE get_max_quantity()
BEGIN
    SELECT MAX(quantity) AS max_quantity
    FROM Order_items;
END //
DELIMITER ;

-- Test:
-- CALL get_max_quantity();


-- Task 2: Prepared Statement – get_order_detail
PREPARE get_order_detail FROM
'SELECT 
     o.order_id,
     oi.quantity,
     o.total_cost
  FROM Orders o
  JOIN Order_items oi
       ON o.order_id = oi.order_id
  WHERE o.customer_id = ?';

-- Example variable:
-- SET @id = 1;
-- EXECUTE get_order_detail USING @id;


-- Task 3: Stored Procedure – order_to_cancel
DELIMITER //
CREATE PROCEDURE order_to_cancel(IN cancel_order_id INT)
BEGIN
    DELETE FROM Orders
    WHERE order_id = cancel_order_id;
END //
DELIMITER ;

-- Test:
-- CALL order_to_cancel(5);


-- ============================================================
-- MODULE: Bookings Table + Procedures + Transactions
-- ============================================================

-- Task 1: Insert booking records
INSERT INTO Bookings (booking_id, booking_date, table_number, customer_id)
VALUES
(1, '2022-10-10', 5, 1),
(2, '2022-11-12', 3, 3),
(3, '2022-10-11', 2, 2),
(4, '2022-10-13', 2, 1);

-- If booking_id must auto-increment:
-- ALTER TABLE Bookings MODIFY booking_id INT NOT NULL AUTO_INCREMENT;


-- Task 2: Stored Procedure – check_booking
DELIMITER //
CREATE PROCEDURE check_booking(IN in_date DATE, IN in_table INT)
BEGIN
    DECLARE booking_count INT;

    SELECT COUNT(*) INTO booking_count
    FROM Bookings
    WHERE booking_date = in_date
      AND table_number = in_table;

    IF booking_count > 0 THEN
        SELECT CONCAT('Table ', in_table, ' is already booked on ', in_date) AS Status;
    ELSE
        SELECT CONCAT('Table ', in_table, ' is available on ', in_date) AS Status;
    END IF;
END //
DELIMITER ;

-- Test:
-- CALL check_booking('2022-10-10', 5);


-- Task 3: Stored Procedure + Transaction – add_valid_booking
DELIMITER //
CREATE PROCEDURE add_valid_booking(
    IN in_date DATE,
    IN in_table INT,
    IN in_customer INT
)
BEGIN
    DECLARE booking_count INT;

    START TRANSACTION;

    SELECT COUNT(*) INTO booking_count
    FROM Bookings
    WHERE booking_date = in_date
      AND table_number = in_table;

    IF booking_count > 0 THEN
        ROLLBACK;
        SELECT CONCAT('Booking cancelled: Table ', in_table,
                      ' is already booked on ', in_date) AS Status;
    ELSE
        INSERT INTO Bookings (booking_date, table_number, customer_id)
        VALUES (in_date, in_table, in_customer);

        COMMIT;
        SELECT CONCAT('Booking confirmed for table ', in_table,
                      ' on ', in_date) AS Status;
    END IF;
END //
DELIMITER ;

-- Tests:
-- CALL AddValidBooking('2022-10-10', 5, 2);   -- rollback
-- CALL AddValidBooking('2022-12-01', 4, 3);   -- commit

-- INSERT UPDATE DELETE PROCEDURES

-- Task 1

DELIMITER //
CREATE PROCEDURE add_booking(
    IN in_booking_id INT,
    IN in_customer_id INT,
    IN in_booking_date DATE,
    IN in_table_number INT
)
BEGIN
    INSERT INTO Bookings (booking_id, customer_id, booking_date, table_number)
    VALUES (in_booking_id, in_customer_id, in_booking_date, in_table_number);

    SELECT CONCAT('Booking added: ID ', in_booking_id) AS Status;
END //
DELIMITER ;

-- CALL add_booking(10, 2, '2022-12-05', 4);

-- Task 2

DELIMITER //
CREATE PROCEDURE update_booking(
    IN in_booking_id INT,
    IN in_new_date DATE
)
BEGIN
    UPDATE Bookings
    SET booking_date = in_new_date
    WHERE booking_id = in_booking_id;

    SELECT CONCAT('Booking ', in_booking_id, ' updated to ', in_new_date) AS Status;
END //
DELIMITER ;

-- CALL update_booking(10, '2022-12-20');

-- Task 3
DELIMITER //

CREATE PROCEDURE cancel_booking(
    IN in_booking_id INT
)
BEGIN
    DELETE FROM Bookings
    WHERE booking_id = in_booking_id;

    SELECT CONCAT('Booking ', in_booking_id, ' cancelled.') AS Status;
END //

DELIMITER ;

CALL cancel_booking(10);
