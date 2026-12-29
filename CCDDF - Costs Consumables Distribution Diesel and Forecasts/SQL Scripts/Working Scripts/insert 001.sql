USE [RDM_Finance]
GO

/****** Object:  Table [staging].[CostTransactionDetail]    Script Date: 2026/10/06 00:49:29 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [staging].[CostTransactionDetail](
	[CostTransactionDetailID]	[bigint] identity(1,1) primary key,
	[Client]					[nvarchar](3)		null,
	[ControllingArea]			[nvarchar](4)		null,
	[DocumentNumber]			[nvarchar](10)		null,
	[ObjectNumber]				[nvarchar](25)		null,
	[LedgerNumber]				[nvarchar](2)		null,
	[FunctionalArea]			[nvarchar](16)		null,
	[Scenario]					[nvarchar](8)		null,
	[ValueTypeCode]				[nvarchar](2)		null,
	[TranDetVersion]			[nvarchar](3)		null,
	[BusinessTransaction]		[nvarchar](4)		null,
	[ValueTypeReporting]		[nvarchar](3)		null,
	[MeasureTypeReporting]		[nvarchar](6)		null,
	[ValueTypeDetailReporting]	[nvarchar](2)		null,
	[StatisticsID]				[nvarchar](1)		null,
	[ValuationView]				[nvarchar](1)		null,
	[DebitCredit]				[nvarchar](1)		null,
	[DebitType]					[nvarchar](1)		null,
	[Segment]					[nvarchar](10)		null,
	[Fund]						[nvarchar](10)		null,
	[Grant]						[nvarchar](20)		null,
	[BudgetPeriod]				[nvarchar](10)		null,
	[PeriodBlock]				[int]				null,
	[UnitOfMeasure]				[nvarchar](3)		null,
	[GLAccount]					[nvarchar](10)		null,
	[FinancialYear]				[nvarchar](4)		null,
	[FinancialPeriod]			[int]				null,
	[FinancialMonthShort]		[nvarchar](3)		null,
	[DocumentDate]				[date]				null,
	[DocumentYear]				[nvarchar](4)		null,
	[DocumentPeriod]			[int]				null,
	[ProcessingDate]			[date]				null,
	[SystemDate]				[date]				null,
	[Currency]					[nvarchar](5)		null,
	[Amount]					[decimal](28, 2)	default 0,
	[Quantity]					[decimal](28, 2)	default 0,
	[Narration]					[nvarchar](50)		null,
	[CompanyCode]				[nvarchar](4)		null,
	[CostCentre]				[nvarchar](20)		null,
	[CostElement]				[nvarchar](20)		null,
	[TranDetTimestamp]			[decimal](28, 0)	null,
	[LoadDate]					[datetime]			default getdate()
) ON [PRIMARY]
GO


SET IDENTITY_INSERT [staging].[CostTransactionDetail] ON;

insert into [staging].[CostTransactionDetail]  (
		[CostTransactionDetailID]	
		,[Client]					
		,[ControllingArea]			
		,[DocumentNumber]			
		,[ObjectNumber]				
		,[LedgerNumber]				
		,[FunctionalArea]			
		,[Scenario]					
		,[ValueTypeCode]				
		,[TranDetVersion]			
		,[BusinessTransaction]		
		,[ValueTypeReporting]		
		,[MeasureTypeReporting]		
		,[ValueTypeDetailReporting]	
		,[StatisticsID]				
		,[ValuationView]				
		,[DebitCredit]				
		,[DebitType]					
		,[Segment]					
		,[Fund]						
		,[Grant]						
		,[BudgetPeriod]				
		,[PeriodBlock]				
		,[UnitOfMeasure]				
		,[GLAccount]					
		,[FinancialYear]				
		,[FinancialPeriod]			
		,[FinancialMonthShort]		
		,[DocumentDate]				
		,[DocumentYear]				
		,[DocumentPeriod]			
		,[ProcessingDate]			
		,[SystemDate]				
		,[Currency]					
		,[Amount]					
		,[Quantity]					
		,[Narration]					
		,[CompanyCode]				
		,[CostCentre]				
		,[CostElement]				
		,[TranDetTimestamp]			
		,[LoadDate])
select [CostTransactionDetailID]	
		,[Client]					
		,[ControllingArea]			
		,[DocumentNumber]			
		,[ObjectNumber]				
		,[LedgerNumber]				
		,[FunctionalArea]			
		,[Scenario]					
		,[ValueTypeCode]				
		,[TranDetVersion]			
		,[BusinessTransaction]		
		,[ValueTypeReporting]		
		,[MeasureTypeReporting]		
		,[ValueTypeDetailReporting]	
		,[StatisticsID]				
		,[ValuationView]				
		,[DebitCredit]				
		,[DebitType]					
		,[Segment]					
		,[Fund]						
		,[Grant]						
		,[BudgetPeriod]				
		,[PeriodBlock]				
		,[UnitOfMeasure]				
		,[GLAccount]					
		,[FinancialYear]				
		,[FinancialPeriod]			
		,[FinancialMonthShort]		
		,[DocumentDate]				
		,[DocumentYear]				
		,[DocumentPeriod]			
		,[ProcessingDate]			
		,[SystemDate]				
		,[Currency]					
		,[Amount]					
		,[Quantity]					
		,[Narration]					
		,[CompanyCode]				
		,[CostCentre]				
		,[CostElement]				
		,[TranDetTimestamp]			
		,[LoadDate]
from #CTD