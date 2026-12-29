set ansi_nulls on
go

set quoted_identifier on
go

create table [staging].[CostCenterDescription](
			[CostCenterDescriptionID]		int identity(1,1) primary key,
			[MANDT]							nvarchar(3)		null,
			[SPRAS]							nvarchar(1)		null,
			[KOKRS]							nvarchar(4)		null,
			[KOSTL]							nvarchar(10)	null,
			[DATBI]							nvarchar(10)	null,
			[KTEXT]							nvarchar(20)	null,
			[LTEXT]							nvarchar(40)	null,
			[MCTXT]							nvarchar(20)	null,
			[LOAD_DATE]						datetime		default getdate()
) on [PRIMARY]
go

create unique index idx_costcenterdescription_unique_costcenterdescriptionid 
on [staging].[CostCenterDescription] (CostCenterDescriptionID)

create index idx_costcenterdescription_cost_element
on [staging].[CostCenterDescription] ([KOKRS])

create index idx_costcenterdescription_chart_of_accounts
on [staging].[CostCenterDescription] ([KOSTL])

create index idx_costcenterdescription_description
on [staging].[CostCenterDescription] ([KTEXT])

create index idx_costcenterdescription_local_description
on [staging].[CostCenterDescription] ([LTEXT])

create index idx_costcenterdescription_master_description
on [staging].[CostCenterDescription] ([MCTXT])

