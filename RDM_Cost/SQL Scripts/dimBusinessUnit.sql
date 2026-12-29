set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[BusinessUnit](
			[BusinessUnitID]		bigint identity(1,1) primary key,
			[BusinessUnitCode]		nvarchar(50) null,
			[BusinessUnitDesc]		nvarchar(50) null,
			[BU]					nvarchar(50) null,
			[BUKRS]					nvarchar(50) null
) on [PRIMARY]
go

create unique index idx_businessunit_unique_business_unitid 
on [dim].[BusinessUnit] ([BusinessUnitID])

create index idx_businessunit_business_unit_code
on [dim].[BusinessUnit] ([BusinessUnitCode])

create index idx_businessunit_business_unit_description
on [dim].[BusinessUnit] ([BusinessUnitDesc])

create index idx_businessunit_business_bu
on [dim].[BusinessUnit] ([BU])

create index idx_businessunit_Company_Code
on [dim].[BusinessUnit] ([BUKRS])




