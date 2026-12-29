set ansi_nulls on
go

set quoted_identifier on
go

create table [staging].[CostTransactionHeirarchy](
			[CostTransactionHeirarchyID]	bigint identity(1,1) primary key,
			[CostTransactionDetailID]		bigint			null,
			[Client]						nvarchar(3)		null,
			[ControllingArea]				nvarchar(4)		null,
			[DocumentNumber]				nvarchar(10)	null,
			[ObjectNumber]					nvarchar(25)	null,
			[GLAccount]						nvarchar(10)	null,
			[FinancialYear]					nvarchar(4)		null,
			[FinancialPeriod]				int				null,
			[CompanyCode]					nvarchar(4)		null,
			[CostCentre]					nvarchar(20)	null,
			[CostCentreDescription]			nvarchar(255)	null,
			[CC_Level1]						nvarchar(15)	null,
			[CC_Level1_Description]			nvarchar(40)	null,
			[CC_Level2]						nvarchar(15)	null,
			[CC_Level2_Description]			nvarchar(40)	null,
			[CC_Level3]						nvarchar(15)	null,
			[CC_Level3_Description]			nvarchar(40)	null,
			[CC_Level4]						nvarchar(15)	null,
			[CC_Level4_Description]			nvarchar(40)	null,
			[CC_Level5]						nvarchar(15)	null,
			[CC_Level5_Description]			nvarchar(40)	null,
			[CC_Level6]						nvarchar(15)	null,
			[CC_Level6_Description]			nvarchar(40)	null,
			[CC_Level7]						nvarchar(15)	null,
			[CC_Level7_Description]			nvarchar(40)	null,
			[CC_Level8]						nvarchar(15)	null,
			[CC_Level8_Description]			nvarchar(40)	null,
			[CC_Level9]						nvarchar(15)	null,
			[CC_Level9_Description]			nvarchar(40)	null,
			[CC_Level10]					nvarchar(15)	null,
			[CC_Level10_Description]		nvarchar(40)	null,
			[CC_Level11]					nvarchar(15)	null,
			[CC_Level11_Description]		nvarchar(40)	null,
			[CostElement]					nvarchar(20)	null,
			[CostElementDescription]		nvarchar(255)	null,
			[CE_Level1]						nvarchar(15)	null,
			[CE_Level1_Description]			nvarchar(40)	null,
			[CE_Level2]						nvarchar(15)	null,
			[CE_Level2_Description]			nvarchar(40)	null,
			[CE_Level3]						nvarchar(15)	null,
			[CE_Level3_Description]			nvarchar(40)	null,
			[CE_Level4]						nvarchar(15)	null,
			[CE_Level4_Description]			nvarchar(40)	null,
			[CE_Level5]						nvarchar(15)	null,
			[CE_Level5_Description]			nvarchar(40)	null,
			[CE_Level6]						nvarchar(15)	null,
			[CE_Level6_Description]			nvarchar(40)	null,
			[CE_Level7]						nvarchar(15)	null,
			[CE_Level7_Description]			nvarchar(40)	null,
			[CE_Level8]						nvarchar(15)	null,
			[CE_Level8_Description]			nvarchar(40)	null,
			[CE_Level9]						nvarchar(15)	null,
			[CE_Level9_Description]			nvarchar(40)	null,
			[CE_Level10]					nvarchar(15)	null,
			[CE_Level10_Description]		nvarchar(40)	null,
			[CE_Level11]					nvarchar(15)	null,
			[CE_Level11_Description]		nvarchar(40)	null,
			[TranDetTimestamp]				decimal(28, 0)	default 0,
			[LoadDate]						datetime		default getdate()
) on [PRIMARY]
go

create unique index idx_costtransactionheirarchy_unique_costtransactionheirarchyid 
on [staging].[CostTransactionHeirarchy] ([CostTransactionHeirarchyID])

create index idx_costtransactionheirarchy_documentnumber
on [staging].[CostTransactionHeirarchy] ([DocumentNumber])

create index idx_costtransactionheirarchy_objectnumber
on [staging].[CostTransactionHeirarchy] ([ObjectNumber])

create index idx_costtransactionheirarchy_companycode
on [staging].[CostTransactionHeirarchy] ([CompanyCode])

create index idx_costtransactionheirarchy_costcentre
on [staging].[CostTransactionHeirarchy] ([CostCentre])

create index idx_costtransactionheirarchy_costelement
on [staging].[CostTransactionHeirarchy] ([CostElement])


	
	
	
	
	