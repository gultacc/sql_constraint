create database schooldb;
use schooldb;

create table students(
Id int primary key identity(1,1),
fullname nvarchar(100) not null  ,
age int check ( age>6 and age<20),
email varchar(20) unique,
score int default(0) check (score>0 and score<100)
);

insert into students values 
('Eldar Huseyinov ', 11 , 'eldar@mail.ru' ,92 );

select *from students

alter table students 
add  phone_number int ;

insert into students values 
('Heyder Hesenov', 18 , 'heyder@mail.ru', 68, 577)

delete from students where age<10; 

update students set email= 'nicatm@mail.ru' where score=90  ;

alter table students 
add constraint schooldb_students_score
check (score%5=0);



select*from students


create table topstudents
(
Id int primary key identity (1 ,1 ),
Fullname nvarchar (100) not null ,
score int check(score > 50)

);

insert into topstudents (fullname , score ) 
select  fullname , score 
from students 
where score > 50 ;

select * from topstudents