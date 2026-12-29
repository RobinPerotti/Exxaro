set ansi_nulls on
go

set quoted_identifier on
go
--drop table [raw].[CSKA]
create table [raw].[CSKA](
			[CSKA_ID]		int identity(1,1) primary key,
			[MANDT]			nvarchar(3)		null,
			[KTOPL]			nvarchar(4)		null,					  -- Chart of Accounts
			[KSTAR]			nvarchar(10)	null,					  -- Cost Element
			[ERSDA]			nvarchar(10)	null,
			[USNAM]			nvarchar(12)	null,
			[STEKZ]			nvarchar(1)		null,
			[ZAHKZ]			nvarchar(1)		null,
			[KSTSN]			nvarchar(10)	null,					  -- Alternate Chart of Accounts
			[FUNC_AREA]		nvarchar(16)	null,
			[LOAD_DATE]		datetime		default getdate()
) on [PRIMARY]
go

create unique index idx_cska_unique_cska_id 
on [raw].[CSKA] (CSKA_ID)

create index idx_cska_cost_element
on [raw].[CSKA] ([KSTAR])

create index idx_cska_functional_area
on [raw].[CSKA] ([FUNC_AREA])

create index idx_cska_chart_of_accounts
on [raw].[CSKA] ([KTOPL])

create index idx_cska_alt_chart_of_accounts
on [raw].[CSKA] ([KSTSN])


--insert into [raw].[CSKA]
--			(MANDT, KTOPL, KSTAR, ERSDA, USNAM, STEKZ, ZAHKZ, KSTSN, FUNC_AREA, LOAD_DATE)
--select		MANDT, KTOPL, KSTAR, ERSDA, USNAM, STEKZ, ZAHKZ, KSTSN, FUNC_AREA, getdate()
--from		staging.CSKA