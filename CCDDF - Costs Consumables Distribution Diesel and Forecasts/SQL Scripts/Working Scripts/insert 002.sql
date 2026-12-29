USE [RDM_Finance]
GO

/****** Object:  Table [staging].[CostTransactionHeirarchy]    Script Date: 2026/10/06 00:59:12 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [staging].[CostTransactionHeirarchy](
	[CostTransactionHeirarchyID]	[bigint] identity(1,1) primary key,
	[CostTransactionDetailID]		[bigint]			null,
	[Client]						[nvarchar](3)		null,
	[ControllingArea]				[nvarchar](4)		null,
	[DocumentNumber]				[nvarchar](10)		null,
	[ObjectNumber]					[nvarchar](25)		null,
	[GLAccount]						[nvarchar](10)		null,
	[FinancialYear]					[nvarchar](4)		null,
	[FinancialPeriod]				[int]				null,
	[CompanyCode]					[nvarchar](4)		null,
	[CostCentre]					[nvarchar](25)		null,
	[CostCentreDescription]			[nvarchar](255)		null,
	[CC_Level1]						[nvarchar](25)		null,
	[CC_Level1_Description]			[nvarchar](50)		null,
	[CC_Level2]						[nvarchar](25)		null,
	[CC_Level2_Description]			[nvarchar](50)		null,
	[CC_Level3]						[nvarchar](25)		null,
	[CC_Level3_Description]			[nvarchar](50)		null,
	[CC_Level4]						[nvarchar](25)		null,
	[CC_Level4_Description]			[nvarchar](50)		null,
	[CC_Level5]						[nvarchar](25)		null,
	[CC_Level5_Description]			[nvarchar](50)		null,
	[CC_Level6]						[nvarchar](25)		null,
	[CC_Level6_Description]			[nvarchar](50)		null,
	[CC_Level7]						[nvarchar](25)		null,
	[CC_Level7_Description]			[nvarchar](50)		null,
	[CC_Level8]						[nvarchar](25)		null,
	[CC_Level8_Description]			[nvarchar](50)		null,
	[CC_Level9]						[nvarchar](25)		null,
	[CC_Level9_Description]			[nvarchar](50)		null,
	[CC_Level10]					[nvarchar](25)		null,
	[CC_Level10_Description]		[nvarchar](50)		null,
	[CC_Level11]					[nvarchar](25)		null,
	[CC_Level11_Description]		[nvarchar](50)		null,
	[CostElement]					[nvarchar](25)		null,
	[CostElementDescription]		[nvarchar](255)		null,
	[CE_Level1]						[nvarchar](25)		null,
	[CE_Level1_Description]			[nvarchar](50)		null,
	[CE_Level2]						[nvarchar](25)		null,
	[CE_Level2_Description]			[nvarchar](50)		null,
	[CE_Level3]						[nvarchar](25)		null,
	[CE_Level3_Description]			[nvarchar](50)		null,
	[CE_Level4]						[nvarchar](25)		null,
	[CE_Level4_Description]			[nvarchar](50)		null,
	[CE_Level5]						[nvarchar](25)		null,
	[CE_Level5_Description]			[nvarchar](50)		null,
	[CE_Level6]						[nvarchar](25)		null,
	[CE_Level6_Description]			[nvarchar](50)		null,
	[CE_Level7]						[nvarchar](25)		null,
	[CE_Level7_Description]			[nvarchar](50)		null,
	[CE_Level8]						[nvarchar](25)		null,
	[CE_Level8_Description]			[nvarchar](50)		null,
	[CE_Level9]						[nvarchar](25)		null,
	[CE_Level9_Description]			[nvarchar](50)		null,
	[CE_Level10]					[nvarchar](25)		null,
	[CE_Level10_Description]		[nvarchar](50)		null,
	[CE_Level11]					[nvarchar](25)		null,
	[CE_Level11_Description]		[nvarchar](50)		null,
	[TranDetTimestamp]				[decimal](28, 0)	null,
	[LoadDate]						[datetime]			default getdate()
) ON [PRIMARY]
GO

SET IDENTITY_INSERT [staging].[CostTransactionHeirarchy] off

insert into [staging].[CostTransactionHeirarchy](
			[CostTransactionDetailID]		
			,[Client]						
			,[ControllingArea]				
			,[DocumentNumber]				
			,[ObjectNumber]					
			,[GLAccount]						
			,[FinancialYear]					
			,[FinancialPeriod]				
			,[CompanyCode]					
			,[CostCentre]					
			,[CostCentreDescription]			
			,[CC_Level1]						
			,[CC_Level1_Description]			
			,[CC_Level2]						
			,[CC_Level2_Description]			
			,[CC_Level3]						
			,[CC_Level3_Description]			
			,[CC_Level4]						
			,[CC_Level4_Description]			
			,[CC_Level5]						
			,[CC_Level5_Description]			
			,[CC_Level6]						
			,[CC_Level6_Description]			
			,[CC_Level7]						
			,[CC_Level7_Description]			
			,[CC_Level8]						
			,[CC_Level8_Description]			
			,[CC_Level9]						
			,[CC_Level9_Description]			
			,[CC_Level10]					
			,[CC_Level10_Description]		
			,[CC_Level11]					
			,[CC_Level11_Description]		
			,[CostElement]					
			,[CostElementDescription]		
			,[CE_Level1]						
			,[CE_Level1_Description]			
			,[CE_Level2]						
			,[CE_Level2_Description]			
			,[CE_Level3]						
			,[CE_Level3_Description]			
			,[CE_Level4]						
			,[CE_Level4_Description]			
			,[CE_Level5]						
			,[CE_Level5_Description]			
			,[CE_Level6]						
			,[CE_Level6_Description]			
			,[CE_Level7]						
			,[CE_Level7_Description]			
			,[CE_Level8]						
			,[CE_Level8_Description]			
			,[CE_Level9]						
			,[CE_Level9_Description]			
			,[CE_Level10]					
			,[CE_Level10_Description]		
			,[CE_Level11]					
			,[CE_Level11_Description]		
			,[TranDetTimestamp]				
			,[LoadDate])
select		[CostTransactionDetailID]		
			,[Client]						
			,[ControllingArea]				
			,[DocumentNumber]				
			,[ObjectNumber]					
			,[GLAccount]						
			,[FinancialYear]					
			,[FinancialPeriod]				
			,[CompanyCode]					
			,[CostCentre]					
			,[CostCentreDescription]			
			,[CC_Level1]						
			,[CC_Level1_Description]			
			,[CC_Level2]						
			,[CC_Level2_Description]			
			,[CC_Level3]						
			,[CC_Level3_Description]			
			,[CC_Level4]						
			,[CC_Level4_Description]			
			,[CC_Level5]						
			,[CC_Level5_Description]			
			,[CC_Level6]						
			,[CC_Level6_Description]			
			,[CC_Level7]						
			,[CC_Level7_Description]			
			,[CC_Level8]						
			,[CC_Level8_Description]			
			,[CC_Level9]						
			,[CC_Level9_Description]			
			,[CC_Level10]					
			,[CC_Level10_Description]		
			,[CC_Level11]					
			,[CC_Level11_Description]		
			,[CostElement]					
			,[CostElementDescription]		
			,[CE_Level1]						
			,[CE_Level1_Description]			
			,[CE_Level2]						
			,[CE_Level2_Description]			
			,[CE_Level3]						
			,[CE_Level3_Description]			
			,[CE_Level4]						
			,[CE_Level4_Description]			
			,[CE_Level5]						
			,[CE_Level5_Description]			
			,[CE_Level6]						
			,[CE_Level6_Description]			
			,[CE_Level7]						
			,[CE_Level7_Description]			
			,[CE_Level8]						
			,[CE_Level8_Description]			
			,[CE_Level9]						
			,[CE_Level9_Description]			
			,[CE_Level10]					
			,[CE_Level10_Description]		
			,[CE_Level11]					
			,[CE_Level11_Description]		
			,[TranDetTimestamp]				
			,[LoadDate]
from #CTH