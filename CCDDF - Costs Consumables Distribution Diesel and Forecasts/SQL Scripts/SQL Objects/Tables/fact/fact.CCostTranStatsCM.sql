
set ansi_nulls on
go

set quoted_identifier on
go
-- drop table [fact].[CostTranStatsCM]
create table [fact].[CostTranStatsCM](
	[CostTranStatsCMID]				bigint identity(1,1) primary key,		     						
   [ScenarioID]						bigint			null,          	
   [Scenario]							nvarchar(20)	null,	
   [ScenarioSubID]					bigint			null,
   [ScenarioSub]						nvarchar(20)	null,	
   [TranDetVersion]					nvarchar(3)		null,                                                                  
   [CompanyID]							bigint			null,	
   [Company]							nvarchar(255)	null,	
   [BusinessUnitID]					bigint			null,	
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
   [FinancialPeriod]					int				null,
   [CostTranDate]						date				null,	
   [DocumentDate]						date				null,					 
   [Amount]								decimal(28,2)	default 0,	
   [Actual]								decimal(28,2)	default 0,	
   [Budget]								decimal(28,2)	default 0,	
   [Forecast]							decimal(28,2)	default 0,	   
   [Grouping]							nvarchar(20)	null,						 
   [SourceTables]						nvarchar(255)	null,						 		
   [LoadDateTime]						datetime			default getdate(),	
) on [PRIMARY]																						
go																										

create unique index idx_costtranstatscm_unique_costtranstatscmid 
on [fact].[CostTranStatsCM] ([CostTranStatsCMID])																									

create nonclustered index incx_costtranstatscm_scenarioid 			
on [fact].[CostTranStatsCM]([ScenarioID])

create nonclustered index incx_costtranstatscm_scenariosubid 			
on [fact].[CostTranStatsCM]([ScenarioSubID])

create nonclustered index incx_costtranstatscm_companyid 			
on [fact].[CostTranStatsCM]([CompanyID])

create nonclustered index incx_costtranstatscm_businessunitid			
on [fact].[CostTranStatsCM]([BusinessUnitID])

create nonclustered index incx_costtranstatscm_cc_ce_id 			
on [fact].[CostTranStatsCM]([CC_CE_ID])

create nonclustered index incx_costtranstatscm_costcentreid			
on [fact].[CostTranStatsCM]([CostCentreID])

create nonclustered index incx_costtranstatscm_cc_node			
on [fact].[CostTranStatsCM]([CC_Node])

create nonclustered index incx_costtranstatscm_cc_level1 			
on [fact].[CostTranStatsCM]([CC_Level1])

create nonclustered index incx_costtranstatscm_cc_level2 			
on [fact].[CostTranStatsCM]([CC_Level2])

create nonclustered index incx_costtranstatscm_cc_level3 			
on [fact].[CostTranStatsCM]([CC_Level3])

create nonclustered index incx_costtranstatscm_cc_level4 			
on [fact].[CostTranStatsCM]([CC_Level4])

create nonclustered index incx_costtranstatscm_cc_level5 			
on [fact].[CostTranStatsCM]([CC_Level5])

create nonclustered index incx_costtranstatscm_cc_level6 			
on [fact].[CostTranStatsCM]([CC_Level6])

create nonclustered index incx_costtranstatscm_cc_level7 			
on [fact].[CostTranStatsCM]([CC_Level7])

create nonclustered index incx_costtranstatscm_costelement 			
on [fact].[CostTranStatsCM]([CostElement])

create nonclustered index incx_costtranstatscm_costelementdescription 			
on [fact].[CostTranStatsCM]([CostElementDescription])

create nonclustered index incx_costtranstatscm_ce_node 			
on [fact].[CostTranStatsCM]([CE_Node])

create nonclustered index incx_costtranstatscm_ce_level1			
on [fact].[CostTranStatsCM]([CE_Level1])

create nonclustered index incx_costtranstatscm_ce_level2			
on [fact].[CostTranStatsCM]([CE_Level2])

create nonclustered index incx_costtranstatscm_ce_level3			
on [fact].[CostTranStatsCM]([CE_Level3])

create nonclustered index incx_costtranstatscm_ce_level4			
on [fact].[CostTranStatsCM]([CE_Level4])

create nonclustered index incx_costtranstatscm_ce_level5			
on [fact].[CostTranStatsCM]([CE_Level5])

create nonclustered index incx_costtranstatscm_ce_level6			
on [fact].[CostTranStatsCM]([CE_Level6])

create nonclustered index incx_costtranstatscm_ce_level7			
on [fact].[CostTranStatsCM]([CE_Level7])

create nonclustered index incx_costtranstatscm_financialyear 			
on [fact].[CostTranStatsCM]([FinancialYear])

create nonclustered index incx_costtranstatscm_financialperiod 			
on [fact].[CostTranStatsCM]([FinancialPeriod])

create nonclustered index incx_costtranstatscm_costtrandate 			
on [fact].[CostTranStatsCM]([CostTranDate])

create nonclustered index incx_costtranstatscm_documentdate 			
on [fact].[CostTranStatsCM]([DocumentDate])
