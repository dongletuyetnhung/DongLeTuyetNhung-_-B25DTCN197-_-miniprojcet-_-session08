create database MODULE;
use MODULE;

create table category(
category_id int auto_increment primary key,
category_name varchar(100) not null,
description varchar(255)
);

create table book (
book_id int auto_increment primary key,
title varchar(150) not null,
status int check ( status >= 0 and status <=1 ) default 1,
publish_date date,
price decimal(15,2),
category_id int,
foreign key (category_id) references category (category_id)
);

create table bookOrder (
order_id int auto_increment primary key,
customer_name varchar(100) not null,
book_id int,
order_date date default (current_date),
delivery_date date,
foreign key (book_id) references book (book_id)

);

alter table book
add author_name varchar (100) not null;

alter table bookOrder
modify customer_name varchar (200);

alter table bookOrder
add constraint delivery_date check (delivery_date >= order_date);

insert into category (category_name, description)
values
(1, 'IT & Tech', 'sách lập trình'),
(2, 'Business', 'sách kinh doanh'),
(3, 'Novel', 'tiểu thuyết');

insert into book ( title, status, publish_date, price, category_id, author_name)
values
(1, 'Clean Code', 1, '2020-05-10', 500000, 1, 'Robert C. Martin'),
(2, 'Đắc Nhân Tâm', 0, '2018-08-20', 150000, 2, 'Dale Carnegie'),
(3, 'JavaScript Nâng cao', 1, '2023-01-15', 350000, 1, 'Kyle Simpson'),
(4, 'Nhà Giả Kim', 0, '2015-11-25', 120000, 3, 'Paulo Coelho');

insert into bookOrder(customer_name, book_id, order_date, delivery_date)
values
(101, 'Nguyen Hai Nam', 1, '2025-01-10', '2025-01-15'),
(102, 'Tran Bao Ngoc', 3, '2025-02-05', '2025-02-10'),
(103, 'Le Hoang Yen', 4, '2025-03-12', NULL);

update book 
set price = price + 50000
where category_id = 1;

update bookOrder
set delivery_date = '2025-12-31'
where delivery_date is null;

delete from bookOrder
where order_date < '2025-02-01';

select title , author_name, status ,
case
	when status = 1 then 'còn hàng'
    else 'hết hàng'
    end as status_name
    from book;
    
    select *, year(now) - year(publish_date) book_age
    from book;
    
    select title, price, category_name from book b
    inner join category c on c.category_id = b.category_id
    group by category_id;

