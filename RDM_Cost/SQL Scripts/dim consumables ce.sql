set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[Consumables_CE](
			[ConsumablesCEID]				bigint identity(1,1) primary key,
			[Consumables]					nvarchar(50)	null,
			[CostElementInt]				int				null,
			[CostElement]					nvarchar(50)	null,	
			[CostElementDescription]		nvarchar(200)	null
) on [PRIMARY]
go

create unique index idx_consumables_ce_unique_consumablesceid
on [dim].[Consumables_CE] ([ConsumablesCEID])

create index idx_consumables_ce_consumables
on [dim].[Consumables_CE] ([Consumables])

create index idx_consumables_ce_cost_element_int
on [dim].[Consumables_CE] ([CostElementInt])

create index idx_consumables_ce_cost_element
on [dim].[Consumables_CE] ([CostElement])

create index idx_consumables_ce_cost_element_description
on [dim].[Consumables_CE] ([CostElementDescription])
