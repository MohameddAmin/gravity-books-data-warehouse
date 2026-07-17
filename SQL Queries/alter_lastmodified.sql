use gravity_books2;

-- =============================================
-- Add last_modified_date column to all tables
-- =============================================

-- 1. dbo.address
ALTER TABLE dbo.address ADD last_modified_date DATETIME NOT NULL DEFAULT GETDATE();
UPDATE dbo.address SET last_modified_date = GETDATE();

-- 2. dbo.address_status
ALTER TABLE dbo.address_status ADD last_modified_date DATETIME NOT NULL DEFAULT GETDATE();
UPDATE dbo.address_status SET last_modified_date = GETDATE();

-- 3. dbo.author
ALTER TABLE dbo.author ADD last_modified_date DATETIME NOT NULL DEFAULT GETDATE();
UPDATE dbo.author SET last_modified_date = GETDATE();

-- 4. dbo.book
ALTER TABLE dbo.book ADD last_modified_date DATETIME NOT NULL DEFAULT GETDATE();
UPDATE dbo.book SET last_modified_date = GETDATE();

-- 5. dbo.book_author
ALTER TABLE dbo.book_author ADD last_modified_date DATETIME NOT NULL DEFAULT GETDATE();
UPDATE dbo.book_author SET last_modified_date = GETDATE();

-- 6. dbo.book_language
ALTER TABLE dbo.book_language ADD last_modified_date DATETIME NOT NULL DEFAULT GETDATE();
UPDATE dbo.book_language SET last_modified_date = GETDATE();

-- 7. dbo.country
ALTER TABLE dbo.country ADD last_modified_date DATETIME NOT NULL DEFAULT GETDATE();
UPDATE dbo.country SET last_modified_date = GETDATE();

-- 8. dbo.cust_order
ALTER TABLE dbo.cust_order ADD last_modified_date DATETIME NOT NULL DEFAULT GETDATE();
UPDATE dbo.cust_order SET last_modified_date = GETDATE();

-- 9. dbo.customer
ALTER TABLE dbo.customer ADD last_modified_date DATETIME NOT NULL DEFAULT GETDATE();
UPDATE dbo.customer SET last_modified_date = GETDATE();

-- 10. dbo.customer_address
ALTER TABLE dbo.customer_address ADD last_modified_date DATETIME NOT NULL DEFAULT GETDATE();
UPDATE dbo.customer_address SET last_modified_date = GETDATE();

-- 11. dbo.order_history
ALTER TABLE dbo.order_history ADD last_modified_date DATETIME NOT NULL DEFAULT GETDATE();
UPDATE dbo.order_history SET last_modified_date = GETDATE();

-- 12. dbo.order_line
ALTER TABLE dbo.order_line ADD last_modified_date DATETIME NOT NULL DEFAULT GETDATE();
UPDATE dbo.order_line SET last_modified_date = GETDATE();

-- 13. dbo.order_status
ALTER TABLE dbo.order_status ADD last_modified_date DATETIME NOT NULL DEFAULT GETDATE();
UPDATE dbo.order_status SET last_modified_date = GETDATE();

-- 14. dbo.publisher
ALTER TABLE dbo.publisher ADD last_modified_date DATETIME NOT NULL DEFAULT GETDATE();
UPDATE dbo.publisher SET last_modified_date = GETDATE();

-- 15. dbo.shipping_method
ALTER TABLE dbo.shipping_method ADD last_modified_date DATETIME NOT NULL DEFAULT GETDATE();
UPDATE dbo.shipping_method SET last_modified_date = GETDATE();


-- =============================================
-- Create UPDATE triggers for all tables
-- (INSERT is handled by DEFAULT GETDATE())
-- =============================================

-- 1. dbo.address
CREATE OR ALTER TRIGGER trg_address_update
ON dbo.address AFTER UPDATE AS
BEGIN
    SET NOCOUNT ON;
    UPDATE dbo.address
    SET last_modified_date = GETDATE()
    FROM dbo.address a INNER JOIN inserted i ON a.address_id = i.address_id;
END;

-- 2. dbo.address_status
CREATE OR ALTER TRIGGER trg_address_status_update
ON dbo.address_status AFTER UPDATE AS
BEGIN
    SET NOCOUNT ON;
    UPDATE dbo.address_status
    SET last_modified_date = GETDATE()
    FROM dbo.address_status a INNER JOIN inserted i ON a.status_id = i.status_id;
END;

-- 3. dbo.author
CREATE OR ALTER TRIGGER trg_author_update
ON dbo.author AFTER UPDATE AS
BEGIN
    SET NOCOUNT ON;
    UPDATE dbo.author
    SET last_modified_date = GETDATE()
    FROM dbo.author a INNER JOIN inserted i ON a.author_id = i.author_id;
