set ansi_nulls on
go

set quoted_identifier on
go
-- drop table [dim].[Company]
create table [dim].[Company](
	[CompanyID]					bigint identity(1,1) primary key,
	[CompanyCode]				nvarchar(10)	not null,
	[CompanyName]				nvarchar(255)	not null,
	[SAPCompanyName]			nvarchar(255)	null,
	[BusinessUnitID]			bigint			not null,
	[GroupID]					bigint			not null,
	[LoadDateTime]				datetime			default getdate(),
) on [PRIMARY]
go

create unique index idx_company_unique_companyid 
on [dim].[Company] ([CompanyID])

create unique index idx_company_unique_companycode
on [dim].[Company] ([CompanyCode])

create unique index idx_company_unique_companyname
on [dim].[Company] ([CompanyName])

select			Co.CompanyID,
					Co.CompanyCode,
					Co.CompanyName,
					Co.SAPCompanyName,
					Bu.BusinessUnitID,
					Gr.GroupID,
					getdate() LoadDateTime
into				#Company
from				[dim].[Company] (nolock) [Co]
inner join		[dim].[BusinessUnit] (nolock) [Bu]
	on				[Co].[BusinessUnit] = [Bu].[BusinessUnitCode]
inner join		[dim].[Group] (nolock) [Gr]
	on				[Co].[Grouping] = [Gr].[GroupName]

		set identity_insert dim.Company on

			insert into [dim].[Company] 
							([CompanyID], [CompanyCode], [CompanyName], [SAPCompanyName], [BusinessUnitID], [GroupID])		
			select		[CompanyID], [CompanyCode], [CompanyName], [SAPCompanyName], [BusinessUnitID], [GroupID]
			from			#Company

		set identity_insert dim.Company off
