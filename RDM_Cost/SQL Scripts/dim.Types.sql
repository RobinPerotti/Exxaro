set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[Types](
	[TypeID]				bigint identity(1,1) not null,
	[Type]					nvarchar(50) null,
) on [PRIMARY]
go			

create unique index idx_types_unique_typeid 
on [dim].[Types] ([TypeID])

create index idx_types_type
on [dim].[Types] ([Type])