show databases;    -- list of all databases
create database Bankingdb;   -- to create database
create database if not exists Bankingdb;
use bankingdb;
create table customers(Customerid int, Firstname varchar(50) ,  Lastname varchar(50), email varchar(100), phone varchar(50));
select* from customers;
describe customers;
desc customers;
alter table customers add column AccountCreationDate date;
desc customers;