END;

-- 4. dbo.book
CREATE OR ALTER TRIGGER trg_book_update
ON dbo.book AFTER UPDATE AS
BEGIN
    SET NOCOUNT ON;
    UPDATE dbo.book
    SET last_modified_date = GETDATE()
    FROM dbo.book b INNER JOIN inserted i ON b.book_id = i.book_id;
END;

-- 5. dbo.book_author
CREATE OR ALTER TRIGGER trg_book_author_update
ON dbo.book_author AFTER UPDATE AS
BEGIN
    SET NOCOUNT ON;
    UPDATE dbo.book_author
    SET last_modified_date = GETDATE()
    FROM dbo.book_author ba 
    INNER JOIN inserted i ON ba.book_id = i.book_id AND ba.author_id = i.author_id;
END;

-- 6. dbo.book_language
CREATE OR ALTER TRIGGER trg_book_language_update
ON dbo.book_language AFTER UPDATE AS
BEGIN
    SET NOCOUNT ON;
    UPDATE dbo.book_language
    SET last_modified_date = GETDATE()
    FROM dbo.book_language bl INNER JOIN inserted i ON bl.language_id = i.language_id;
END;

-- 7. dbo.country
CREATE OR ALTER TRIGGER trg_country_update
ON dbo.country AFTER UPDATE AS
BEGIN
    SET NOCOUNT ON;
    UPDATE dbo.country
    SET last_modified_date = GETDATE()
    FROM dbo.country c INNER JOIN inserted i ON c.country_id = i.country_id;
END;

-- 8. dbo.cust_order
CREATE OR ALTER TRIGGER trg_cust_order_update
ON dbo.cust_order AFTER UPDATE AS
BEGIN
    SET NOCOUNT ON;
    UPDATE dbo.cust_order
    SET last_modified_date = GETDATE()
    FROM dbo.cust_order co INNER JOIN inserted i ON co.order_id = i.order_id;
END;

-- 9. dbo.customer
CREATE OR ALTER TRIGGER trg_customer_update
ON dbo.customer AFTER UPDATE AS
BEGIN
    SET NOCOUNT ON;
    UPDATE dbo.customer
    SET last_modified_date = GETDATE()
    FROM dbo.customer c INNER JOIN inserted i ON c.customer_id = i.customer_id;
END;

-- 10. dbo.customer_address
CREATE OR ALTER TRIGGER trg_customer_address_update
ON dbo.customer_address AFTER UPDATE AS
BEGIN
    SET NOCOUNT ON;
    UPDATE dbo.customer_address
    SET last_modified_date = GETDATE()
    FROM dbo.customer_address ca 
    INNER JOIN inserted i ON ca.customer_id = i.customer_id AND ca.address_id = i.address_id;
END;

-- 11. dbo.order_history
CREATE OR ALTER TRIGGER trg_order_history_update
ON dbo.order_history AFTER UPDATE AS
BEGIN
    SET NOCOUNT ON;
    UPDATE dbo.order_history
    SET last_modified_date = GETDATE()
    FROM dbo.order_history oh INNER JOIN inserted i ON oh.history_id = i.history_id;
END;

-- 12. dbo.order_line
CREATE OR ALTER TRIGGER trg_order_line_update
ON dbo.order_line AFTER UPDATE AS
BEGIN
    SET NOCOUNT ON;
    UPDATE dbo.order_line
    SET last_modified_date = GETDATE()
    FROM dbo.order_line ol INNER JOIN inserted i ON ol.line_id = i.line_id;
END;

-- 13. dbo.order_status
CREATE OR ALTER TRIGGER trg_order_status_update
ON dbo.order_status AFTER UPDATE AS
BEGIN
    SET NOCOUNT ON;
    UPDATE dbo.order_status
    SET last_modified_date = GETDATE()
    FROM dbo.order_status os INNER JOIN inserted i ON os.status_id = i.status_id;
END;

-- 14. dbo.publisher
CREATE OR ALTER TRIGGER trg_publisher_update
ON dbo.publisher AFTER UPDATE AS
BEGIN
    SET NOCOUNT ON;
    UPDATE dbo.publisher
    SET last_modified_date = GETDATE()
    FROM dbo.publisher p INNER JOIN inserted i ON p.publisher_id = i.publisher_id;
END;

-- 15. dbo.shipping_method
CREATE OR ALTER TRIGGER trg_shipping_method_update
ON dbo.shipping_method AFTER UPDATE AS
BEGIN
    SET NOCOUNT ON;
    UPDATE dbo.shipping_method
    SET last_modified_date = GETDATE()
    FROM dbo.shipping_method sm INNER JOIN inserted i ON sm.method_id = i.method_id;
END;

