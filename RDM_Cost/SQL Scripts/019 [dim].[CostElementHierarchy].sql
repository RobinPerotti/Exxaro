set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[CostElementHierarchy](
	[MANDT]						[nvarchar](3)	null,
	[CONTROLLING_AREA]			[nvarchar](256) null,
	[CE_LEVEL_NODE]				[nvarchar](30)	null,
	[CE_LEVEL1]					[nvarchar](30)	null,
	[CE_LEVEL1_DESCRIPTION]		[nvarchar](40)	null,
	[CE_LEVEL2]					[nvarchar](30)	null,
	[CE_LEVEL2_DESCRIPTION]		[nvarchar](40)	null,
	[CE_LEVEL3]					[nvarchar](30)	null,
	[CE_LEVEL3_DESCRIPTION]		[nvarchar](40)	null,
	[CE_LEVEL4]					[nvarchar](30)	null,
	[CE_LEVEL4_DESCRIPTION]		[nvarchar](40)	null,
	[CE_LEVEL5]					[nvarchar](30)	null,
	[CE_LEVEL5_DESCRIPTION]		[nvarchar](40)	null,
	[CE_LEVEL6]					[nvarchar](30)	null,
	[CE_LEVEL6_DESCRIPTION]		[nvarchar](40)	null,
	[CE_LEVEL7]					[nvarchar](30)	null,
	[CE_LEVEL7_DESCRIPTION]		[nvarchar](40)	null,
	[CE_LEVEL8]					[nvarchar](30)	null,
	[CE_LEVEL8_DESCRIPTION]		[nvarchar](40)	null,
	[CE_LEVEL9]					[nvarchar](30)	null,
	[CE_LEVEL9_DESCRIPTION]		[nvarchar](40)	null,
	[CE_LEVEL10]				[nvarchar](30)	null,
	[CE_LEVEL10_DESCRIPTION]	[nvarchar](40)	null,
	[CE_LEVEL11]				[nvarchar](30)	null,
	[CE_LEVEL11_DESCRIPTION]	[nvarchar](40)	null
) on [PRIMARY]
go


