set ansi_nulls on
go

set quoted_identifier on
go
--drop table [staging].[CSKA]
create table [staging].[CSKA](
	[CSKAID]	bigint identity(1,1) primary key,
	[MANDT]		nvarchar(3)		null,
	[KTOPL]		nvarchar(4)		null,
	[KSTAR]		nvarchar(10)	null,
	[ERSDA]		nvarchar(10)	null,
	[USNAM]		nvarchar(12)	null,
	[STEKZ]		nvarchar(1)		null,
	[ZAHKZ]		nvarchar(1)		null,
	[KSTSN]		nvarchar(10)	null,
	[FUNC_AREA] nvarchar(16)	null,
	[LOADDATE]	datetime		default getdate()
) on [PRIMARY]
go

create unique index idx_cska_unique_cskaid 
on [staging].[CSKA] ([CSKAID])

create nonclustered index ncidx_cska_cost_element
on [staging].[CSKA] ([KSTAR])