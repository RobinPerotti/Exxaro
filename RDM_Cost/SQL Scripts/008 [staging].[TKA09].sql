set ansi_nulls on
go

set quoted_identifier on
go

create table [staging].[TKA09](
	[MANDT] [nvarchar](3)		null,
	[KOKRS] [nvarchar](4)		null,
	[VERSN] [nvarchar](3)		null,
	[ACTUAL] [nvarchar](1)		null,
	[PLANNING] [nvarchar](1)	null,
	[BRGRU] [nvarchar](4)		null,
	[REFVS] [nvarchar](3)		null,
	[EXUVS] [nvarchar](2)		null,
	[VALUTYP] [nvarchar](1)		null,
	[WIPDF] [nvarchar](1)		null,
	[ABWDF] [nvarchar](1)		null,
	[LOAD_DATE] [datetime]		null
) on [PRIMARY]
go


