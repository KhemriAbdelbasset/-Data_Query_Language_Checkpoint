create table employee (
		Num_E int primary key,
		Name varchar (255),
		position varchar (255),
		salary decimal (10,2),

		)

create table department (
		Num_S int primary key,
		label varchar(255),
		manager_name varchar(255),
		)

create table project (
		num_p int primary key,
		title varchar(255),
		startDate date,
		endDate date, 
		)


create table employee_project (
    Employee_num_e INT,
    Project_num_p INT,
    Role VARCHAR(255),
    PRIMARY KEY (Employee_Num_E, Project_Num_P), -- composite key
    FOREIGN KEY (Employee_Num_E) REFERENCES Employee(Num_E),
    FOREIGN KEY (Project_Num_P) REFERENCES Project(Num_P)
);





alter table employee add department_num_s int;

ALTER TABLE Employee
ADD CONSTRAINT fk_employee_department
FOREIGN KEY (Department_Num_S)
REFERENCES Department(Num_S);

ALTER TABLE Project ADD Department_Num_S INT;

ALTER TABLE Project
ADD CONSTRAINT fk_project_department
FOREIGN KEY (Department_Num_S)
REFERENCES Department(Num_S);




insert into department (Num_S, label, manager_name ) 
values ( 1, 'IT', 'Alice Johnson'),
	   (2, 'HR', 'Bob Smith'),
	   (3, 'Marketing', 'Clara Benett');


insert into employee ( Num_E, Name, position, salary, department_num_S)
values (101, 'John Doe', 'Developer', 60000.00, 1),
( 102, 'Jane Smith','Analyst', 55000.00, 2),
(103,'Mike Brown', 'Designer', 50000.00, 3),
(104, 'Sarah Johnson', 'Data Scientist', 70000.00, 1),
( 105, 'Emma Wilson', 'HR Specialist',52000.00,  2);

insert into project (num_p, title, startDate,endDate, department_num_s )
values ( 201, 'Website Redesign', '2024-01-15', '2024-06-30', 1),
( 202, 'Employee Onboarding', '2024-03-01', '2024-09-01', 2),
( 203, 'Market Research', '2024-02-01', '2024-07-31',3),
(204, 'IT Infrastructure Setup', '2024-04-01', '2024-12-31',1);


insert into employee_project (Employee_num_e, Project_num_p,Role)
values ( 101, 201, 'Frontend Developer'),
(104, 201,  'Backend Developer'),
(102, 202, 'Trainer'),
(105, 202, 'Coordinator'),
(103, 203, 'Research Lead'),
(101, 204,'Network Specialist');


update employee_project set Role = 'Full Stack Developer' where Employee_num_e = 101;
update employee_project set role = 'Trainer' where Employee_num_e= 102;

delete from employee_project where Employee_num_e= 103;
delete from employee where Num_E = 103;




----------------1




select employee.Name as Employee_Name, count(Project_num_p) as number_of_projects
from employee_project em
join employee on em.Employee_num_e = employee.Num_E
group by employee.Name, em.Employee_num_e
having COUNT(Project_num_p) > 1 
order by number_of_projects desc;



-------2


select pr.title as project_title,department.Num_S as dept_id, department.label as label, department.manager_name as manager_name
from project pr
join department on pr.Department_Num_S = department.Num_S
group by pr.title, department.Num_S, label, manager_name
order by pr.title desc;





--------3

select employee.Name as employeeName, employee_project.Role as Employee_Role, project.title as project
from project, employee
join employee_project on employee.Num_E =employee_project.Employee_num_e 
where project.title= 'Website Redesign'
group by employee_project.Role, employee.Name, project.title
order by employee.Name;




-------4


select top 1 count(d.Num_S) as number_of_employees, d.Num_S as deptID,d.label as label, d.manager_name as managers_name
from employee emp , department d
join employee on d.Num_S = employee.department_num_s
group by d.Num_S,d.manager_name, label
order by d.Num_S desc;





--------5

select e.Name, e.salary as salary, e.position as position,d.label
from employee e
left join department d on e.department_num_s=d.Num_S
where e.salary > 60000
group by e.Name,e.salary,d.label,e.position
order by e.Name desc;




--------6



select count(Employee_num_e) as numberOfEmployes, pr1.title as project_title
from project pr1
left join employee_project emp1 on emp1.Project_num_p= pr1.num_p
group by pr1.title
order by count(Employee_num_e) desc;






------7

select e1.Name, pr2.title, ep1.Role 
from employee e1
join employee_project ep1 on ep1.Employee_num_e = e1.num_e
join project pr2 on ep1.Project_num_p = pr2.Num_P;






----------8




select d2.label as department, sum(ep.salary) as total_expenditure , d2.manager_name
from department d2
join employee ep on ep.department_num_s = d2.Num_S
group by d2.label, d2.manager_name
order by SUM(ep.salary) desc;
