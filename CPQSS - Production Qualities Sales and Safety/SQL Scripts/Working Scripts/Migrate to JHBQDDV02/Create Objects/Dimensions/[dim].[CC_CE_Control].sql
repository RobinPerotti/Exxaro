set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[CC_CE_Control](
	[CC_CE_ControlID]			bigint identity(1,1) primary key,
	[BU]						nvarchar(10)	null,
	[BusinessUnit]				nvarchar(50)	null,
	[CompanyCode]				nvarchar(10)	null,
	[CompanyName]				nvarchar(50)	null,
	[CC_CE_ID]					nvarchar(120)	not null,
	[CostCentre]				nvarchar(20)	not null,
	[CostCentreName]			nvarchar(50)	null,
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
	[CostElement]				nvarchar(20)	not null,
	[CostElementName]			nvarchar(50)	null,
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
	[LoadDate]				datetime			default getdate(),
) on [PRIMARY]
go

create unique index idx_cc_ce_control_unique_cc_ce_controlid
on [dim].[CC_CE_Control] ([CC_CE_ControlID])



