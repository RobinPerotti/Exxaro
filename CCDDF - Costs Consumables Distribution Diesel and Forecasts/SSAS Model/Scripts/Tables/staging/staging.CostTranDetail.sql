
set ansi_nulls on
go

set quoted_identifier on
go

create table [staging].[CostTranDetail](
	[CostTranDetailID]				bigint identity(1,1) primary key,
	[Client]                      nvarchar(3)			null,
	[ControllingArea]             nvarchar(4)			null,
	[DocumentNumber]              nvarchar(10)		null,
	[ObjectNumber]                nvarchar(25)		null,
	[LedgerNumber]                nvarchar(2)			null,
	[FunctionalArea]              nvarchar(16)		null,
	[Scenario]							nvarchar(8)			null,
	[ValueTypeCode]               nvarchar(2)			null,
	[TranDetVersion]              nvarchar(3)			null,
	[BusinessTransaction]         nvarchar(4)			null,
	[ValueTypeReporting]          nvarchar(3)			null,
	[MeasureTypeReporting]        nvarchar(6)			null,
	[ValueTypeDetailReporting]    nvarchar(2)			null,
	[StatisticsID]                nvarchar(1)			null,
	[ValuationView]               nvarchar(1)			null,
	[DebitCredit]                 nvarchar(1)			null,
	[DebitType]                   nvarchar(1)			null,
	[Segment]                     nvarchar(10)		null,
	[Fund]                        nvarchar(10)		null,
	[Grant]                       nvarchar(20)		null,
	[BudgetPeriod]                nvarchar(10)		null,
	[PeriodBlock]                 int					null,
	[UnitOfMeasure]               nvarchar(3)			null,
	[GLAccount]                   nvarchar(10)		null,
	[FinancialYear]               int					null,
	[FinancialYearTxt]				nvarchar(4)			null,
	[FinancialPeriod]             int					NULL,
	[FinancialPeriodTxt]				nvarchar(2)			null,
	[YYYYMM]								int					null,
	[CostTranDate]						date					null,		-- first of Financial Year Financial Period
	[FinancialMonthShort]         nvarchar(3)			NULL,
	[DocumentDate]                date					NULL,
	[DocumentYear]                nvarchar(4)			NULL,
	[DocumentPeriod]              int					NULL,
	[ProcessingDate]              date					NULL,
	[SystemDate]                  date					NULL,
	[Currency]                    nvarchar(5)			NULL,
	[Amount]                      decimal(28, 2)		default 0,
	[Quantity]                    decimal(28, 2)		default 0,
	[Narration]                   nvarchar(50)		NULL,
	[CompanyCode]                 nvarchar(4)			NULL,
	[BU]									nvarchar(4)			null,
	[CC-CE_Code]						nvarchar(50)		null,			-- CostCentreCode + '-' + Cost Element Code
	[CostCentre]						nvarchar(50)		null,
	[CostCentreDescription]			nvarchar(50)		null,
	[CC_Level1]							nvarchar(50)		null,
	[CC_Level1_Description]			nvarchar(50)		null,
	[CC_Level2]							nvarchar(50)		null,
	[CC_Level2_Description]			nvarchar(50)		null,
	[CC_Level3]							nvarchar(50)		null,
	[CC_Level3_Description]			nvarchar(50)		null,
	[CC_Level4]							nvarchar(50)		null,
	[CC_Level4_Description]			nvarchar(50)		null,
	[CC_Level5]							nvarchar(50)		null,
	[CC_Level5_Description]			nvarchar(50)		null,
	[CC_Level6]							nvarchar(50)		null,
	[CC_Level6_Description]			nvarchar(50)		null,
	[CC_Level7]							nvarchar(50)		null,
	[CC_Level7_Description]			nvarchar(50)		null,
	[CC_Level8]							nvarchar(50)		null,
	[CC_Level8_Description]			nvarchar(50)		null,
	[CC_Level9]							nvarchar(50)		null,
	[CC_Level9_Description]			nvarchar(50)		null,
	[CC_Level10]						nvarchar(50)		null,
	[CC_Level10_Description]		nvarchar(50)		null,
	[CC_Level11]						nvarchar(50)		null,
	[CC_Level11_Description]		nvarchar(50)		null,
	[CostElement]						nvarchar(50)		null,
	[CostElementDescription]		nvarchar(50)		null,
	[CE_Level1]							nvarchar(50)		null,
	[CE_Level1_Description]			nvarchar(50)		null,
	[CE_Level2]							nvarchar(50)		null,
	[CE_Level2_Description]			nvarchar(50)		null,
	[CE_Level3]							nvarchar(50)		null,
	[CE_Level3_Description]			nvarchar(50)		null,
	[CE_Level4]							nvarchar(50)		null,
	[CE_Level4_Description]			nvarchar(50)		null,
	[CE_Level5]							nvarchar(50)		null,
	[CE_Level5_Description]			nvarchar(50)		null,
	[CE_Level6]							nvarchar(50)		null,
	[CE_Level6_Description]			nvarchar(50)		null,
	[CE_Level7]							nvarchar(50)		null,
	[CE_Level7_Description]			nvarchar(50)		null,
	[CE_Level8]							nvarchar(50)		null,
	[CE_Level8_Description]			nvarchar(50)		null,
	[CE_Level9]							nvarchar(50)		null,
	[CE_Level9_Description]			nvarchar(50)		null,
	[CE_Level10]						nvarchar(50)		null,
	[CE_Level10_Description]		nvarchar(50)		null,
	[CE_Level11]						nvarchar(50)		null,
	[CE_Level11_Description]		nvarchar(50)		null,
	[TranDetTimestamp]				numeric(28,0)		null,
	[LoadDate]							datetime				null,
	[ScenarioID]						bigint				null,
	[CompanyID]							bigint				null,
	[BusinessUnitID]					bigint				null,
	[CostCentreID]						bigint				null,
	[CostElementID]					bigint				null,
	[CC_CE_ID]							bigint				null,
)

