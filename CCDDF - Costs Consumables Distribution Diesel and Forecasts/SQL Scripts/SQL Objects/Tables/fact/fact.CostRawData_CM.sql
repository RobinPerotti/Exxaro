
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
																										
create nonclustered index incx_costtrancm_costrawdatacmid 			
on [fact].[CostTranCM]([CostRawDataCMID])	

create nonclustered index incx_costtrancm_documentnumber 			
on [fact].[CostTranCM]([DocumentNumber])

create nonclustered index incx_costtrancm_objectnumber 			
on [fact].[CostTranCM]([ObjectNumber])

create nonclustered index incx_costtrancm_scenarioid 			
on [fact].[CostTranCM]([ScenarioID])

create nonclustered index incx_costtrancm_scenario 			
on [fact].[CostTranCM]([Scenario])

create nonclustered index incx_costtrancm_scenariosubid 			
on [fact].[CostTranCM]([ScenarioSubID])

create nonclustered index incx_costtrancm_scenariosub 			
on [fact].[CostTranCM]([ScenarioSub])

create nonclustered index incx_costtrancm_unitofmeasureid 			
on [fact].[CostTranCM]([UnitOfMeasureID])

create nonclustered index incx_costtrancm_unitofmeasure 			
on [fact].[CostTranCM]([UnitOfMeasure])

create nonclustered index incx_costtrancm_glaccount 			
on [fact].[CostTranCM]([GLAccount])

create nonclustered index incx_costtrancm_companyid 			
on [fact].[CostTranCM]([CompanyID])

create nonclustered index incx_costtrancm_companycode			
on [fact].[CostTranCM]([CompanyCode])

create nonclustered index incx_costtrancm_company			
on [fact].[CostTranCM]([Company])

create nonclustered index incx_costtrancm_businessunitid			
on [fact].[CostTranCM]([BusinessUnitID])

create nonclustered index incx_costtrancm_businessunitcode			
on [fact].[CostTranCM]([BusinessUnitCode])

create nonclustered index incx_costtrancm_businessunit			
on [fact].[CostTranCM]([BusinessUnit])

create nonclustered index incx_costtrancm_cc_ce_id 			
on [fact].[CostTranCM]([CC_CE_ID])

create nonclustered index incx_costtrancm_cc_ce_code			
on [fact].[CostTranCM]([CC_CE_Code])

create nonclustered index incx_costtrancm_costcentreid			
on [fact].[CostTranCM]([CostCentreID])

create nonclustered index incx_costtrancm_costcentre			
on [fact].[CostTranCM]([CostCentre])

create nonclustered index incx_costtrancm_costcentredescription			
on [fact].[CostTranCM]([CostCentreDescription])

create nonclustered index incx_costtrancm_cc_node			
on [fact].[CostTranCM]([CC_Node])

create nonclustered index incx_costtrancm_cc_level1 			
on [fact].[CostTranCM]([CC_Level1])

create nonclustered index incx_costtrancm_cc_level2 			
on [fact].[CostTranCM]([CC_Level2])

create nonclustered index incx_costtrancm_cc_level3 			
on [fact].[CostTranCM]([CC_Level3])

create nonclustered index incx_costtrancm_cc_level4 			
on [fact].[CostTranCM]([CC_Level4])

create nonclustered index incx_costtrancm_cc_level5 			
on [fact].[CostTranCM]([CC_Level5])

create nonclustered index incx_costtrancm_cc_level6 			
on [fact].[CostTranCM]([CC_Level6])

create nonclustered index incx_costtrancm_cc_level7 			
on [fact].[CostTranCM]([CC_Level7])

create nonclustered index incx_costtrancm_cc_level8 			
on [fact].[CostTranCM]([CC_Level8])

create nonclustered index incx_costtrancm_cc_level9 			
on [fact].[CostTranCM]([CC_Level9])

create nonclustered index incx_costtrancm_cc_level10 			
on [fact].[CostTranCM]([CC_Level10])

create nonclustered index incx_costtrancm_cc_level11 			
on [fact].[CostTranCM]([CC_Level11])

create nonclustered index incx_costtrancm_costelementid 			
on [fact].[CostTranCM]([CostElementID])

create nonclustered index incx_costtrancm_costelement 			
on [fact].[CostTranCM]([CostElement])

create nonclustered index incx_costtrancm_costelementdescription 			
on [fact].[CostTranCM]([CostElementDescription])

create nonclustered index incx_costtrancm_ce_node 			
on [fact].[CostTranCM]([CE_Node])

create nonclustered index incx_costtrancm_ce_level1			
on [fact].[CostTranCM]([CE_Level1])

create nonclustered index incx_costtrancm_ce_level2			
on [fact].[CostTranCM]([CE_Level2])

create nonclustered index incx_costtrancm_ce_level3			
on [fact].[CostTranCM]([CE_Level3])

create nonclustered index incx_costtrancm_ce_level4			
on [fact].[CostTranCM]([CE_Level4])

create nonclustered index incx_costtrancm_ce_level5			
on [fact].[CostTranCM]([CE_Level5])

create nonclustered index incx_costtrancm_ce_level6			
on [fact].[CostTranCM]([CE_Level6])

create nonclustered index incx_costtrancm_ce_level7			
on [fact].[CostTranCM]([CE_Level7])

create nonclustered index incx_costtrancm_ce_level8			
on [fact].[CostTranCM]([CE_Level8])

create nonclustered index incx_costtrancm_ce_level9			
on [fact].[CostTranCM]([CE_Level9])

create nonclustered index incx_costtrancm_ce_level10 			
on [fact].[CostTranCM]([CE_Level10])

create nonclustered index incx_costtrancm_ce_level11 			
on [fact].[CostTranCM]([CE_Level11])

create nonclustered index incx_costtrancm_financialyear 			
on [fact].[CostTranCM]([FinancialYear])

create nonclustered index incx_costtrancm_financialperiod 			
on [fact].[CostTranCM]([FinancialPeriod])

create nonclustered index incx_costtrancm_costtrandate 			
on [fact].[CostTranCM]([CostTranDate])

create nonclustered index incx_costtrancm_documentyear 			
on [fact].[CostTranCM]([DocumentYear])

create nonclustered index incx_costtrancm_documentperiod 			
on [fact].[CostTranCM]([DocumentPeriod])

create nonclustered index incx_costtrancm_documentdate 			
on [fact].[CostTranCM]([DocumentDate])

create nonclustered index incx_costtrancm_currencyid 			
on [fact].[CostTranCM]([CurrencyID])

create nonclustered index incx_costtrancm_currency 			
on [fact].[CostTranCM]([Currency])
