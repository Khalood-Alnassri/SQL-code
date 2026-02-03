create database Company

use Company

---------------------------------------------------------------------------------------------------------------------------------
--Employees table

create table Employees
(
SSN int primary key IDENTITY (1, 1),
Fname nvarchar (20) not  null,
Lname nvarchar (20) ,
Gender bit DEFAULT 0,
Bdate date,
Super_ssn int,
foreign key (Super_ssn) REFERENCES Employees (SSN)
);

---------------------------------------------------------------------------------------------------------------------------------
--Department table

create table Department
(
Dep_num int primary key IDENTITY (1, 1),
Dep_name nvarchar (30) not null, 
manage_Ssn int,
foreign key (manage_Ssn) REFERENCES Employees (SSN)
);

---------------------------------------------------------------------------------------------------------------------------------
--Department locations

create table Locations
(
depnum int,
foreign key (depnum) REFERENCES Department (Dep_num),
location nvarchar (20),
primary key (depnum , location)
)

--------------------------------------------------------------------------------------------------------------------------------
--project table

create table Project 
(
Pnum int primary key IDENTITY (1, 1) not null,
Pname nvarchar (50),
City nvarchar (50),
loc nvarchar (20),
DN int,
foreign key (DN) REFERENCES Department (Dep_num)
);

---------------------------------------------------------------------------------------------------------------------------------
--Dependent table

create table Dependents
(
emp_ssn int,
foreign key (emp_ssn) REFERENCES Employees (SSN),
Depn_name nvarchar (20),
Gender bit DEFAULT 0,
Bdate date,
primary key (emp_ssn , Depn_name)
);

--------------------------------------------------------------------------------------------------------------------------------
-- Emp_project table

create table Emp_project
(
Ssn int,
foreign key (Ssn) REFERENCES Employees (SSN),
Ponum int,
foreign key (Ponum) REFERENCES Project (Pnum),
Hours DECIMAL,
primary key (Ssn, Ponum)
);
 
--------------------------------------------------------------------------------------------------------------------------------
--add FK of department in employee table

alter table Employees
  add Dnum int foreign key REFERENCES Department (Dep_num)

  --insert data in Employees table

  insert into Employees (Fname, Lname, Gender, Bdate, Super_ssn)
     values( 'Sara', 'Ahmed', 0, '11-03-1998', null),
	       ( 'Said', 'Bader', 1, '04-01-2004', null),
		   ( 'Arwa', 'Ali', 0, '12-05-1992', null);

-- insert superviser

UPDATE Employees
SET Super_ssn = 24
WHERE Fname = 'Said';

--delete all data in Employees table

DELETE FROM Employees;

--add HireDate in Department table

alter table Department 
   add HireDate date;

--insert data in Department table 

insert into Department ( Dep_name, manage_Ssn, HireDate)
     values( 'IT', 24, '2018-04-02'),
	       ('HR', 26, '2013-03-28'),
		   ('Software', 25, '2000-08-13');

--delete all data in department table

DELETE FROM Department;

-- insert data in locations table

insert into Locations ( depnum, location)
      values( 4, 'Muscat'),
	        ( 4, 'Nazwa'),
			( 5, 'Sohar'),
			( 6, 'Muscat');

--insert data in project table

insert into Project (Pname, City, loc, DN)
      values( 'C#', 'Sohar', 'Muscat', 14),
	        ( 'project2', 'sur', 'sohar', 16);

--insert data in Dependent table 

insert into Dependent ( emp_ssn, Depn_name, Gender, Bdate)
      values(24, 'Noor', 0, '2001-03-11' ),
	        (25, 'Bader', 1, '2003-09-17'),
			(26, 'Hoor', 0, '2017-02-22');

--insert data in Emp_project table

insert into Emp_project (Ssn, Ponum, Hours)
      values(24, 1, 2),
	        (25, 2, 9),
			(26, 1, 32);


select * from Employees

select * from Department

select * from Locations

select * from Project

select * from Dependent

select * from Emp_project