create unique index idx_costtrandetail_unique_costtrandetailid
on [staging].[CostTranDetail] ([CostTranDetailID])

create nonclustered index incx_costtrandetail_documentnumber
on [staging].[CostTranDetail] ([DocumentNumber])

create nonclustered index incx_costtrandetail_objectnumber
on [staging].[CostTranDetail] ([ObjectNumber])  

create nonclustered index incx_costtrandetail_ledgernumber
on [staging].[CostTranDetail] ([LedgerNumber])  

create nonclustered index incx_costtrandetail_functionalarea
on [staging].[CostTranDetail] ([FunctionalArea])

create nonclustered index incx_costtrandetail_scenario
on [staging].[CostTranDetail] ([Scenario])		

create nonclustered index incx_costtrandetail_valuetypecode
on [staging].[CostTranDetail] ([ValueTypeCode]) 

create nonclustered index incx_costtrandetail_financialyear
on [staging].[CostTranDetail] ([FinancialYear])

create nonclustered index incx_costtrandetail_financialperiod
on [staging].[CostTranDetail] ([FinancialPeriod])

create nonclustered index incx_costtrandetail_costtrandate
on [staging].[CostTranDetail] ([CostTranDate])

create nonclustered index incx_costtrandetail_documentdate
on [staging].[CostTranDetail] ([DocumentDate])  

create nonclustered index incx_costtrandetail_documentyear
on [staging].[CostTranDetail] ([DocumentYear])  

create nonclustered index incx_costtrandetail_documentrdate
on [staging].[CostTranDetail] ([DocumentPeriod])

create nonclustered index incx_costtrandetail_processingdate
on [staging].[CostTranDetail] ([ProcessingDate])

create nonclustered index incx_costtrandetail_systemdate
on [staging].[CostTranDetail] ([SystemDate])    

create nonclustered index incx_costtrandetail_currency
on [staging].[CostTranDetail] ([Currency])      

