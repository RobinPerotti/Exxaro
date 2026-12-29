
set ansi_nulls on
go

set quoted_identifier on
go
-- drop table [dim].[BusinessUnit]
create table [dim].[BusinessUnit](
	[BusinessUnitID]			bigint identity(1,1) primary key,
	[BusinessUnitCode]		nvarchar(10)	not null,
	[BusinessUnitName]		nvarchar(255)	not null,
	[SAPBusinessUnitName]	nvarchar(255)	null,
	[CompanyID]					bigint			not null,
	[GroupID]					bigint			not null,
	[LoadDateTime]				datetime			default getdate(),
) on [PRIMARY]
go


create unique index idx_businessunit_unique_businessunitid 
on [dim].[BusinessUnit] ([BusinessUnitID])

create unique index idx_businessunit_unique_businessunitcode
on [dim].[BusinessUnit] ([BusinessUnitCode])

create unique index idx_businessunit_unique_businessunitname
on [dim].[BusinessUnit] ([BusinessUnitName])

select			Bu.BusinessUnitID,
					Bu.BusinessUnitCode,
					Bu.BusinessUnitName,
					Bu.SAPBusinessUnitName,
					Co.CompanyID,
					Gr.GroupID,
					getdate() LoadDateTime
into				#businessunit
from				[dim].[BusinessUnit] (nolock) [Bu]
inner join		[dim].[Company] (nolock) [Co]
	on				[Bu].[CompanyCode] = [Co].[CompanyCode]
inner join		[dim].[Group] (nolock) [Gr]
	on				[Bu].[Grouping] = [Gr].[GroupName]

		set identity_insert dim.businessunit on

			insert into [dim].[BusinessUnit] 
							([BusinessUnitID], [BusinessUnitCode], [BusinessUnitName], [SAPBusinessUnitName], [CompanyID], [GroupID])		
			select		[BusinessUnitID], [BusinessUnitCode], [BusinessUnitName], [SAPBusinessUnitName], [CompanyID], [GroupID]
			from			#businessunit

		set identity_insert dim.businessunit off