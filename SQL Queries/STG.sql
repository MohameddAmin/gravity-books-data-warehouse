
-- =============================================
-- STAGING TABLES (SSIS-Ready / Incremental)
-- =============================================
-- 1. STG.address
CREATE TABLE STG.address (
    -- Source Columns
    address_id          INT,
    street_number       VARCHAR(50),
    street_name         VARCHAR(200),
    city                VARCHAR(100),
    country_id          INT,
	country_name        VARCHAR(200),

    -- SSIS Metadata
    STG_load_date       DATETIME     NOT NULL DEFAULT GETDATE(),
	STG_update_date DATETIME NOT NULL DEFAULT GETDATE()
);

-- 2. STG.author
CREATE TABLE STG.author (
    author_id           INT,
    author_name         VARCHAR(400),

    -- SSIS Metadata
    STG_load_date       DATETIME     NOT NULL DEFAULT GETDATE(),
	STG_update_date DATETIME NOT NULL DEFAULT GETDATE()
);

-- 3. STG.book
CREATE TABLE STG.book (
    book_id             INT,
    title               VARCHAR(400),
    isbn13              VARCHAR(20),
    language_id         INT,
    language_code       VARCHAR(10),
    language_name       VARCHAR(100),
    num_pages           INT,
    publication_date    DATE,
    publisher_id        INT,
	publisher_name      VARCHAR(1000),

    -- SSIS Metadata
    STG_load_date       DATETIME     NOT NULL DEFAULT GETDATE(),
	STG_update_date DATETIME NOT NULL DEFAULT GETDATE()
);

-- 4. STG.book_author
CREATE TABLE STG.bridge_book_author (
    book_id             INT,
    author_id           INT,

    -- SSIS Metadata
    STG_load_date       DATETIME     NOT NULL DEFAULT GETDATE(),
	STG_update_date DATETIME NOT NULL DEFAULT GETDATE()
);


-- 6. STG.cust_order
CREATE TABLE STG.fact_order (
    line_id             INT,
    order_id            INT,
    customer_id         INT,
    shipping_method_id  INT,
    dest_address_id     INT,
    book_id             INT,
	order_date          DATETIME,
    price               DECIMAL(10,2),
	quantity            INT,

    -- SSIS Metadata
    STG_load_date       DATETIME     NOT NULL DEFAULT GETDATE(),
	STG_update_date DATETIME NOT NULL DEFAULT GETDATE()
);

-- 7. STG.customer
CREATE TABLE STG.customer (
    customer_id         INT,
    first_name          VARCHAR(200),
    last_name           VARCHAR(200),
    email               VARCHAR(350),

    -- SSIS Metadata
    STG_load_date       DATETIME     NOT NULL DEFAULT GETDATE(),
	STG_update_date DATETIME NOT NULL DEFAULT GETDATE()
);
-- 4. STG.book_author
CREATE TABLE STG.bridge_customer_address (
    customer_id          INT,
    address_id           INT,
	status_id            INT,
    address_status       VARCHAR(30),
    -- SSIS Metadata
    STG_load_date       DATETIME     NOT NULL DEFAULT GETDATE(),
	STG_update_date DATETIME NOT NULL DEFAULT GETDATE()
);

CREATE TABLE STG.order_history_invalid_records (
    [order_id] int,
	[customer_id] int,
	[dest_address_id] int,
	[shipping_method_id] int,
	[status_id] int,
    [status_value] varchar(20),
    [status_date] datetime,
	
	-- SSIS Metadata
    STG_load_date       DATETIME     NOT NULL DEFAULT GETDATE(),
	STG_update_date DATETIME NOT NULL DEFAULT GETDATE()
)

CREATE TABLE STG.order_history_valid_records(
    [order_id] int,
	[customer_id] int,
	[dest_address_id] int,
	[shipping_method_id] int,
	[status_id] int,
    [status_value] varchar(20),
    [status_date] datetime,
	
	-- SSIS Metadata
    STG_load_date       DATETIME     NOT NULL DEFAULT GETDATE(),
	STG_update_date DATETIME NOT NULL DEFAULT GETDATE()
)

-- 10. STG.shipping_method
CREATE TABLE STG.shipping_method (
    method_id           INT,
    method_name         VARCHAR(100),
    cost                DECIMAL(10,2),

    -- SSIS Metadata
    STG_load_date       DATETIME     NOT NULL DEFAULT GETDATE(),
	STG_update_date DATETIME NOT NULL DEFAULT GETDATE()
);


-- 11 SSIS reads & writes this to track last load
CREATE TABLE STG.etl_watermark (
    table_name          VARCHAR(200)   NOT NULL,
    last_load_date      DATETIME        NOT NULL DEFAULT '1900-01-01',
    last_run_status     VARCHAR(20)    NOT NULL DEFAULT 'SUCCESS',  -- SUCCESS | FAILED
    last_run_time       DATETIME        NOT NULL DEFAULT GETDATE(),

    CONSTRAINT PK_etl_watermark PRIMARY KEY (table_name)
);

INSERT INTO STG.etl_watermark (table_name) VALUES
('STG.address'),
('STG.author'),
('STG.book'),
('STG.customer'),
('STG.shipping_method'),
('STG.fact_order'),
('STG.order_history_valid_records'),
('STG.bridge_book_author'),
('STG.bridge_customer_address')
