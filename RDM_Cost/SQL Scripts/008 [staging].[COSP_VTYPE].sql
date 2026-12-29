set ansi_nulls on
go

set quoted_identifier on
go

create table [staging].[COSP_VTYPE](
	[VRGNG_OLTP] [nvarchar](4)		null,
	[WRTTP_OLTP] [nvarchar](2)		null,
	[VTYPE_BIW] [nvarchar](3)		null,
	[MEASTYPE_BIW] [nvarchar](6)	null,
	[VTDETAIL_BIW] [nvarchar](2)	null,
	[VTSTAT_BIW] [nvarchar](1)		null,
	[LOAD_DATE] [datetime]			null
) on [PRIMARY]
go


