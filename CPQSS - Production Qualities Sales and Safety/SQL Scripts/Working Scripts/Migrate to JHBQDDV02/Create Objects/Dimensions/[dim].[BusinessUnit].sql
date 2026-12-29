set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[BusinessUnit](
	[BUID]				bigint identity(1,1) primary key,
	[BU]				nvarchar(10)	not null,
	[BusUnitName]		nvarchar(50)	not null,
	[CompanyCode]		nvarchar(10)	null,
	[LoadDate]			datetime		default getdate(),
) on [PRIMARY]
go

create unique index idx_businessunit_unique_buid 
on [dim].[BusinessUnit] ([BUID])

create index idx_businessunit_bu
on [dim].[BusinessUnit] ([BU])

