
CREATE TABLE DWH.address (
    -- Source Columns
	address_sk          INT IDENTITY(1,1)   NOT NULL,
    address_id          INT,
    street_number       VARCHAR(50),
    street_name         VARCHAR(200),
    city                VARCHAR(100),
    country_id          INT,
	country_name        VARCHAR(200),

	-- SCD Type 2
    start_date          DATETIME            NOT NULL DEFAULT GETDATE(),
    end_date            DATETIME,
    is_current          BIT                 NOT NULL DEFAULT 1,

	-- Metadata
    dwh_load_date       DATETIME            NOT NULL DEFAULT GETDATE(),
    dwh_modified_date   DATETIME            NOT NULL DEFAULT GETDATE(),

	CONSTRAINT PK_Dim_Address PRIMARY KEY (address_sk)
);

-- 3. DWH.book
CREATE TABLE DWH.book (
	book_sk             INT IDENTITY(1,1),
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


	-- SCD Type 2
    start_date          DATETIME            NOT NULL DEFAULT GETDATE(),
    end_date            DATETIME,
    is_current          BIT                 NOT NULL DEFAULT 1,

	-- Metadata
    dwh_load_date       DATETIME            NOT NULL DEFAULT GETDATE(),
    dwh_modified_date   DATETIME            NOT NULL DEFAULT GETDATE(),

	CONSTRAINT PK_Dim_Book PRIMARY KEY (book_sk)
);

CREATE TABLE DWH.author (
	author_sk			INT IDENTITY(1,1),
    author_id           INT,
    author_name         VARCHAR(400),

	-- SCD Type 2
    start_date          DATETIME            NOT NULL DEFAULT GETDATE(),
    end_date            DATETIME,
    is_current          BIT                 NOT NULL DEFAULT 1,

	-- Metadata
    dwh_load_date       DATETIME            NOT NULL DEFAULT GETDATE(),
    dwh_modified_date   DATETIME            NOT NULL DEFAULT GETDATE(),

	CONSTRAINT PK_Dim_Author PRIMARY KEY (author_sk)
);

-- 7. STG.customer
CREATE TABLE DWH.customer (
	customer_sk			INT IDENTITY(1,1),
    customer_id         INT,
    first_name          VARCHAR(200),
    last_name           VARCHAR(200),
    email               VARCHAR(350),

	-- SCD Type 2
    start_date          DATETIME            NOT NULL DEFAULT GETDATE(),
    end_date            DATETIME,
    is_current          BIT                 NOT NULL DEFAULT 1,

	-- Metadata
    dwh_load_date       DATETIME            NOT NULL DEFAULT GETDATE(),
    dwh_modified_date   DATETIME            NOT NULL DEFAULT GETDATE(),

	CONSTRAINT PK_Dim_Customer PRIMARY KEY (customer_sk)
);

CREATE TABLE DWH.bridge_book_author (
    book_sk     INT NOT NULL,
    author_sk   INT NOT NULL,

	-- Metadata
    dwh_load_date       DATETIME            NOT NULL DEFAULT GETDATE(),
    dwh_modified_date   DATETIME            NOT NULL DEFAULT GETDATE(),

	CONSTRAINT PK_Bridge_Book_Author PRIMARY KEY (book_sk, author_sk),
	CONSTRAINT FK_Bridge_Book     FOREIGN KEY (book_sk)     REFERENCES DWH.book(book_sk),
    CONSTRAINT FK_Bridge_Author     FOREIGN KEY (author_sk)     REFERENCES DWH.author(author_sk)

);


CREATE TABLE DWH.bridge_customer_address (
    customer_sk          INT,
    address_sk           INT,
	status_id            INT,
    address_status       VARCHAR(30),

	-- Metadata
    dwh_load_date       DATETIME            NOT NULL DEFAULT GETDATE(),
    dwh_modified_date   DATETIME            NOT NULL DEFAULT GETDATE(),

	CONSTRAINT PK_Bridge_customer_address PRIMARY KEY (customer_sk, address_sk),
	CONSTRAINT FK_Bridge_customer     FOREIGN KEY (customer_sk)     REFERENCES DWH.customer(customer_sk),
    CONSTRAINT FK_Bridge_address     FOREIGN KEY (address_sk)     REFERENCES DWH.address(address_sk)

);


-- 10. STG.shipping_method
CREATE TABLE DWH.shipping_method (
	method_sk			INT IDENTITY(1,1),
    method_id           INT,
    method_name         VARCHAR(100),
    cost                DECIMAL(10,2),

	-- SCD Type 2
    start_date          DATETIME            NOT NULL DEFAULT GETDATE(),
    end_date            DATETIME,
    is_current          BIT                 NOT NULL DEFAULT 1,

	-- Metadata
    dwh_load_date       DATETIME            NOT NULL DEFAULT GETDATE(),
    dwh_modified_date   DATETIME            NOT NULL DEFAULT GETDATE(),

	CONSTRAINT PK_Dim_Shipping_Method PRIMARY KEY (method_sk)
);

