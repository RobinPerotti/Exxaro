set ansi_nulls on
go

set quoted_identifier on
go

create table [staging].[SETHEADERT]
			(
	[MANDT]		[nvarchar](3)	null,
	[SETCLASS]	[nvarchar](4)	null,
	[SUBCLASS]	[nvarchar](12)	null,
	[SETNAME]	[nvarchar](24)	null,
	[LANGU]		[nvarchar](1)	null,
	[DESCRIPT]	[nvarchar](40)	null,
	[LOAD_DATE] [datetime]		null
			) on [PRIMARY]
go


