
set ansi_nulls on
go

set quoted_identifier on
go
-- drop table [fact].[CostTranCM]
create table [fact].[CostTranCM](
	[CostTranCMID]						bigint identity(1,1) primary key,
	[CostRawDataCMID]					bigint			not null,
   [ControllingArea]             nvarchar(4) 	null,                             					
   [DocumentNumber]					nvarchar(10)	null,                                         					
   [ObjectNumber]						nvarchar(25)	null,        						
   [LedgerNumber]						nvarchar(2) 	null,         						
   [FunctionalArea]					nvarchar(16)	null,         						
   [ScenarioID]						bigint			null,          	
   [Scenario]							nvarchar(20)	null,	
   [ScenarioSubID]					bigint			null,
   [ScenarioSub]						nvarchar(20)	null,	
   [ValueTypeCode]					nvarchar(2)		null,
   [TranDetVersion]					nvarchar(3)		null,                                                                  
   [BusinessTransaction]			nvarchar(4)		null,						                             
   [ValueTypeReporting]				nvarchar(3)		null,						                             
   [MeasureTypeReporting]			nvarchar(6)		null,						                             
   [ValueTypeDetailReporting]		nvarchar(2)		null,						                             
   [StatisticsID]						nvarchar(1)		null,						                             
   [ValuationView]					nvarchar(1)		null,						                             
   [DebitCredit]						nvarchar(1)		null,						                             
   [DebitType]							nvarchar(1)		null,						                             
   [Segment]							nvarchar(10)	null,						                             
   [Fund]								nvarchar(10)	null,						                             
   [Grant]								nvarchar(20)	null,						                             
   [BudgetPeriod]						nvarchar(10)	null,						                             
   [PeriodBlock]						int				null,						                             
   [UnitOfMeasureID]					bigint      	null,		
   [UnitOfMeasure]					nvarchar(50)	null,	
   [GLAccount]							nvarchar(10)	null,	
   [CompanyID]							bigint			null,	
   [CompanyCode]						nvarchar(4)		null,	
   [Company]							nvarchar(255)	null,	
   [BusinessUnitID]					bigint			null,	
   [BusinessUnitCode]				nvarchar(4)		null,	
   [BusinessUnit]						nvarchar(255)	null,	
   [CC_CE_ID]							bigint			null,
   [CC_CE_Code]						nvarchar(255)	null,
   [CostCentreID]						bigint			null,
   [CostCentre]						nvarchar(50)	null,
   [CostCentreDescription]			nvarchar(255)	null,
   [CC_Node]							nvarchar(50)	null,
   [CC_Level1]							nvarchar(50)	null,
   [CC_Level1_Description]			nvarchar(255)	null,
   [CC_Level2]							nvarchar(50)	null,
   [CC_Level2_Description]			nvarchar(255)	null,
   [CC_Level3]							nvarchar(50)	null,
   [CC_Level3_Description]			nvarchar(255)	null,
   [CC_Level4]							nvarchar(50)	null,
   [CC_Level4_Description]			nvarchar(255)	null,
   [CC_Level5]							nvarchar(50)	null,
   [CC_Level5_Description]			nvarchar(255)	null,
   [CC_Level6]							nvarchar(50)	null,
   [CC_Level6_Description]			nvarchar(255)	null,
   [CC_Level7]							nvarchar(50)	null,
   [CC_Level7_Description]			nvarchar(255)	null,
   [CC_Level8]							nvarchar(50)	null,
   [CC_Level8_Description]			nvarchar(255)	null,
   [CC_Level9]							nvarchar(50)	null,
   [CC_Level9_Description]			nvarchar(255)	null,
   [CC_Level10]						nvarchar(50)	null,
   [CC_Level10_Description]		nvarchar(255)	null,
   [CC_Level11]						nvarchar(50)	null,
   [CC_Level11_Description]		nvarchar(255)	null,
   [CostElementID]					bigint			null,
   [CostElement]						nvarchar(50)	null,
   [CostElementDescription]		nvarchar(255)	null,
   [CE_Node]							nvarchar(50)	null,
   [CE_Level1]							nvarchar(50)	null,
   [CE_Level1_Description]			nvarchar(255)	null,
   [CE_Level2]							nvarchar(50)	null,
   [CE_Level2_Description]			nvarchar(255)	null,
   [CE_Level3]							nvarchar(50)	null,
   [CE_Level3_Description]			nvarchar(255)	null,
   [CE_Level4]							nvarchar(50)	null,
   [CE_Level4_Description]			nvarchar(255)	null,
   [CE_Level5]							nvarchar(50)	null,
   [CE_Level5_Description]			nvarchar(255)	null,
   [CE_Level6]							nvarchar(50)	null,
   [CE_Level6_Description]			nvarchar(255)	null,
   [CE_Level7]							nvarchar(50)	null,
   [CE_Level7_Description]			nvarchar(255)	null,
   [CE_Level8]							nvarchar(50)	null,
   [CE_Level8_Description]			nvarchar(255)	null,
   [CE_Level9]							nvarchar(50)	null,
   [CE_Level9_Description]			nvarchar(255)	null,
   [CE_Level10]						nvarchar(50)	null,
   [CE_Level10_Description]		nvarchar(255)	null,
   [CE_Level11]						nvarchar(50)	null,
   [CE_Level11_Description]		nvarchar(255)	null,
   [FinancialYear]					int				null,
   [FinancialYearTxt]				nvarchar(4)		null,
   [FinancialPeriod]					int				null,
   [FinancialPeriodTxt]				nvarchar(2)		null,
   [FinancialMonthShort]			nvarchar(3)		null,
   [YYYYMM]								int				null,
   [CostTranDate]						date				null,	
   [DocumentYear]						int				null,
   [DocumentPeriod]					int				null,
   [DocumentDate]						date				null,
   [ProcessingDate]					date				null,
   [SystemDate]						date				null,
   [CurrencyID]						bigint		   null,	
   [Currency]							nvarchar(5)		null,						 
   [Amount]								decimal(28,2)	default 0,				 
   [Quantity]							decimal(28,2)	default 0,				 
   [Narration]							nvarchar(255)	null,						 
   [Grouping]							nvarchar(20)	null,						 
   [SourceTables]						nvarchar(255)	null,						 
   [TranDetTimestamp]				numeric(28,0)	null,						
   [LoadDateTime]						datetime			default getdate(),	
) on [PRIMARY]																						
go																										

create unique index idx_costtrancm_unique_costtrancmid 
on [fact].[CostTranCM] ([CostTranCMID])																									
																										
create nonclustered index incx_costtrancm_documentnumber 			
on [fact].[CostTranCM]([DocumentNumber])

create nonclustered index incx_costtrancm_scenarioid 			
on [fact].[CostTranCM]([ScenarioID])

create nonclustered index incx_costtrancm_companyid 			
on [fact].[CostTranCM]([CompanyID])

create nonclustered index incx_costtrancm_businessunitid			
on [fact].[CostTranCM]([BusinessUnitID])

create nonclustered index incx_costtrancm_cc_ce_id 			
on [fact].[CostTranCM]([CC_CE_ID])

create nonclustered index incx_costtrancm_costcentreid			
on [fact].[CostTranCM]([CostCentreID])

create nonclustered index incx_costtrancm_costelementid 			
on [fact].[CostTranCM]([CostElementID])

create nonclustered index incx_costtrancm_financialyear 			
on [fact].[CostTranCM]([FinancialYear])





