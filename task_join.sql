create database joins ; 
use joins ;
alter table movies add primary key(id);
alter table movie_ratings add foreign key(movie_id) references movies(id);
alter table movie_credits add foreign key(movie_id) references movies(id);
-----------------------
## 1
select m_r.movie_id from movie_ratings m_r
left join movies m on m.id = m_r.movie_id ;  
--------------------------------------------------------
## 2
select m.title , m_r.rating from movies m 
join movie_ratings m_r  on m.id = m_r.movie_id ; 
--------------------------------------------------------
## 3
select distinct m.title , m.budget from movies m 
join movie_ratings m_r on m.id = m_r.movie_id ; 
--------------------------------------------------------
## 4
select m.* from movies m 
join movie_credits m_c on m.id = m_c.movie_id ; 
--------------------------------------------------------
## 5
select m.title , m_r.rating from movies m
left join movie_ratings m_r on m.id = m_r.movie_id ; 
--------------------------------------------------------
## 6
select m.title from movies m 
left join movie_ratings m_r on m.id = m_r.movie_id 
where m_r.movie_id is null ; 
--------------------------------------------------------
## 7
select m.title , avg(m_r.rating) from movies m 
left join movie_ratings m_r on m.id = m_r.movie_id 
group by m.title , m.id ; 
--------------------------------------------------------
## 8
select m.id , m_r.movie_id from movies m 
left join movie_ratings m_r on m.id = m_r.movie_id 
union all
select m.id , m_r.movie_id from movies m 
right join movie_ratings m_r on m.id = m_r.movie_id 
where m.id is null ;
--------------------------------------------------------
## 9 
select m.id , m_r.movie_id from movies m 
left join movie_ratings m_r on m.id = m_r.movie_id 
where m_r.movie_id is null 
union 
select m.id , m_r.movie_id from movies m 
right join movie_ratings m_r on m.id = m_r.movie_id 
where m.id is null ;
--------------------------------------------------------
## 10
select m.id from movies m 
left join movie_ratings m_r on m.id = m_r.movie_id 
union 
select m_r.movie_id from movies m
right join movie_ratings m_r on m.id = m_r.movie_id ;
--------------------------------------------------------
## 11
select distinct m.id from movies m 
left join movie_ratings m_r on m.id = m_r.movie_id 
union all
select m_r.movie_id from movies m
right join movie_ratings m_r on m.id = m_r.movie_id ;
--------------------------------------------------------
## 12
select m.title from movies m
left join movie_ratings m_r on m.id = m_r.movie_id 
group by m.title ,m.id
union all 
select m_r.user_id from movies m
right join movie_ratings m_r on m.id = m_r.movie_id ;
--------------------------------------------------------
## 13
select m.title , count(distinct m_r.user_id) from movies m 
join movie_ratings m_r on m.id = m_r.movie_id 
group by m.title , m.id
having count(distinct m_r.user_id) > 10 ;
-----------------------------------------------------------
## 14
select m.title , avg(m_r.rating) from movies m 
join movie_ratings m_r on m.id = m_r.movie_id 
join movie_ratings m_r2 on m_r.movie_id = m_r.movie_id 
group by m.title , m.id
having avg(m_r.rating) > avg(m_r2.rating);
-----------------------------------------------------------
## 15 
select m.title from movies m 
join movie_credits m_c on m.id = m_c.movie_id
left join movie_ratings m_r on m.id = m_r.movie_id
where m_r.movie_id is null ; 
