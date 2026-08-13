create table prod (pr_id int primary key, pn varchar(100), qty int, price int);
create table ords(o_id int primary key, odate date, p_id int, payment varchar(20));
insert into prod values (1,"AC",4,60000),(2,"FAN",5,5000),(5,"LAPTOP",10,70000),(4,"TV",4,65000),(3,"FRIDGE",2,30000);
insert into ords values (101,"2026-4-23",2,"cash"),(104,"2026-2-20",9,"online"),(103,"2026-1-21",5,"cash"),(108,"2025-9-23",4,"online"),(102,"2026-6-3",6,"online"),(105,"2026-1-31",7,"card"),(109,"2026-4-3",1,"card");
insert into ords values(106,"2027-4-19",2,"Cash");
select p.pr_id, p.pn, p.qty, p.price, o.o_id, o.odate,o.payment from prod p inner join ords o on p.pr_id=o.p_id;


-- self join
create table manager (e_id int, nm varchar(20),m_id int);
insert into manager values(1,"tejas",null),(2,"priya",1),(3,"gauri",1),(5,"heramb",2);
select*from manager;
select e.nm as employee,m.nm as manager from manager e join manager m on e.m_id= m.e_id;

-- cross join
create table sz(size varchar(10));
create table clr(color varchar(20));
insert into sz values("S"),("M"),("L"),("XL"),("XXL");
insert into clr values("blue"),("red"),("green"),("black");
select* from sz;
select * from clr;
select s.size, c.color from sz s cross join clr c;

