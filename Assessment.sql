create database books;

use books;

-- Q1. Creating the Table (Constraints)

create table book(
book_id int primary key auto_increment,
title varchar(100) not null,
isbn varchar(20) unique ,
price decimal(8,2),
published_date date,
in_shock int);

select * from book;

-- Q2. Inserting Data

insert into book(title,isbn,price,published_date,in_shock) values
('Maths Book','ISBN01',230.00,'2026-05-01',10),
('Science Book','ISBN02',200.00,'2026-06-05',05),
('Social Book','ISBN03',250.00,'2026-01-01',08),
('English Book','ISBN04',300.00,'2026-02-20',10),
('Tamil Book','ISBN05',350.00,'2026-03-01',20);

-- Q3. Renaming a Column

alter table book rename column title to book_title;

-- Q4. Changing a Column's Data Type
 alter table book change column price price float;
 
 -- Q5. Adding a New Column with a Constraint
 
 alter table book add column author_name varchar(50) default 'unknown';
 
 -- Q6. Updating Existing Data
 SET SQL_SAFE_UPDATES = 0;
update book set price = price * 0.90 where published_date>'2026-01-01';
SET SQL_SAFE_UPDATES = 1;

-- Q7. Deleting Specific Records
SET SQL_SAFE_UPDATES = 0;
delete from Book where in_shock = 5;
SET SQL_SAFE_UPDATES = 1;

-- Q8. Reset Auto Increment
alter table Book
auto_increment = 101;
-- Q9. Conditional SELECT

select book_title, price, published_date
from Book
where  price > 200
order by price desc;

-- Q10. Working with a Second Table 

create table  Members (
    member_id int primary key auto_increment,
    member_name varchar(100) not null,
    join_date DATE NOT NULL 
);



  