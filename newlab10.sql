-- lab10

create view high_balance_accounts as select accountid, accounttype, balance, customerid from accounts where balance>30000;
select*from high_balance_accounts;
create or replace view high_balance_accounts as select a.Accountid, a.accounttype, a.balance, a.customerid, t.transactionid, t.transactiontype, t.amount, t.transactiondate from accounts a inner join transactions t on a.Accountid=t.Accountid where balance>30000;
select*from high_balance_accounts order by balance desc;
select accountid, accounttype, balance, customerid, transactionid, transactiontype,amount, transactiondate from high_balance_accounts order by balance desc;

select* from transactionss;