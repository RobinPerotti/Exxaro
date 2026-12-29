set ansi_nulls on
go

set quoted_identifier on
go

create table [staging].[CC_Hierarchy](
			[CC_HierarchyID]		int identity(1,1) primary key,
			[MANDT]					nvarchar(3)		null,					
			[BUKRS]					nvarchar(4)		null,
			[Parent]				nvarchar(30)	null,
			[GROUP_NODE]			nvarchar(30)	null,
			[COST_CENTER]			nvarchar(30)	null,
			[LEVEL]					int				null,
			[CONTROLLING_AREA]		nvarchar(4)		not null
) on [PRIMARY]
go			

create unique index idx_cc_hierarchy_unique_cc_hierarchyid 
on [staging].[CC_Hierarchy] (CC_HierarchyID)

create index idx_cc_hierarchy_cost_center
on [staging].[CC_Hierarchy] ([COST_CENTER])

create index idx_cc_hierarchy_group_node
on [staging].[CC_Hierarchy] ([GROUP_NODE])

create index idx_cc_hierarchy_parent
on [staging].[CC_Hierarchy] ([PARENT])

create index idx_cc_hierarchy_level
on [staging].[CC_Hierarchy] ([LEVEL])

create index idx_cc_hierarchy_company_code
on [staging].[CC_Hierarchy] ([BUKRS])

