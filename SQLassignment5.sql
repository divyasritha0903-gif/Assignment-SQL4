--Create an ‘Orders’ table which comprises of these columns: 
--‘order_id’, ‘order_date’, ‘amount’, ‘customer_id’
create table orders_table
(
orderid int,
orderdate date,
Amount int,
Customerid int
)

--Insert 5 new records
insert into orders_table
(orderid,orderdate ,amount,customerid )
values(5001,'2021-04-07',550,2435),
(5003,'2022-05-02',1500,2575),
(5008,'2023-12-17',550,2345),
(5002,'2020-05-20',1500,3747),
(5023,'2024-09-27',1500,4004),
(5053,'2022-12-22',1500,1006)

select * from orders_table


create table Customer_table
(
Salesmanid int foreign key references Salesman_table(Salesmanid),
Customerid int,
CustomerName varchar(20),
PurchaseAmount int
)

insert into Customer_table
(Salesmanid ,Customerid ,CustomerName ,PurchaseAmount)
values(101,2345,'Andrew',550),
(102,1575,'Lucky',4500),
(103,2345,'Andrew',4000),
(104,3747,'Remon',2700),
(105,4004,'Julia',4545)

select * from Customer_table

--Make an inner join on ‘Customer’ and ‘Orders’ tables on the ‘customer_id’ column.
select *
from orders_table as ordt
inner join Customer_table as cst
on ordt.Customerid=cst.Customerid

--.Make left and right joins on ‘Customer’ and ‘Orders’ tables on the ‘customer_id’ column
select *
from orders_table as ordt
left join Customer_table as cst
on ordt.Customerid=cst.Customerid

select *
from orders_table as ordt
right join Customer_table as cst
on ordt.Customerid=cst.Customerid

--Make a full outer join on ‘Customer’ and ‘Orders’ table on the ‘customer_id’ column

select *
from orders_table as ordt
full join Customer_table as cst
on ordt.Customerid=cst.Customerid

--Update the ‘Orders’ table and set the amount to be 100 where ‘customer_id’ is 3

update ordt
set Amount=100
from orders_table as ordt
where Customerid=1006

select * from orders
