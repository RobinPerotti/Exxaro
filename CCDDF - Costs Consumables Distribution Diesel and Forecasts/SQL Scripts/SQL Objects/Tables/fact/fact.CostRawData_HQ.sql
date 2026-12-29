
set ansi_nulls on
go

set quoted_identifier on
go
-- drop table [fact].[CostTranHQ]
create table [fact].[CostTranHQ](
	[CostTranHQID]						bigint identity(1,1) primary key,
	[CostRawDataHQID]					bigint			not null,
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

create unique index idx_costtranhq_unique_CostTranHQid 
on [fact].[CostTranHQ] ([CostTranHQID])																									
																										
create nonclustered index incx_costtranhq_costrawdatacmid 			
on [fact].[CostTranHQ]([CostRawDataHQID])	

create nonclustered index incx_costtranhq_documentnumber 			
on [fact].[CostTranHQ]([DocumentNumber])

create nonclustered index incx_costtranhq_objectnumber 			
on [fact].[CostTranHQ]([ObjectNumber])

create nonclustered index incx_costtranhq_scenarioid 			
on [fact].[CostTranHQ]([ScenarioID])

create nonclustered index incx_costtranhq_scenario 			
on [fact].[CostTranHQ]([Scenario])

create nonclustered index incx_costtranhq_scenariosubid 			
on [fact].[CostTranHQ]([ScenarioSubID])

create nonclustered index incx_costtranhq_scenariosub 			
on [fact].[CostTranHQ]([ScenarioSub])

create nonclustered index incx_costtranhq_unitofmeasureid 			
on [fact].[CostTranHQ]([UnitOfMeasureID])

create nonclustered index incx_costtranhq_unitofmeasure 			
on [fact].[CostTranHQ]([UnitOfMeasure])

create nonclustered index incx_costtranhq_glaccount 			
on [fact].[CostTranHQ]([GLAccount])

create nonclustered index incx_costtranhq_companyid 			
on [fact].[CostTranHQ]([CompanyID])

create nonclustered index incx_costtranhq_companycode			
on [fact].[CostTranHQ]([CompanyCode])

create nonclustered index incx_costtranhq_company			
on [fact].[CostTranHQ]([Company])

create nonclustered index incx_costtranhq_businessunitid			
on [fact].[CostTranHQ]([BusinessUnitID])

create nonclustered index incx_costtranhq_businessunitcode			
on [fact].[CostTranHQ]([BusinessUnitCode])

create nonclustered index incx_costtranhq_businessunit			
on [fact].[CostTranHQ]([BusinessUnit])

create nonclustered index incx_costtranhq_cc_ce_id 			
on [fact].[CostTranHQ]([CC_CE_ID])

create nonclustered index incx_costtranhq_cc_ce_code			
on [fact].[CostTranHQ]([CC_CE_Code])

create nonclustered index incx_costtranhq_costcentreid			
on [fact].[CostTranHQ]([CostCentreID])

create nonclustered index incx_costtranhq_costcentre			
on [fact].[CostTranHQ]([CostCentre])

create nonclustered index incx_costtranhq_costcentredescription			
on [fact].[CostTranHQ]([CostCentreDescription])

create nonclustered index incx_costtranhq_cc_node			
on [fact].[CostTranHQ]([CC_Node])

create nonclustered index incx_costtranhq_cc_level1 			
on [fact].[CostTranHQ]([CC_Level1])

create nonclustered index incx_costtranhq_cc_level2 			
on [fact].[CostTranHQ]([CC_Level2])

create nonclustered index incx_costtranhq_cc_level3 			
on [fact].[CostTranHQ]([CC_Level3])

create nonclustered index incx_costtranhq_cc_level4 			
on [fact].[CostTranHQ]([CC_Level4])

create nonclustered index incx_costtranhq_cc_level5 			
on [fact].[CostTranHQ]([CC_Level5])

create nonclustered index incx_costtranhq_cc_level6 			
on [fact].[CostTranHQ]([CC_Level6])

create nonclustered index incx_costtranhq_cc_level7 			
on [fact].[CostTranHQ]([CC_Level7])

create nonclustered index incx_costtranhq_cc_level8 			
on [fact].[CostTranHQ]([CC_Level8])

create nonclustered index incx_costtranhq_cc_level9 			
on [fact].[CostTranHQ]([CC_Level9])

create nonclustered index incx_costtranhq_cc_level10 			
on [fact].[CostTranHQ]([CC_Level10])

create nonclustered index incx_costtranhq_cc_level11 			
on [fact].[CostTranHQ]([CC_Level11])

create nonclustered index incx_costtranhq_costelementid 			
on [fact].[CostTranHQ]([CostElementID])

create nonclustered index incx_costtranhq_costelement 			
on [fact].[CostTranHQ]([CostElement])

create nonclustered index incx_costtranhq_costelementdescription 			
on [fact].[CostTranHQ]([CostElementDescription])

create nonclustered index incx_costtranhq_ce_node 			
on [fact].[CostTranHQ]([CE_Node])

create nonclustered index incx_costtranhq_ce_level1			
on [fact].[CostTranHQ]([CE_Level1])

create nonclustered index incx_costtranhq_ce_level2			
on [fact].[CostTranHQ]([CE_Level2])

create nonclustered index incx_costtranhq_ce_level3			
on [fact].[CostTranHQ]([CE_Level3])

create nonclustered index incx_costtranhq_ce_level4			
on [fact].[CostTranHQ]([CE_Level4])

create nonclustered index incx_costtranhq_ce_level5			
on [fact].[CostTranHQ]([CE_Level5])

create nonclustered index incx_costtranhq_ce_level6			
on [fact].[CostTranHQ]([CE_Level6])

create nonclustered index incx_costtranhq_ce_level7			
on [fact].[CostTranHQ]([CE_Level7])

create nonclustered index incx_costtranhq_ce_level8			
on [fact].[CostTranHQ]([CE_Level8])

create nonclustered index incx_costtranhq_ce_level9			
on [fact].[CostTranHQ]([CE_Level9])

create nonclustered index incx_costtranhq_ce_level10 			
on [fact].[CostTranHQ]([CE_Level10])

create nonclustered index incx_costtranhq_ce_level11 			
on [fact].[CostTranHQ]([CE_Level11])

create nonclustered index incx_costtranhq_financialyear 			
on [fact].[CostTranHQ]([FinancialYear])

create nonclustered index incx_costtranhq_financialperiod 			
on [fact].[CostTranHQ]([FinancialPeriod])

create nonclustered index incx_costtranhq_costtrandate 			
on [fact].[CostTranHQ]([CostTranDate])

create nonclustered index incx_costtranhq_documentyear 			
on [fact].[CostTranHQ]([DocumentYear])

create nonclustered index incx_costtranhq_documentperiod 			
on [fact].[CostTranHQ]([DocumentPeriod])

create nonclustered index incx_costtranhq_documentdate 			
on [fact].[CostTranHQ]([DocumentDate])

create nonclustered index incx_costtranhq_currencyid 			
on [fact].[CostTranHQ]([CurrencyID])

create nonclustered index incx_costtranhq_currency 			
on [fact].[CostTranHQ]([Currency])
