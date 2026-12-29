set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[Company](
			[CompanyID]					int identity(1,1),
			[COMPID]					int				not null,
			[CompanyCode]				nvarchar(10)	primary key,
			[CompanyName]				nvarchar(200)	not null,
			[RegistrationNumber]		nvarchar(20)	null,
			[StreetNumber]				nvarchar(10)	null,
			[StreetName]				nvarchar(255)	null,
			[PostCode]					int				null,
			[Turnover]					decimal(28,2)	default 0
) on [PRIMARY]
go

create unique index idx_company_unique_companycode
on [dim].[Company] ([CompanyCode])

create index idx_company_companyid
on [dim].[Company] ([CompanyID])

create index idx_company_compid
on [dim].[Company] ([COMPID])

create index idx_company_company_name
on [dim].[Company] ([CompanyName])