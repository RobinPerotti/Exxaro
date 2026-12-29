set ansi_nulls on
go

set quoted_identifier on
go

create table [staging].[CostCenterHierarchy](
			[CostCenterHierarchyID]	int identity(1,1) primary key,
			[MANDT]					nvarchar(3)		null,
			[HIERARCHY_NAME]		nvarchar(100)	null,
			[PARENT]				nvarchar(30)	null,
			[GROUP_NODE]			nvarchar(30)	null,
			[COST_CENTER]			nvarchar(30)	null,
			[LEVEL]					int				null,
			[CONTROLLING_AREA]		nvarchar(4)		not null
) on [PRIMARY]
go

create unique index idx_costcenterhierarchy_unique_costcenterhierarchyid 
on [staging].[CostCenterHierarchy] (CostCenterHierarchyID)

create index idx_costcenterhierarchy_cost_center
on [staging].[CostCenterHierarchy] ([COST_CENTER])

create index idx_costcenterhierarchy_group_node
on [staging].[CostCenterHierarchy] ([GROUP_NODE])

create index idx_costcenterhierarchy_parent
on [staging].[CostCenterHierarchy] ([PARENT])