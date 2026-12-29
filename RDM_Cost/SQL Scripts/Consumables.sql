set ansi_nulls on
go

set quoted_identifier on
go

create table [raw].[Consumables](
			[ConsumablesRowID]				bigint identity(1,1)	not null,
			[Name]							nvarchar(255)			null,
			[Document Number]				nvarchar(50)			null,
			[Amount]						decimal(18, 2)			default 0,
			[Total_Quantity]				decimal(18, 3)			default 0,
			[Currency_Key]					nvarchar(10)			null,
			[Unit_of_Measure]				nvarchar(20)			null,
			[Posted_Unit_of_Measure]		nvarchar(20)			null,
			[Controlling Area]				nvarchar(20)			null,
			[Company Code]					nvarchar(20)			null,
			[Department]					nvarchar(100)			null,
			[CostElement]					nvarchar(50)			null,
			[CostElement Name]				nvarchar(255)			null,
			[Consumables_ID]				int						null,
			[Cost Center]					nvarchar(50)			null,
			[Cost Center Name]				nvarchar(255)			null,
			[Material Number]				nvarchar(50)			null,
			[Purchasing Document Number]	nvarchar(50)			null,
			[Document Date]					date					null,
			[Posting Date]					date					null,
			[Year]							int						null,
			[Month]							int						null,
			[MartLoadDate]					datetime				default getdate(),
			[MartUpdateDate]				datetime				null,
primary key clustered 
(
	[ConsumablesRowID] asc
)with (statistics_norecompute = off, ignore_dup_key = off, optimize_for_sequential_key = off) on [PRIMARY]
) on [PRIMARY]
go

create unique index idx_consumables_unique_ConsumablesRowID 
on [raw].[Consumables] (ConsumablesRowID)

create index idx_consumables_company_code
on [raw].[Consumables]	   ([Company Code])

create index idx_consumables_controlling_area
on [raw].[Consumables]	   ([Controlling Area])

create index idx_consumables_department
on [raw].[Consumables]	   ([Department])

create index idx_consumables_costelement
on [raw].[Consumables]	   ([CostElement])

create index idx_consumables_cost_center
on [raw].[Consumables]	   ([Cost Center])

create index idx_consumables_material_number
on [raw].[Consumables]	   ([Material Number])

create index idx_consumables_financial_year
on [raw].[Consumables]	   ([Year])