create nonclustered index incx_costtrandetail_amount
on [staging].[CostTranDetail] ([Amount])

create nonclustered index incx_costtrandetail_narration
on [staging].[CostTranDetail] ([Narration])    

create nonclustered index incx_costtrandetail_companycode
on [staging].[CostTranDetail] ([CompanyCode])

create nonclustered index incx_costtrandetail_bu
on [staging].[CostTranDetail] ([BU])				

create nonclustered index incx_costtrandetail_cc_ce_code
on [staging].[CostTranDetail] ([CC-CE_Code])	

create nonclustered index incx_costtrandetail_costcentre
on [staging].[CostTranDetail] ([CostCentre])	

create nonclustered index incx_costtrandetail_cc_level1
on [staging].[CostTranDetail] ([CC_Level1])

create nonclustered index incx_costtrandetail_cc_level2
on [staging].[CostTranDetail] ([CC_Level2])

create nonclustered index incx_costtrandetail_cc_level3
on [staging].[CostTranDetail] ([CC_Level3])

create nonclustered index incx_costtrandetail_cc_level4
on [staging].[CostTranDetail] ([CC_Level4])

create nonclustered index incx_costtrandetail_cc_level5
on [staging].[CostTranDetail] ([CC_Level5])

create nonclustered index incx_costtrandetail_cc_level6
on [staging].[CostTranDetail] ([CC_Level6])

create nonclustered index incx_costtrandetail_cc_level7
on [staging].[CostTranDetail] ([CC_Level7])

create nonclustered index incx_costtrandetail_cc_level8
on [staging].[CostTranDetail] ([CC_Level8])

create nonclustered index incx_costtrandetail_cc_level9
on [staging].[CostTranDetail] ([CC_Level9])

create nonclustered index incx_costtrandetail_cc_level10
on [staging].[CostTranDetail] ([CC_Level10])

create nonclustered index incx_costtrandetail_cc_level11
on [staging].[CostTranDetail] ([CC_Level11])

create nonclustered index incx_costtrandetail_ce_level1
on [staging].[CostTranDetail] ([CE_Level1])

create nonclustered index incx_costtrandetail_ce_level2
on [staging].[CostTranDetail] ([CE_Level2])

create nonclustered index incx_costtrandetail_ce_level3
on [staging].[CostTranDetail] ([CE_Level3])

create nonclustered index incx_costtrandetail_ce_level4
on [staging].[CostTranDetail] ([CE_Level4])

create nonclustered index incx_costtrandetail_ce_level5
on [staging].[CostTranDetail] ([CE_Level5])

create nonclustered index incx_costtrandetail_ce_level6
on [staging].[CostTranDetail] ([CE_Level6])

create nonclustered index incx_costtrandetail_ce_level7
on [staging].[CostTranDetail] ([CE_Level7])

create nonclustered index incx_costtrandetail_ce_level8
on [staging].[CostTranDetail] ([CE_Level8])

create nonclustered index incx_costtrandetail_ce_level9
on [staging].[CostTranDetail] ([CE_Level9])

create nonclustered index incx_costtrandetail_ce_level10
on [staging].[CostTranDetail] ([CE_Level10])

create nonclustered index incx_costtrandetail_ce_level11
on [staging].[CostTranDetail] ([CE_Level11])

create nonclustered index incx_costtrandetail_scenarioid
on [staging].[CostTranDetail] ([ScenarioID])		

create nonclustered index incx_costtrandetail_companyid
on [staging].[CostTranDetail] ([CompanyID])			

create nonclustered index incx_costtrandetail_businessunitid
on [staging].[CostTranDetail] ([BusinessUnitID])	

create nonclustered index incx_costtrandetail_costcentreid
on [staging].[CostTranDetail] ([CostCentreID])		

create nonclustered index incx_costtrandetail_costelementid
on [staging].[CostTranDetail] ([CostElementID])	

create nonclustered index incx_costtrandetail_cc_ce_id
on [staging].[CostTranDetail] ([CC_CE_ID])			
