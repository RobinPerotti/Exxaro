set ansi_nulls on
go

set quoted_identifier on
go

create table [staging].[CostElementHierarchy](
			[CostElementHierarchyID]	int identity(1,1) primary key,
			[MANDT]						nvarchar(3)		null,
			[HIERARCHY_NAME]			nvarchar(100)	null,
			[PARENT]					nvarchar(30)	null,
			[GROUP_NODE]				nvarchar(30)	null,
			[COST_ELEMENT]				nvarchar(30)	null,
			[LEVEL]						int				null,
			[CONTROLLING_AREA]			nvarchar(4)		not null
) on [PRIMARY]
go

create unique index idx_costelementhierarchy_unique_costelementhierarchyid 
on [staging].[CostElementHierarchy] (CostElementHierarchyID)

create index idx_costelementhierarchy_cost_element
on [staging].[CostElementHierarchy] ([COST_ELEMENT])

create index idx_costelementhierarchy_group_node
on [staging].[CostElementHierarchy] ([GROUP_NODE])

create index idx_costelementhierarchy_parent
on [staging].[CostElementHierarchy] ([PARENT])