set ansi_nulls on
go

set quoted_identifier on
go
--drop table [dim].[BusinessUnit]
create table [dim].[BusinessUnit](
	[BusinessUnitID]		bigint identity(1,1) primary key,
	[BusinessUnit]			nvarchar(50)		null,
	[BusinessUnitName]		nvarchar(255)		null,
	[CompanyCode]			nvarchar(50)		null,
	[LoadDate]				datetime			default getdate()
) on [PRIMARY]
go

create unique index idx_businessunit_unique_businessunitid 
on [dim].[BusinessUnit] ([BusinessUnitID])

create nonclustered index incx_businessunit_business_unit
on [dim].[BusinessUnit] ([BusinessUnit])

create nonclustered index incx_businessunit_company_code
on [dim].[BusinessUnit] ([CompanyCode])