-- ============================================================================
-- Unit 4: Normalization and Transactions
-- Practical 4: Database Normalization and Transaction Management for an
--              Online Shopping System
-- Student Name: Harshal | Roll Number: RU-25-10559
-- Target DBMS : MySQL 8.0+
-- ============================================================================

-- ============================================================================
-- PART A: Create Normalized Tables (3NF / BCNF)
-- ============================================================================

DROP DATABASE IF EXISTS online_shopping_db;
CREATE DATABASE online_shopping_db
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;
USE online_shopping_db;

-- 1. CUSTOMERS (Customer_ID [PK], Customer_Name, Customer_Address)
CREATE TABLE CUSTOMERS (
    Customer_ID      INT          PRIMARY KEY,
    Customer_Name    VARCHAR(100) NOT NULL,
    Customer_Address VARCHAR(200) NOT NULL
) ENGINE=InnoDB;

-- 2. PRODUCTS (Product_ID [PK], Product_Name, Price, Stock_Quantity)
CREATE TABLE PRODUCTS (
    Product_ID     INT            PRIMARY KEY,
    Product_Name   VARCHAR(120)   NOT NULL,
    Price          DECIMAL(10, 2) NOT NULL,
    Stock_Quantity INT            NOT NULL,
    CONSTRAINT chk_product_price CHECK (Price > 0),
    CONSTRAINT chk_product_stock CHECK (Stock_Quantity >= 0)
) ENGINE=InnoDB;

