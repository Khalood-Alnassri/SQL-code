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
)

---------------------------------------------------------------------------------------------------------------------------------
--Department table

create table Department
(
Dep_num int primary key IDENTITY (1, 1),
Dep_name nvarchar (30) not null, 
manage_Ssn int,
foreign key (manage_Ssn) REFERENCES Employees (SSN),
)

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
foreign key (DN) REFERENCES Department (Dep_num),
)

---------------------------------------------------------------------------------------------------------------------------------
--Dependent table

create table Dependent
(
emp_ssn int,
foreign key (emp_ssn) REFERENCES Employees (SSN),
Depn_name nvarchar (20),
Gender bit DEFAULT 0,
Bdate date,
primary key (emp_ssn , Depn_name)
)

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
)
 
--------------------------------------------------------------------------------------------------------------------------------
--add FK of department in employee table

alter table Employees
  add Dnum int foreign key REFERENCES Department (Dep_num)

