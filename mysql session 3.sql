create schema employee;
use employee;

create table employee_sales(

sale_id int auto_increment primary key,
employee_name varchar(50),
department varchar(50),
product varchar(50),
region varchar(50),
sale_amount int,
sale_date date
);

describe employee_sales;

insert into employee_sales (employee_name, department , product, region , sale_amount , sale_date)
values ('Rohan', 'Electronics', 'laptop', 'Mumbai', 55000, '2025-01-01');

insert into employee_sales (employee_name, department , product, region , sale_amount , sale_date)
values ('Anjali', 'Furniture','chair','Pune',12000,'2025-03-01'),
('karan','electronics','mobile','delhi',25000,'2025-01-02'),
('neha','stationery','notebook','mubai', 3000,'2025-01-03');

select * from employee_sales;

INSERT INTO employee_sales
(employee_name, department, product, region, sale_amount, sale_date)
VALUES
('Anjali', 'Furniture', 'chair', 'Pune', 12000, '2025-03-01'),
('karan', 'electronics', 'mobile', 'delhi', 25000, '2025-01-02'),
('neha', 'stationery', 'notebook', 'mumbai', 3000, '2025-01-03');

select * from employee_sales;
select sale_id , employee_name from employee_sales;
select department , product from employee_sales;
describe employee_sales;
select  employee_name as name , region, sale_amount, sale_date from employee_sales;

--filters--

select * from employee_sales;
select * from employee_sales where region='mumbai';
select * from employee_sales where sale_amount='55000';
select * from employee_sales where department='furniture';
select * from employee_sales;
select * from employee_sales where product='notebook';
select * from employee_sales where sale_amount>20000;
-- all department which is not stationery. 
select * from employee_sales where department!='stationery';

select * from employee_sales where sale_amount>=10000 and sale_amount<=30000;

select * from employee_sales where sale_date='2025-01-02';


select * from employee_sales where department='electronics' and sale_amount>30000;

select * from employee_sales where region='mumbai' or region ='delhi';

select * from employee_sales where department='electronics' and region ='mumbai' or region ='delhi';

select * from employee_sales where department='furniture' and region ='pune'; 


select * from employee_sales where region !='pune';


-- wildcards:- 
select * from employee_sales; 

select * from employee_sales where employee_name like 'a%';
select * from employee_sales where employee_name like '%an';
select * from employee_sales where employee_name like '__oh_';
select * from employee_sales where product  like '%top%';
select * from employee_sales where employee_name like '%n';

-- 5 charachter wala name.
select * from employee_sales where employee_name like '_____';

-- product name starts with lap
select * from employee_sales where product like 'lap%';

-- distincts:-
select * from employee_sales; 

select distinct department from  employee_sales;
select distinct department , region from employee_sales;
select distinct product from employee_sales;
select distinct employee_name , department, region from employee_sales;
select distinct product from employee_sales;
select distinct region , sale_amount from employee_sales;


-- sorting :-
 select * from employee_sales; 
 -- ascendind nd descending order
 select * from employee_sales order by sale_amount asc;
 select * from employee_sales order by sale_amount desc;
 -- latest wise - newest
 select * from employee_sales order by sale_date desc;
 -- oldest 
 select * from employee_sales order by sale_date asc;
 -- sort alphabetically
 select * from employee_sales order by employee_name ;
 select * from employee_sales order by employee_name desc;
 
 -- multi level sorting
 select * from employee_sales order by department asc , sale_amount asc;
 select * from employee_sales order by department asc , sale_amount desc;
 select * from employee_sales order by department desc , sale_amount asc;
 
 
 -- limit 
  select * from employee_sales; 
  -- 1st 3 records
   select * from employee_sales limit 3;
   -- top 2 highest sales 
    select * from employee_sales order by sale_amount desc limit 2;
     select * from employee_sales order by sale_date limit 3;
     
     -- show records from 2 to 4
      select * from employee_sales limit 1,4;
      
      -- show records from 3 to 6( means record no2 ko chhod k 6 tk dikhaa do)
       select * from employee_sales limit 2,6;
       
select * from employee_sales;
       
       
       -- alter 
       alter table employee_sales add column payment_mode  varchar(50) ;
       alter table employee_sales add column paymentmode varchar(30) not null;
       select * from employee_sales
       
       alter TABLE employee_sales ADD  discount int;
       alter table employee_sales ADD  remarks VARCHAR(50);

       
       alter table employee_sales add column email varchar(30) after employee_name;
       
       select * from employee_sales;
       
       -- change of data type of sale amount to decimal
       alter table employee_sales modify sale_amount decimal;
       
       alter table employee_sales modify employee_name varchar(100);
       
       alter table employee_sales modify department varchar(30) not null;
 select * from employee_sales;
 describe employee_sales;
 
 alter table employee_sales drop column remarks;
 alter table employee_sales drop column payment_mode;
 
 alter table employee_sales rename paymentmode payment_mode;
 
 -- update (works at row level)
 update employee_sales
 set sale_amount=45000
 where sale_id=3;
 select * from employee_sales;
 
 update employee_sales set region="bengalore" where sale_id=2;
 update employee_sales set region="gurgoan" where employee_name="karan";
 
 update employee_sales
 set sale_amount=60000
 set region="gurgoan"
 where sale_id=5;
 
 
 

       


       
       
	
 
 
 
 
 


--


