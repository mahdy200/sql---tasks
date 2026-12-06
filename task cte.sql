create database companys ;
use companys ;
--------------------------
# Q 1
# 1
select c.company_name , avg(i.price) as average_price  from company c
join items i on c.company_id = i.company_id 
group by c.company_name ;
--------------------------
# 2
select c.company_name , avg(i.price) as average_price  from company c
join items i on c.company_id = i.company_id 
group by c.company_name having avg(i.price) > (select avg(price) from items ) ; 
--------------------------
# 3 
select * from items 
where price  > (select avg(price) from items ) ;
--------------------------
# 4
select e.emp_id , e.emp_fname , e.emp_lname , d.dept_code from employees e
join departments d on d.dept_code = e.emp_dept 
where d.dept_budget > (select avg(dept_budget) from departments) ;  
--------------------------
# 5
select d.dept_code , d.dept_name from departments d
join employees e on d.dept_code = e.emp_dept
group by d.dept_code , d.dept_name having count(e.emp_id) > 
(select count(emp_id) from employees) /
(select count(*) from departments);
--------------------------
# 6
select * from items i
where price < (select avg(price) from items 
where company_id = i.company_id) ;
--------------------------
# 7
select d.dept_code , d.dept_name , count(e.emp_id) as count_employees from departments d
join employees e on d.dept_code = e.emp_dept 
group by d.dept_code , d.dept_name having count_employees = 1;
--------------------------
# 8
select c.company_name , avg(i.price) as average_price from company c 
join items i on c.company_id = i.company_id 
group by c.company_name order by average_price limit 1 ;
--------------------------
# 9
select e.*  from employees e
join departments d on e.emp_dept = d.dept_code 
where d.dept_budget < (select avg(dept_budget) from departments) ;
--------------------------------------------------------------------
--------------------------------------------------------------------
# Q 2
# 1
with average_price as 
(select avg(price) as avg_price from items )
select * from items
where price > (select avg_price from average_price );
--------------------------
# 2
with comp_items as 
(select c.company_name , count(i.item_id)as count_items
from company c join items i on c.company_id = i.company_id 
group by c.company_name )
select * from comp_items ; 
--------------------------
# 3
with avg_company as 
(select c.company_name , avg(i.price) as avg_price from company c 
join items i on i.company_id = c.company_id group by c.company_name )
select * from avg_company  where avg_price > 2000; 
--------------------------
# 4
with emp_dept as
(select concat(e.emp_fname , e.emp_lname) as full_name , d.dept_name from employees e
join departments d on e.emp_dept = d.dept_code )
select * from emp_dept ;
--------------------------
# 5 
with dept_budgets as
(select dept_name , dept_budget from departments )
select * from dept_budgets 
where dept_budget > (select avg(dept_budget) from departments);
--------------------------
# 6 
with emp_dept as 
(select count(e.emp_id) , d.dept_name from employees e 
join departments d on d.dept_code = e.emp_dept 
group by d.dept_name having count(e.emp_id) > 1 )
select * from emp_dept ;
--------------------------
# 7 
with avg_item_price as
(select c.company_name, avg(i.price) as avg_price from items i 
join company c on c.company_id = i.company_id 
group by c.company_name having avg_price < (select avg(price) from items))
select * from avg_item_price ; 