-- 3. ORDERS (Order_ID [PK], Customer_ID [FK], Order_Date)
CREATE TABLE ORDERS (
    Order_ID    INT  PRIMARY KEY,
    Customer_ID INT  NOT NULL,
    Order_Date  DATE NOT NULL DEFAULT (CURRENT_DATE),
    CONSTRAINT fk_orders_customer
        FOREIGN KEY (Customer_ID) REFERENCES CUSTOMERS(Customer_ID)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;

-- 4. ORDER_ITEMS (Order_ID [PK, FK], Product_ID [PK, FK], Quantity)
CREATE TABLE ORDER_ITEMS (
    Order_ID   INT NOT NULL,
    Product_ID INT NOT NULL,
    Quantity   INT NOT NULL,
    PRIMARY KEY (Order_ID, Product_ID),
    CONSTRAINT chk_item_quantity CHECK (Quantity > 0),
    CONSTRAINT fk_items_order
        FOREIGN KEY (Order_ID) REFERENCES ORDERS(Order_ID)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_items_product
        FOREIGN KEY (Product_ID) REFERENCES PRODUCTS(Product_ID)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;

-- ============================================================================
-- PART B: Seed Initial Sample Data
-- ============================================================================

INSERT INTO CUSTOMERS (Customer_ID, Customer_Name, Customer_Address) VALUES
(1, 'Harshal',        'Sector 4, Raipur, CG'),
(2, 'Ananya Verma',   'Civil Lines, Nagpur, MH'),
(3, 'Rohan Kulkarni', 'Kothrud, Pune, MH'),
(4, 'Sneha Patel',    'Navrangpura, Ahmedabad, GJ');

INSERT INTO PRODUCTS (Product_ID, Product_Name, Price, Stock_Quantity) VALUES
(501, 'Wireless Mouse',         799.00,  20),
(502, 'Mechanical Keyboard',   2499.00,  15),
(503, 'USB-C Hub 7-in-1',      1299.00,  25),
(504, '27-inch IPS Monitor',  14999.00,  10);

INSERT INTO ORDERS (Order_ID, Customer_ID, Order_Date) VALUES
(1001, 1, '2026-09-01'),
(1002, 2, '2026-09-02');

INSERT INTO ORDER_ITEMS (Order_ID, Product_ID, Quantity) VALUES
(1001, 501, 2),
(1001, 503, 1),
(1002, 502, 1);

-- Inspect normalized schema tables
SHOW TABLES;
SELECT * FROM CUSTOMERS;
SELECT * FROM PRODUCTS;

-- ============================================================================
-- PART C: Transaction Management Demonstrations
--         (START TRANSACTION, COMMIT, ROLLBACK, SAVEPOINT)
-- ============================================================================

-- 1. Demonstrate START TRANSACTION and COMMIT
START TRANSACTION;
    INSERT INTO CUSTOMERS (Customer_ID, Customer_Name, Customer_Address)
    VALUES (5, 'Aditya Mishra', 'Indrapuri, Bhopal, MP');
COMMIT;

SELECT 'After COMMIT (Customer 5 persisted)' AS Step_Status, Customer_ID, Customer_Name
FROM CUSTOMERS WHERE Customer_ID = 5;

-- 2. Demonstrate START TRANSACTION and ROLLBACK
START TRANSACTION;
    UPDATE PRODUCTS SET Price = 99999.00 WHERE Product_ID = 501;
    SELECT 'Inside Transaction (Uncommitted Price)' AS Step_Status, Product_ID, Product_Name, Price
    FROM PRODUCTS WHERE Product_ID = 501;
ROLLBACK;

SELECT 'After ROLLBACK (Original Price Restored)' AS Step_Status, Product_ID, Product_Name, Price
FROM PRODUCTS WHERE Product_ID = 501;

-- 3. Demonstrate SAVEPOINT and ROLLBACK TO SAVEPOINT
START TRANSACTION;
    -- Valid adjustment: increase stock of Product 503 by 5 units
    UPDATE PRODUCTS SET Stock_Quantity = Stock_Quantity + 5 WHERE Product_ID = 503;
    SAVEPOINT sp_stock_restocked;

    -- Accidental price reduction to 1.00
    UPDATE PRODUCTS SET Price = 1.00 WHERE Product_ID = 503;

    -- Undo only changes after sp_stock_restocked
    ROLLBACK TO SAVEPOINT sp_stock_restocked;
COMMIT;

SELECT 'After SAVEPOINT + Partial ROLLBACK + COMMIT' AS Step_Status,
       Product_ID, Product_Name, Price, Stock_Quantity
FROM PRODUCTS WHERE Product_ID = 503;

-- ============================================================================
-- PART D: Product Purchase Transaction with Stock Update (ACID Demonstration)
-- ============================================================================

-- Check stock BEFORE purchase (Product 501 Stock = 20, Product 502 Stock = 15)
SELECT 'BEFORE PURCHASE' AS Stage, Product_ID, Product_Name, Price, Stock_Quantity
FROM PRODUCTS WHERE Product_ID IN (501, 502);

-- Scenario 1: Successful Purchase Transaction (Order 1003 by Customer 1: Harshal)
-- Buys 3x Wireless Mouse (501) and 2x Mechanical Keyboard (502)
START TRANSACTION;
    INSERT INTO ORDERS (Order_ID, Customer_ID, Order_Date)
    VALUES (1003, 1, '2026-09-10');

    INSERT INTO ORDER_ITEMS (Order_ID, Product_ID, Quantity)
    VALUES (1003, 501, 3),
           (1003, 502, 2);

    UPDATE PRODUCTS
    SET Stock_Quantity = Stock_Quantity - 3
    WHERE Product_ID = 501;

    UPDATE PRODUCTS
    SET Stock_Quantity = Stock_Quantity - 2
    WHERE Product_ID = 502;
COMMIT;

SELECT 'AFTER COMMITTED PURCHASE (Order 1003)' AS Stage, Product_ID, Product_Name, Stock_Quantity
FROM PRODUCTS WHERE Product_ID IN (501, 502);

-- Scenario 2: Aborted Purchase Transaction (Payment Failure -> Full ROLLBACK)
-- Order 1004 attempts to buy 4x Wireless Mouse (501), then payment fails
START TRANSACTION;
    INSERT INTO ORDERS (Order_ID, Customer_ID, Order_Date)
    VALUES (1004, 3, '2026-09-11');

    INSERT INTO ORDER_ITEMS (Order_ID, Product_ID, Quantity)
    VALUES (1004, 501, 4);

    UPDATE PRODUCTS
    SET Stock_Quantity = Stock_Quantity - 4
    WHERE Product_ID = 501;

    -- Payment declined -> rollback entire transaction atomically
ROLLBACK;

SELECT 'AFTER ABORTED PURCHASE ROLLBACK (Order 1004)' AS Stage, Product_ID, Product_Name, Stock_Quantity
FROM PRODUCTS WHERE Product_ID = 501;

-- Final Normalized Order Summary Report
SELECT
    o.Order_ID,
    o.Order_Date,
    c.Customer_Name,
    c.Customer_Address,
    p.Product_Name,
    oi.Quantity,
    p.Price                   AS Unit_Price,
    (oi.Quantity * p.Price)   AS Line_Total
FROM ORDERS o
INNER JOIN CUSTOMERS c    ON o.Customer_ID = c.Customer_ID
INNER JOIN ORDER_ITEMS oi ON o.Order_ID    = oi.Order_ID
INNER JOIN PRODUCTS p     ON oi.Product_ID = p.Product_ID
ORDER BY o.Order_ID, oi.Product_ID;
