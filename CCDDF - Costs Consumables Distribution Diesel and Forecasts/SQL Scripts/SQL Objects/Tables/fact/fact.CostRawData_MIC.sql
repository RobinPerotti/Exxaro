
set ansi_nulls on
go

set quoted_identifier on
go
-- drop table [fact].[CostTranMIC]
create table [fact].[CostTranMIC](
	[CostTranMICID]					bigint identity(1,1) primary key,
	[CostRawDataMICID]				bigint			not null,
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

create unique index idx_costtranmic_unique_CostTranmicid 
on [fact].[CostTranMIC] ([CostTranMICID])																									
																										
create nonclustered index incx_costtranmic_costrawdatacmid 			
on [fact].[CostTranMIC]([CostRawDataMICID])	

create nonclustered index incx_costtranmic_documentnumber 			
on [fact].[CostTranMIC]([DocumentNumber])

create nonclustered index incx_costtranmic_objectnumber 			
on [fact].[CostTranMIC]([ObjectNumber])

create nonclustered index incx_costtranmic_scenarioid 			
on [fact].[CostTranMIC]([ScenarioID])

create nonclustered index incx_costtranmic_scenario 			
on [fact].[CostTranMIC]([Scenario])

create nonclustered index incx_costtranmic_scenariosubid 			
on [fact].[CostTranMIC]([ScenarioSubID])

create nonclustered index incx_costtranmic_scenariosub 			
on [fact].[CostTranMIC]([ScenarioSub])

create nonclustered index incx_costtranmic_unitofmeasureid 			
on [fact].[CostTranMIC]([UnitOfMeasureID])

create nonclustered index incx_costtranmic_unitofmeasure 			
on [fact].[CostTranMIC]([UnitOfMeasure])

create nonclustered index incx_costtranmic_glaccount 			
on [fact].[CostTranMIC]([GLAccount])

create nonclustered index incx_costtranmic_companyid 			
on [fact].[CostTranMIC]([CompanyID])

create nonclustered index incx_costtranmic_companycode			
on [fact].[CostTranMIC]([CompanyCode])

create nonclustered index incx_costtranmic_company			
on [fact].[CostTranMIC]([Company])

create nonclustered index incx_costtranmic_businessunitid			
on [fact].[CostTranMIC]([BusinessUnitID])

create nonclustered index incx_costtranmic_businessunitcode			
on [fact].[CostTranMIC]([BusinessUnitCode])

create nonclustered index incx_costtranmic_businessunit			
on [fact].[CostTranMIC]([BusinessUnit])

create nonclustered index incx_costtranmic_cc_ce_id 			
on [fact].[CostTranMIC]([CC_CE_ID])

create nonclustered index incx_costtranmic_cc_ce_code			
on [fact].[CostTranMIC]([CC_CE_Code])

create nonclustered index incx_costtranmic_costcentreid			
on [fact].[CostTranMIC]([CostCentreID])

create nonclustered index incx_costtranmic_costcentre			
on [fact].[CostTranMIC]([CostCentre])

create nonclustered index incx_costtranmic_costcentredescription			
on [fact].[CostTranMIC]([CostCentreDescription])

create nonclustered index incx_costtranmic_cc_node			
on [fact].[CostTranMIC]([CC_Node])

create nonclustered index incx_costtranmic_cc_level1 			
on [fact].[CostTranMIC]([CC_Level1])

create nonclustered index incx_costtranmic_cc_level2 			
on [fact].[CostTranMIC]([CC_Level2])

create nonclustered index incx_costtranmic_cc_level3 			
on [fact].[CostTranMIC]([CC_Level3])

create nonclustered index incx_costtranmic_cc_level4 			
on [fact].[CostTranMIC]([CC_Level4])

create nonclustered index incx_costtranmic_cc_level5 			
on [fact].[CostTranMIC]([CC_Level5])

create nonclustered index incx_costtranmic_cc_level6 			
on [fact].[CostTranMIC]([CC_Level6])

create nonclustered index incx_costtranmic_cc_level7 			
on [fact].[CostTranMIC]([CC_Level7])

create nonclustered index incx_costtranmic_cc_level8 			
on [fact].[CostTranMIC]([CC_Level8])

create nonclustered index incx_costtranmic_cc_level9 			
on [fact].[CostTranMIC]([CC_Level9])

create nonclustered index incx_costtranmic_cc_level10 			
on [fact].[CostTranMIC]([CC_Level10])

create nonclustered index incx_costtranmic_cc_level11 			
on [fact].[CostTranMIC]([CC_Level11])

create nonclustered index incx_costtranmic_costelementid 			
on [fact].[CostTranMIC]([CostElementID])

create nonclustered index incx_costtranmic_costelement 			
on [fact].[CostTranMIC]([CostElement])

create nonclustered index incx_costtranmic_costelementdescription 			
on [fact].[CostTranMIC]([CostElementDescription])

create nonclustered index incx_costtranmic_ce_node 			
on [fact].[CostTranMIC]([CE_Node])

create nonclustered index incx_costtranmic_ce_level1			
on [fact].[CostTranMIC]([CE_Level1])

create nonclustered index incx_costtranmic_ce_level2			
on [fact].[CostTranMIC]([CE_Level2])

create nonclustered index incx_costtranmic_ce_level3			
on [fact].[CostTranMIC]([CE_Level3])

create nonclustered index incx_costtranmic_ce_level4			
on [fact].[CostTranMIC]([CE_Level4])

create nonclustered index incx_costtranmic_ce_level5			
on [fact].[CostTranMIC]([CE_Level5])

create nonclustered index incx_costtranmic_ce_level6			
on [fact].[CostTranMIC]([CE_Level6])

create nonclustered index incx_costtranmic_ce_level7			
on [fact].[CostTranMIC]([CE_Level7])

create nonclustered index incx_costtranmic_ce_level8			
on [fact].[CostTranMIC]([CE_Level8])

create nonclustered index incx_costtranmic_ce_level9			
on [fact].[CostTranMIC]([CE_Level9])

create nonclustered index incx_costtranmic_ce_level10 			
on [fact].[CostTranMIC]([CE_Level10])

create nonclustered index incx_costtranmic_ce_level11 			
on [fact].[CostTranMIC]([CE_Level11])

create nonclustered index incx_costtranmic_financialyear 			
on [fact].[CostTranMIC]([FinancialYear])

create nonclustered index incx_costtranmic_financialperiod 			
on [fact].[CostTranMIC]([FinancialPeriod])

create nonclustered index incx_costtranmic_costtrandate 			
on [fact].[CostTranMIC]([CostTranDate])

create nonclustered index incx_costtranmic_documentyear 			
on [fact].[CostTranMIC]([DocumentYear])

create nonclustered index incx_costtranmic_documentperiod 			
on [fact].[CostTranMIC]([DocumentPeriod])

create nonclustered index incx_costtranmic_documentdate 			
on [fact].[CostTranMIC]([DocumentDate])

create nonclustered index incx_costtranmic_currencyid 			
on [fact].[CostTranMIC]([CurrencyID])

create nonclustered index incx_costtranmic_currency 			
on [fact].[CostTranMIC]([Currency])
