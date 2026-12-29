set ansi_nulls on
go

set quoted_identifier on
go
--drop table [staging].[CostElement]
create table [staging].[CostElement](
			[CostElementID]	bigint identity(1,1) primary key,
			[MANDT]			nvarchar(3)		null,
			[KTOPL]			nvarchar(4)		null,					  -- Chart of Accounts
			[KSTAR]			nvarchar(10)	null,					  -- Cost Element
			[ERSDA]			nvarchar(10)	null,
			[USNAM]			nvarchar(12)	null,
			[STEKZ]			nvarchar(1)		null,
			[ZAHKZ]			nvarchar(1)		null,
			[KSTSN]			nvarchar(10)	null,					  -- Alternate Chart of Accounts
			[DATBI]			nvarchar(10)	null,
			[DATAB]			nvarchar(10)	null,
			[KATYP]			nvarchar(2)		null,
			[EIGEN]			nvarchar(8)		null,
			[PLAZU]			nvarchar(1)		null,
			[PLAOR]			nvarchar(1)		null,
			[PLAUS]			nvarchar(2)		null,
			[KOSTL]			nvarchar(10)	null,	
			[AUFNR]			nvarchar(12)	null,
			[MGEFL]			nvarchar(1)		null,
			[MSEHI]			nvarchar(3)		null,
			[DEAKT]			nvarchar(1)		null,
			[LOEVM]			nvarchar(1)		null,
			[RECID]			nvarchar(2)		null,
			[FUNC_AREA]		nvarchar(16)	null,
			[LOAD_DATE]		datetime		default getdate()
) on [PRIMARY]
go

create unique index idx_costelement_unique_costelementid 
on [staging].[CostElement] (CostElementID)

create index idx_costelement_cost_element
on [staging].[CostElement] ([KSTAR])

create index idx_costelement_functional_area
on [staging].[CostElement] ([FUNC_AREA])

create index idx_costelement_chart_of_accounts
on [staging].[CostElement] ([KTOPL])

create index idx_costelement_alt_chart_of_accounts
on [staging].[CostElement] ([KSTSN])

create index idx_costelement_alt_cost_center
on [staging].[CostElement] ([KOSTL])

