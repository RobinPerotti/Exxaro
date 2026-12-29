set ansi_nulls on
go

set quoted_identifier on
go

create table [staging].[CostElementDescription](
			[CostElementDescriptionID]	bigint identity(1,1) primary key,
			[MANDT]						nvarchar(3)			null,
			[SPRAS]						nvarchar(1)			null,
			[KTOPL]						nvarchar(4)			null,
			[KSTAR]						nvarchar(10)		null,
			[KTEXT]						nvarchar(20)		null,
			[LTEXT]						nvarchar(40)		null,
			[MCTXT]						nvarchar(20)		null,
			[LOAD_DATE]					datetime			default getdate()
) on [PRIMARY]
go

create unique index idx_costelementdescription_unique_costelementdescriptionid 
on [staging].[CostElementDescription] (CostElementDescriptionID)

create index idx_costelementdescription_chart_of_accounts
on [staging].[CostElementDescription] ([KTOPL])

create index idx_costelementdescription_cost_element
on [staging].[CostElementDescription] ([KSTAR])

create index idx_costelementdescription_description
on [staging].[CostElementDescription] ([KTEXT])

create index idx_costelementdescription_local_description
on [staging].[CostElementDescription] ([LTEXT])

create index idx_costelementdescription_master_description
on [staging].[CostElementDescription] ([MCTXT])
