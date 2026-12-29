set ansi_nulls on
go

set quoted_identifier on
go

create table [staging].[SETNODE](
	[MANDT]			[nvarchar](3)	null,
	[SETCLASS]		[nvarchar](4)	null,
	[SUBCLASS]		[nvarchar](12)	null,
	[SETNAME]		[nvarchar](24)	null,
	[LINEID]		[nvarchar](10)	null,
	[SUBSETCLS]		[nvarchar](4)	null,
	[SUBSETSCLS]	[nvarchar](12)	null,
	[SUBSETNAME]	[nvarchar](24)	null,
	[SEQNR]			[int]			null,
	[LOAD_DATE]		[datetime]		null
) on [PRIMARY]
go