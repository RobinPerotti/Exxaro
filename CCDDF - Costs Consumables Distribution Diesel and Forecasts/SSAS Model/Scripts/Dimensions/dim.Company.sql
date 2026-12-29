set ansi_nulls on
go

set quoted_identifier on
go
--drop table [dim].[Company]
create table [dim].[Company](
	[CompanyID]				bigint identity(1,1) primary key,
	[Company]				nvarchar(50)		null,
	[CompanyCode]			nvarchar(50)		null,
	[CompanyName]			nvarchar(255)		null,
	[BusinessUnit]			nvarchar(50)		null,
	[LoadDate]				datetime			default getdate()
) on [PRIMARY]
go

create unique index idx_company_unique_companyid 
on [dim].[Company] ([CompanyID])

create nonclustered index incx_company_company_code
on [dim].[Company] ([CompanyCode])

create nonclustered index incx_company_business_unit
on [dim].[Company] ([BusinessUnit])