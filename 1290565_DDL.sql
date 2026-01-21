
--ddl(data defination language)


create database mynameA

create table district
  (
    id int identity(10,10) not null primary key,
	disName nvarchar(50) not null
  )

 
  go
  create table thana  
  (
   id int identity(20,25) not null primary key ,
   thaName nvarchar(60) not null ,
   disId int foreign key references district(id) not null
   )
  
   go

   create table gender 
   (
     id int identity(100,100) not null primary key ,
	 gen nvarchar(10) not null 
   )

  

   go

   create table demographic 
   (
      id int identity(40,45) not null primary key ,
	  personName nvarchar(400) not null ,
      thaId int foreign key references thana(id) not null,
	  genId int foreign key references gender(id) not null
	)

	go

	create table peopleHouse 
	(
	  id int identity (200,200) not null primary key ,
	  degrapId int foreign key references demographic(id) not null,
	  houseno nvarchar(25)
	)
	

	alter table peopleHouse add mycolumn varchar(50) not null default 'hi'






















