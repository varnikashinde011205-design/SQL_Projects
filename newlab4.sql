show databases;   
create database Bankingdb; 
use bankingdb;
select accountid, accounttype, balance from accounts;
select transactionid, transactiontype, ammount from transactionss;
select * from accounts where accounttype = "savings";
select * from accounts where balance > 25000;
select * from accounts where balance between 25000 and 40000;
select * from customers where Customerid in (101,103,106,121,143) ;
select * from customers where firstname like "R%";

select * from accounts ;
select* from accounts where balance < 15000;
select*from transactions where amount between 1000 and 10000;

select * from customers where Customerid in (104,105);




select*from customers order by firstName Asc;   -- ascending order
select * from customers order by firstName asc, dateofbirth asc; 
select*from accounts order by balance desc;
select distinct accounttype from accounts;
select*from accounts order by balance desc limit 3;
select * from transactions limit 5 offset 2;

select * from customers order by lastname;
select * from transactions order by amount desc limit 5;
SELECT DISTINCT transactiontype from transactions;
select * from transactions limit 4 offset 3;

select * from customers where phone is null;
select * from customers where email is not null;
select * from customers where email is null;
select * from accounts where balance is not null;

select accountid, balance, case when balance >= 40000 then "premium account" when balance >=25000 then "standard account" else "basic account" end as "account status" from accounts;
select transactionid, transactiontype, amount, case when balance >= 40000 then "high transaction" when balance >=25000 then "medium transaction" else "low transaction" end as "transaction status" from transactions;
