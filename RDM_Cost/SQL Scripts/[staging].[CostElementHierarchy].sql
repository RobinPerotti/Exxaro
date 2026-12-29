set ansi_nulls on
go

set quoted_identifier on
go

create table		[staging].[CostElementHierarchy](
					[CostElementHierarchyID]	bigint identity(1,1),
					[Client]					nvarchar(3)		null,
					[ControllingArea]			nvarchar(10)	null,
					[Parent]					nvarchar(30)	null,
					[GroupNode]					nvarchar(30)	null,
					[CostElement]				nvarchar(30)	null,
					[HeirarchyLevel]			int				null
) on [PRIMARY]
go

create unique index idx_costelementhierarchy_unique_costelementhierarchyid 
on [staging].[CostElementHierarchy] ([CostElementHierarchyID])

create index idx_costelementhierarchy_client
on [staging].[CostElementHierarchy] ([Client])
