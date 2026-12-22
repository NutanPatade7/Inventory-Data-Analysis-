
create database test_env

use test_env

select * from [dbo].[Products ]


select * from [dbo].[Test Environment Inventory Dataset]

select distinct product_id from [dbo].[Test Environment Inventory Dataset]

select distinct [Order_Date_DD_MM_YYYY] from [dbo].[Test Environment Inventory Dataset]

select distinct Availability from [dbo].[Test Environment Inventory Dataset]


select distinct Demand from [dbo].[Test Environment Inventory Dataset]


------------------------------------------------------

-- left join for both table

select a.Product_ID, a.Order_Date_DD_MM_YYYY ,a.Availability,a.Demand,b.Product_Name,b.Unit_Price
from [dbo].[Test Environment Inventory Dataset]
 as a left join [Products ] as b on a.Product_ID = b.Product_id



 select *  into new_table from
 (select a.Product_ID, a.Order_Date_DD_MM_YYYY ,a.Availability,a.Demand,b.Product_Name,b.Unit_Price
from [dbo].[Test Environment Inventory Dataset]
 as a left join [Products ] as b on a.Product_ID = b.Product_id
 ) x

 -------------------------------------

 select * from new_table

 --------------------------------------------------------------------

 create database prod

use prod


select * from [dbo].[Prod Env Inventory Dataset]


select distinct Order_Date_DD_MM_YYYY
from [dbo].[Prod Env Inventory Dataset]
where order_date_DD_MM_YYYY is null or order_Date_DD_MM_YYYY = ' ' 


 --- 21 ---> 7  product id
 ---22 --- > 11


select distinct Product_ID
from [dbo].[Prod Env Inventory Dataset] order by product_Id


update [dbo].[Prod Env Inventory Dataset]
set product_id = 7 where product_id = 21

update [dbo].[Prod Env Inventory Dataset]
set product_id = 11 where product_id = 22


select distinct availability from [dbo].[Prod Env Inventory Dataset] order by availability


select distinct demand from [dbo].[Prod Env Inventory Dataset] order by demand



----------------------------------------------
select *  into new_table from
 (select a.Product_ID, a.Order_Date_DD_MM_YYYY ,a.Availability,a.Demand,b.Product_Name,b.Unit_Price
from [dbo].[Prod Env Inventory Dataset]
 as a left join [Products ] as b on a.Product_ID = b.Product_id
 ) x

 select * from new_table


