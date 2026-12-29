set ansi_nulls on
go

set quoted_identifier on
go

create table [staging].[CostCenterHierarchy](
			[CostCenterHierarchyID]		bigint identity(1,1) primary key,
			[MANDT]						nvarchar(256)	null,
			[Controlling_Area]			nvarchar(256)	null,
			[Level_Node]				nvarchar(256)	null,
			[Level1]					nvarchar(256)	null,
			[Level1_Description]		nvarchar(40)	null,
			[Level2]					nvarchar(256)	null,
			[Level2_Description]		nvarchar(40)	null,
			[Level3]					nvarchar(256)	null,
			[Level3_Description]		nvarchar(40)	null,
			[Level4]					nvarchar(256)	null,
			[Level4_Description]		nvarchar(40)	null,
			[Level5]					nvarchar(256)	null,
			[Level5_Description]		nvarchar(40)	null,
			[Level6]					nvarchar(256)	null,
			[Level6_Description]		nvarchar(40)	null,
			[Level7]					nvarchar(256)	null,
			[Level7_Description]		nvarchar(40)	null,
			[Level8]					nvarchar(256)	null,
			[Level8_Description]		nvarchar(40)	null,
			[Level9]					nvarchar(256)	null,
			[Level9_Description]		nvarchar(40)	null,
			[Level10]					nvarchar(256)	null,
			[Level10_Description]		nvarchar(40)	null,
			[Level11]					nvarchar(256)	null,
			[Level11_Description]		nvarchar(40)	null,
			[Load_Date]					datetime		default getdate()
) on [PRIMARY]
go

create unique index idx_costcenterhierarchy_unique_costcenterhierarchyid 
on [staging].[CostCenterHierarchy] (CostCenterHierarchyID)

create index idx_costcenterhierarchy_level_node
on [staging].[CostCenterHierarchy] ([Level_Node])

create index idx_costcenterhierarchy_Level1
on [staging].[CostCenterHierarchy] ([Level1])

create index idx_costcenterhierarchy_Level2
on [staging].[CostCenterHierarchy] ([Level2])

create index idx_costcenterhierarchy_Level3
on [staging].[CostCenterHierarchy] ([Level3])

create index idx_costcenterhierarchy_Level4
on [staging].[CostCenterHierarchy] ([Level4])

create index idx_costcenterhierarchy_Level5
on [staging].[CostCenterHierarchy] ([Level5])

create index idx_costcenterhierarchy_Level6
on [staging].[CostCenterHierarchy] ([Level6])

create index idx_costcenterhierarchy_Level7
on [staging].[CostCenterHierarchy] ([Level7])

create index idx_costcenterhierarchy_Level8
on [staging].[CostCenterHierarchy] ([Level8])

create index idx_costcenterhierarchy_Level9
on [staging].[CostCenterHierarchy] ([Level9])

create index idx_costcenterhierarchy_Level10
on [staging].[CostCenterHierarchy] ([Level10])

create index idx_costcenterhierarchy_Level11
on [staging].[CostCenterHierarchy] ([Level11])
