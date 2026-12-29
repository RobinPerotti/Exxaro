set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[CostElement](
			[CostElementID]				bigint identity(1,1) primary key,
			[BU]						nvarchar(10)	null,
			[CompanyCode]				nvarchar(4)		null,	
			[CC_CE_ID]					nvarchar(25)	null,
			[CostCentre]				nvarchar(10)	null,
			[CC_Level1]					nvarchar(15)	null,
			[CC_Level1_Description]		nvarchar(40)	null,
			[CC_Level2]					nvarchar(15)	null,
			[CC_Level2_Description]		nvarchar(40)	null,
			[CC_Level3]					nvarchar(15)	null,
			[CC_Level3_Description]		nvarchar(40)	null,
			[CC_Level4]					nvarchar(15)	null,
			[CC_Level4_Description]		nvarchar(40)	null,
			[CC_Level5]					nvarchar(15)	null,
			[CC_Level5_Description]		nvarchar(40)	null,
			[CC_Level6]					nvarchar(15)	null,
			[CC_Level6_Description]		nvarchar(40)	null,
			[CC_Level7]					nvarchar(15)	null,
			[CC_Level7_Description]		nvarchar(40)	null,
			[CC_Level8]					nvarchar(15)	null,
			[CC_Level8_Description]		nvarchar(40)	null,
			[CC_Level9]					nvarchar(15)	null,
			[CC_Level9_Description]		nvarchar(40)	null,
			[CC_Level10]				nvarchar(15)	null,
			[CC_Level10_Description]	nvarchar(40)	null,
			[CC_Level11]				nvarchar(15)	null,
			[CC_Level11_Description]	nvarchar(40)	null,
			[CostElement]				nvarchar(10)	null,
			[CE_Level1]					nvarchar(15)	null,
			[CE_Level1_Description]		nvarchar(40)	null,
			[CE_Level2]					nvarchar(15)	null,
			[CE_Level2_Description]		nvarchar(40)	null,
			[CE_Level3]					nvarchar(15)	null,
			[CE_Level3_Description]		nvarchar(40)	null,
			[CE_Level4]					nvarchar(15)	null,
			[CE_Level4_Description]		nvarchar(40)	null,
			[CE_Level5]					nvarchar(15)	null,
			[CE_Level5_Description]		nvarchar(40)	null,
			[CE_Level6]					nvarchar(15)	null,
			[CE_Level6_Description]		nvarchar(40)	null,
			[CE_Level7]					nvarchar(15)	null,
			[CE_Level7_Description]		nvarchar(40)	null,
			[CE_Level8]					nvarchar(15)	null,
			[CE_Level8_Description]		nvarchar(40)	null,
			[CE_Level9]					nvarchar(15)	null,
			[CE_Level9_Description]		nvarchar(40)	null,
			[CE_Level10]				nvarchar(15)	null,
			[CE_Level10_Description]	nvarchar(40)	null,
			[CE_Level11]				nvarchar(15)	null,
			[CE_Level11_Description]	nvarchar(40)	null,
) on [PRIMARY]
go

create unique index idx_costelement_unique_costelementid
on [dim].[CostElement] ([CostElementID])

create index idx_costelement_cc_ce_id
on [dim].[CostElement] ([CC_CE_ID])