CREATE TABLE DWH.fact_order_history (
    
    fact_sk INT IDENTITY(1,1),

    -- Business Key
    order_id INT NOT NULL UNIQUE,

	customer_sk INT NOT NULL,
	address_sk INT NOT NULL,
	shipping_sk INT NOT NULL,

    -- Dates لكل مرحلة
    order_received_date_key INT,
    pending_delivery_date_key INT,
    delivery_in_progress_date_key INT,
    delivered_date_key INT,
    cancelled_date_key INT,
    returned_date_key INT,

    -- Durations (KPIs قوية جداً)
	days_pending INT,
	days_to_ship INT,
    days_to_deliver INT,

    -- Status الحالي (اختياري بس مهم)
    current_status INT,

    -- Audit Columns
    dwh_modified_date   DATETIME            NOT NULL DEFAULT GETDATE(),

	CONSTRAINT PK_Fact_Orders_History   PRIMARY KEY (fact_sk),
	CONSTRAINT FK_Fact_History_Customer FOREIGN KEY (customer_sk) REFERENCES DWH.customer(customer_sk),
	CONSTRAINT FK_Fact_History_Address  FOREIGN KEY (address_sk)  REFERENCES DWH.address(address_sk),
    CONSTRAINT FK_Fact_History_Shipping FOREIGN KEY (shipping_sk) REFERENCES DWH.shipping_method(method_sk),
    CONSTRAINT FK_order_received_Date FOREIGN KEY (order_received_date_key) REFERENCES DWH.Dim_Date(Date_SK),
    CONSTRAINT FK_pending_delivery_Date FOREIGN KEY (pending_delivery_date_key) REFERENCES DWH.Dim_Date(Date_SK),
    CONSTRAINT FK_delivery_in_progress_Date FOREIGN KEY (delivery_in_progress_date_key) REFERENCES DWH.Dim_Date(Date_SK),
    CONSTRAINT FK_delivered_Date FOREIGN KEY (delivered_date_key) REFERENCES DWH.Dim_Date(Date_SK),
    CONSTRAINT FK_cancelled_Date FOREIGN KEY (cancelled_date_key) REFERENCES DWH.Dim_Date(Date_SK),
    CONSTRAINT FK_returned_Date FOREIGN KEY (returned_date_key) REFERENCES DWH.Dim_Date(Date_SK)

);


CREATE TABLE DWH.fact_orders (
    fact_sk             INT IDENTITY(1,1)   NOT NULL,

    -- Source Keys (for traceability)
    order_id            INT                 NOT NULL,
    line_id             INT                 NOT NULL,

    -- Foreign Keys to Dimensions
    customer_sk         INT                 NOT NULL,
    book_sk             INT                 NOT NULL,
    address_sk          INT                 NOT NULL,
    shipping_sk         INT                 NOT NULL,
    date_sk             INT                 NOT NULL,  -- FK to Dim_Date (your own)
	time_sk		        INT                 NOT NULL,

    -- Measures
    unit_price          DECIMAL(10,2)       NOT NULL,
    quantity            INT                 NOT NULL,
    total_price         DECIMAL(10,2)       NOT NULL,      -- unit_price * quantity

    -- Metadata
    dwh_load_date       DATETIME            NOT NULL DEFAULT GETDATE(),

    CONSTRAINT PK_Fact_Orders   PRIMARY KEY (fact_sk),
    CONSTRAINT FK_Fact_Customer FOREIGN KEY (customer_sk) REFERENCES DWH.customer(customer_sk),
    CONSTRAINT FK_Fact_Book     FOREIGN KEY (book_sk)     REFERENCES DWH.book(book_sk),
    CONSTRAINT FK_Fact_Address  FOREIGN KEY (address_sk)  REFERENCES DWH.address(address_sk),
    CONSTRAINT FK_Fact_Shipping FOREIGN KEY (shipping_sk) REFERENCES DWH.shipping_method(method_sk),
    CONSTRAINT FK_Fact_Date FOREIGN KEY (date_sk) REFERENCES DWH.Dim_Date(Date_SK),
    CONSTRAINT FK_Fact_Time FOREIGN KEY (time_sk) REFERENCES DWH.Dim_Time(Time_SK)
);

CREATE NONCLUSTERED INDEX idx_fact_orders_customer
ON DWH.fact_orders(customer_sk);

CREATE NONCLUSTERED INDEX idx_fact_orders_book
ON DWH.fact_orders(book_sk);

CREATE NONCLUSTERED INDEX idx_fact_orders_address
ON DWH.fact_orders(address_sk);

CREATE NONCLUSTERED INDEX idx_fact_orders_shipping
ON DWH.fact_orders(shipping_sk);

CREATE NONCLUSTERED INDEX idx_fact_orders_date
ON DWH.fact_orders(date_sk);

CREATE NONCLUSTERED INDEX idx_fact_orders_time
ON DWH.fact_orders(time_sk);



CREATE NONCLUSTERED INDEX idx_factOrdersHistory_customer
ON DWH.fact_order_history(customer_sk);

CREATE NONCLUSTERED INDEX idx_factOrdersHistory_address
ON DWH.fact_order_history(address_sk);

CREATE NONCLUSTERED INDEX idx_factOrdersHistory_shipped
ON DWH.fact_order_history(shipping_sk);

CREATE NONCLUSTERED INDEX idx_factOrdersHistory_received
ON DWH.fact_order_history(order_received_date_key);

CREATE NONCLUSTERED INDEX idx_factOrdersHistory_pending
ON DWH.fact_order_history(pending_delivery_date_key);

CREATE NONCLUSTERED INDEX idx_factOrdersHistory_in_progress
ON DWH.fact_order_history(delivery_in_progress_date_key);

CREATE NONCLUSTERED INDEX idx_factOrdersHistory_delivered
ON DWH.fact_order_history(delivered_date_key);

CREATE NONCLUSTERED INDEX idx_factOrdersHistory_cancelled
ON DWH.fact_order_history(cancelled_date_key);

CREATE NONCLUSTERED INDEX idx_factOrdersHistory_returned
ON DWH.fact_order_history(returned_date_key);

