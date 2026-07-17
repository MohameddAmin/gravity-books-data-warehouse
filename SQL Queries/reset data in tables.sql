truncate table [STG].[address];
truncate table [STG].[author];
truncate table [STG].[book];
truncate table [STG].[bridge_book_author];
truncate table [STG].[bridge_customer_address];
truncate table [STG].[customer];
truncate table [STG].[fact_order];
truncate table [STG].[shipping_method];
truncate table [STG].[order_history_valid_records];
truncate table [STG].[order_history_invalid_records];

truncate table [DWH].[bridge_book_author];
truncate table [DWH].[bridge_customer_address];
truncate table [DWH].[fact_order_history];
truncate table [DWH].[fact_orders];


delete from [DWH].[address];
delete from [DWH].[author];
delete from [DWH].[book];
delete from[DWH].[customer];
delete from [DWH].[shipping_method];

DBCC CHECKIDENT ('[DWH].[address]', RESEED, 0);
DBCC CHECKIDENT ('[DWH].[author]', RESEED, 0);
DBCC CHECKIDENT ('[DWH].[book]', RESEED, 0);
DBCC CHECKIDENT ('[DWH].[customer]', RESEED, 0);
DBCC CHECKIDENT ('[DWH].[shipping_method]', RESEED, 0);
DBCC CHECKIDENT ('[DWH].[fact_order_history]', RESEED, 0);
DBCC CHECKIDENT ('[DWH].[fact_orders]', RESEED, 0);


update [gravity_books_project].[STG].[etl_watermark]
set [last_load_date] = '1900-01-01 00:00:00.000';

