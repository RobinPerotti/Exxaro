set ansi_nulls on
go

set quoted_identifier on
go

create table [staging].[CostElementHierarchy](
			[CostElementHierarchyID]		bigint identity(1,1) primary key,
			[MANDT]							nvarchar(3)		null,
			[Controlling_Area]				nvarchar(256)	null,
			[CE_Level_Node]					nvarchar(30)	null,
			[CE_Level1]						nvarchar(30)	null,
			[CE_Level1_Description]			nvarchar(40)	null,
			[CE_Level2]						nvarchar(30)	null,
			[CE_Level2_Description]			nvarchar(40)	null,
			[CE_Level3]						nvarchar(30)	null,
			[CE_Level3_Description]			nvarchar(40)	null,
			[CE_Level4]						nvarchar(30)	null,
			[CE_Level4_Description]			nvarchar(40)	null,
			[CE_Level5]						nvarchar(30)	null,
			[CE_Level5_Description]			nvarchar(40)	null,
			[CE_Level6]						nvarchar(30)	null,
			[CE_Level6_Description]			nvarchar(40)	null,
			[CE_Level7]						nvarchar(30)	null,
			[CE_Level7_Description]			nvarchar(40)	null,
			[CE_Level8]						nvarchar(30)	null,
			[CE_Level8_Description]			nvarchar(40)	null,
			[CE_Level9]						nvarchar(30)	null,
			[CE_Level9_Description]			nvarchar(40)	null,
			[CE_Level10]					nvarchar(30)	null,
			[CE_Level10_Description]		nvarchar(40)	null,
			[CE_Level11]					nvarchar(30)	null,
			[CE_Level11_Description]		nvarchar(40)	null,
			[Load_Date]						datetime		default getdate()
) on [PRIMARY]
go

create unique index idx_costelementhierarchy_unique_costelementhierarchyid 
on [staging].[CostElementHierarchy] (CostElementHierarchyID)

create index idx_costelementhierarchy_level_node
on [staging].[CostElementHierarchy] ([CE_Level_Node])

create index idx_costelementhierarchy_Level1
on [staging].[CostElementHierarchy] ([CE_Level1])

create index idx_costelementhierarchy_Level2
on [staging].[CostElementHierarchy] ([CE_Level2])

create index idx_costelementhierarchy_Level3
on [staging].[CostElementHierarchy] ([CE_Level3])

create index idx_costelementhierarchy_Level4
on [staging].[CostElementHierarchy] ([CE_Level4])

create index idx_costelementhierarchy_Level5
on [staging].[CostElementHierarchy] ([CE_Level5])

create index idx_costelementhierarchy_Level6
on [staging].[CostElementHierarchy] ([CE_Level6])

create index idx_costelementhierarchy_Level7
on [staging].[CostElementHierarchy] ([CE_Level7])

create index idx_costelementhierarchy_Level8
on [staging].[CostElementHierarchy] ([CE_Level8])

create index idx_costelementhierarchy_Level9
on [staging].[CostElementHierarchy] ([CE_Level9])

create index idx_costelementhierarchy_Level10
on [staging].[CostElementHierarchy] ([CE_Level10])

create index idx_costelementhierarchy_Level11
on [staging].[CostElementHierarchy] ([CE_Level11])

