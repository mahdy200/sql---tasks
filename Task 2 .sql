create database students ;
use students ; 
select * from  students_grades ; 
--------------------------------------------
# A- Basic Questions:

select count(*) from students_grades ;
--------------------------------------
select avg(grade) from students_grades ; 
--------------------------------------
select max(grade) from students_grades ; 
--------------------------------------
select min(grade) from students_grades ; 
--------------------------------------
select count(distinct StudentID) from students_grades ;
--------------------------------------
select CourseID , avg(grade) from students_grades 
group by CourseID ; 
--------------------------------------
select Department , count(*) from students_grades 
group by Department ; 
--------------------------------------
select courseID , max(grade) from students_grades 
group by courseID ;
--------------------------------------
select Department , min(grade) from students_grades 
group by Department ;
--------------------------------------
select studentID , count(CourseID) from students_grades
group by studentID ; 
--------------------------------------
#B- Intermediate Questions:

select courseID , avg(grade) from students_grades 
group by courseID 
having avg(grade) > 75 ;  
--------------------------------------
select studentID , count(courseID) from students_grades 
group by studentID
having count(courseID) > 3 ;
--------------------------------------
select Department , avg(grade) from students_grades 
group by Department 
having avg(grade) < 65 ; 
--------------------------------------
select studentID , max(grade) from students_grades 
group by studentID 
having max(grade) = 100 ;
--------------------------------------
select courseID , count(*) from students_grades 
group by courseID 
having count(*) >= 20 ;
--------------------------------------
# C- Advanced Questions:

select studentID , count(courseID) , avg(grade) from students_grades
group by studentID 
having avg(grade) > 80 and count(courseID) >= 4 ;
-----------------------------------------
select Department , max(grade) , avg(grade) from students_grades 
group by Department 
having max(grade) >= avg(grade) * 2 ;
-----------------------------------------
select courseID , avg(grade) from students_grades 
group by courseID 
having avg(grade) > 69.4200 ;
-----------------------------------------
select studentID , min(grade)  from students_grades 
group by studentID 
having min(grade) > 70 ;
-----------------------------------------



