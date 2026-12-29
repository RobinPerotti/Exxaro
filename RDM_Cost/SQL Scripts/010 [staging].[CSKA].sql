set ansi_nulls on
go

set quoted_identifier on
go

create table [staging].[CSKA](
	[MANDT]		[nvarchar](3)	null,
	[KTOPL]		[nvarchar](4)	null,
	[KSTAR]		[nvarchar](10)	null,
	[ERSDA]		[nvarchar](10)	null,
	[USNAM]		[nvarchar](12)	null,
	[STEKZ]		[nvarchar](1)	null,
	[ZAHKZ]		[nvarchar](1)	null,
	[KSTSN]		[nvarchar](10)	null,
	[FUNC_AREA] [nvarchar](16)	null,
	[LOAD_DATE] [datetime]		null
) on [PRIMARY]
go
