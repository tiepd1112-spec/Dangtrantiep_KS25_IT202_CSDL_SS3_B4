create table orders (
    orderid int primary key auto_increment,
    customername varchar(100),
    orderdate datetime,
    totalamount decimal(18, 2),
    status varchar(20), -- 'completed', 'canceled', 'pending'
    isdeleted tinyint(1) default 0
) engine=innodb default charset=utf8mb4;

insert into orders (customername, orderdate, totalamount, status) values
('nguyễn văn a', '2023-01-10', 500000, 'completed'),
('khách hàng vãng lai', '2023-02-15', 1200000, 'canceled'),
('trần thị b', '2023-05-20', 300000, 'canceled'),
('lê văn c', '2024-01-05', 850000, 'completed');

update orders
set isdeleted = 1
where status = 'canceled';

select *from orders
where isdeleted = 0
  and status = 'completed';

select *from orders
where status = 'canceled';