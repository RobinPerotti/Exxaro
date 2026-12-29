set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[Types](
	[TypeID]		bigint identity(1,1) primary key,
	[TypeCode]		nvarchar(4)		not null,
	[Type]			nvarchar(50)	not null,
	[Abbreviation]	nvarchar(10)	not null,
	[LoadDate]		datetime		default getdate(),
) on [PRIMARY]
go

create unique index idx_types_unique_typeid 
on [dim].[Types] ([TypeID])




