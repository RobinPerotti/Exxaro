set ansi_nulls on
go

set quoted_identifier on
go

create table [staging].[CostCenterDescription](
	[MANDT]		[nvarchar](3)	null,
	[SPRAS]		[nvarchar](1)	null,
	[KOKRS]		[nvarchar](4)	null,
	[KOSTL]		[nvarchar](10)	null,
	[DATBI]		[nvarchar](10)	null,
	[KTEXT]		[nvarchar](20)	null,
	[LTEXT]		[nvarchar](40)	null,
	[MCTXT]		[nvarchar](20)	null,
	[LOAD_DATE] [datetime]		null
) on [PRIMARY]
go


