set ansi_nulls on
go

set quoted_identifier on
go
--drop table [dim].[Department]
create table [dim].[Department](
	[DepartmentID]			  bigint identity(1,1) primary key,
	[DepartmentCode]		  nvarchar(10)		null,
	[DepartmentName]		  nvarchar(255)		null,
	[LoadDate]				  datetime			default getdate()
) on [PRIMARY]
go

create unique index idx_department_unique_departmentid 
on [dim].[Department] ([DepartmentID])


