-- Tiêu chí	   				Hard Delete		Soft Delete
-- Dung lượng lưu trữ		Giảm đáng kể	Không giảm
-- Tốc độ truy vấn			Nhanh			Chậm hơn	
-- Lưu trữ lịch sử			Không			Có
-- Khả năng khôi phục		Không			Có
-- Đáp ứng kiểm toán		Không			Có

-- Chọn soft delete 

create database order_mana;
use order_mana;

create table orders (
    orderid int primary key auto_increment,
    customername varchar(100),
    orderdate datetime,
    totalamount decimal(18,2),
    status varchar(20),
    isdeleted tinyint(1) default 0
);

insert into orders (customername, orderdate, totalamount, status) values
('nguyen van a', '2023-01-10', 500000, 'completed'),
('khach hang vang lai', '2023-02-15', 1200000, 'canceled'),
('tran thi b', '2023-05-20', 300000, 'canceled'),
('le van c', '2024-01-05', 850000, 'completed');

update orders
set isdeleted = 1
where status = 'canceled';

select * from orders
where isdeleted = 0;

select * from orders
where status = 'canceled';