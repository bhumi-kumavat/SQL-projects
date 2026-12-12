#1 display all employees in desc order of their salary
select f_name,l_name,salary from  emp
order by salary desc;

select * from emp
order by salary desc;

#2 display emp_id,full name & salary of employees who joined in 2024
select emp_id,concat(f_name," ",l_name) as full_name,salary,hire_date from emp;

#3 list names of all departments in location
select dep_name,street from dep d
inner join locations l 
on d.l_id=l.l_id;

#4 display full name of employees whose first or last name contains a
select concat(f_name," ", l_name) as full_name from emp
where f_name like "A%" or l_name like "%a"; 

#5 find departments with most employes
select dep_name,count(*) from emp e
inner join dep d
on e.dep_id=d.dep_id
group by dep_name;

#6 display dep_id & count of employees (count>5) in desc order
select dep_id,count(*) from emp

group by dep_id
having count(3)
order by dep_id desc;

#7 find departments whose employees earn higher salary than dep_id=203.
select dep_id,f_name from emp 
where salary>(select max(salary) from emp where dep_id=203);

#8list departments where country is india&city starts with 'a' or 'g'
select dep_name,country,city from dep d
inner join locations l 
on d.l_id=l.l_id
where country="india" and  city like "A%" or "G%";

#9 display full name,ph no.,job title for dept=admin
select concat(f_name," ",l_name) as full_name ,ph_no,job_title,dep_id from emp e 
inner join dep d 
on e.dep_id=d.dep_id
inner join jobs j
on d.job_id=j.d;

#10 get full details with employees,job & job history 
select  * ,job,job_history from emp e
inner join job_history j
on e.job_id=j.job_id;













































