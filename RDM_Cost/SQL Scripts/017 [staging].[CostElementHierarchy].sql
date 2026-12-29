set ansi_nulls on
go

set quoted_identifier on
go

create table [staging].[CostElementHierarchy](
	[MANDT]				[nvarchar](3)	null,
	[Parent]			[varchar](30)	null,
	[GROUP_NODE]		[varchar](30)	null,
	[COST_ELEMENT]		[varchar](30)	null,
	[LEVEL]				[int]			null,
	[CONTROLLING_AREA]	[varchar](256)	null
) on [PRIMARY]
go


