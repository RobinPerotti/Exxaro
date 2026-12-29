set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[Operational_Cost_Mapping](
			[OpCostMapID]				bigint identity(1,1) primary key,
			[CostElement]				nvarchar(50) not null,
			[Sub_Operational_Cost]		nvarchar(50) null,
			[Main_Operational_Cost]		nvarchar(50) null,
) on [PRIMARY]
go			

create unique index idx_operational_cost_mapping_unique_opcostmapid 
on [dim].[Operational_Cost_Mapping] ([OpCostMapID])

create index idx_operational_cost_mapping_cost_element
on [dim].[Operational_Cost_Mapping] ([CostElement])

create index idx_operational_cost_mapping_sub_operational_cost
on [dim].[Operational_Cost_Mapping] ([Sub_Operational_Cost])

create index idx_operational_cost_mapping_main_operational_cost
on [dim].[Operational_Cost_Mapping] ([Main_Operational_Cost])
