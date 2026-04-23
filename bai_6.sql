create table products (
	productId int primary key auto_increment,
    productName varchar(30) not null,
    size char(1),
    price decimal(15,0) check(price > 0);
);

insert into products ([productId, productName, size, price)
value ('P01', 'Áo sơ mi trắng', 'L', '25000'),
		('P02', 'Quần Jean xanh', 'M', 450000),
		('P03', 'Áo thun Basic', 'XL', 150000),
		('P04', 'Áo hoodie', NULL, -200000),
        ('P05', 'Áo polo đen', 'M', 320000),
		('P06', 'Quần short kaki', 'L', 280000),
		('P07', 'Áo khoác denim', 'XL', 550000),
		('P08', 'Áo sweater xám', 'S', 300000),
		('P09', 'Quần jogger thể thao', 'M', 400000);
        
update products 
set price = 400000
where productId = 'P02';

update products
set price = price * 1.1;

delete from products 
where productId = 'P03';
delete from products 
where size is null and price < 0;

select * from products;
select productName,size from products;
select * from products 
where productPrice > 300000;