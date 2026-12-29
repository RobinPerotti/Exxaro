set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[Allocation](
			[AllocationID]			bigint identity(1,1) primary key,
			[Allocation]			nvarchar(50) null,
			[CC_CE_ID]				nvarchar(50) null,
			[CostCenter]			nvarchar(50) null,
			[CostElement]			nvarchar(50) null,
			[FixVar]				nvarchar(50) null,
			[FixVarDescription]		nvarchar(50) null
) on [PRIMARY]
go

create unique index idx_allocation_unique_allocationid 
on [dim].[Allocation] ([AllocationID])

create index idx_allocation_CC_CE_ID
on [dim].[Allocation] ([CC_CE_ID])

create index idx_allocation_cost_center
on [dim].[Allocation] ([CostCenter])

create index idx_allocation_cost_element
on [dim].[Allocation] ([CostElement])

create index idx_allocation_fixvar
on [dim].[Allocation] ([FixVar])

create index idx_allocation_fixvardescription
on [dim].[Allocation] ([FixVarDescription])
