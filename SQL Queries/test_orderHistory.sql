/****** Script for SelectTopNRows command from SSMS  ******/
SELECT  *

  FROM [gravity_books2].[dbo].[order_history]
  where [order_id] in (1,2,3,5,16,9)
  order by [order_id] , [status_date]

insert into [gravity_books2].[dbo].[order_history]([order_id],[status_id],[status_date])
values 
(1,4,'2022-04-08 12:48:40.813'),
(2,4,'2021-01-30 11:53:30.813'),
(3,4,'2020-12-22 21:52:11.813'),
(5,4,'2021-11-28 19:38:51.813'),
(9,3,'2023-01-28 23:35:58.813'),
(16,1,'2021-07-03 02:05:11.813')

delete from [gravity_books2].[dbo].[order_history]
where history_id in (select max(history_id) from [gravity_books2].[dbo].[order_history]
where [order_id] in (1,2,3,5,16,9) group by order_id)

ALTER TABLE [gravity_books2].[dbo].[order_line]
ADD quantity INT;

UPDATE [gravity_books2].[dbo].[order_line]
SET quantity = (ABS(CHECKSUM(NEWID())) % 5) + 1;

