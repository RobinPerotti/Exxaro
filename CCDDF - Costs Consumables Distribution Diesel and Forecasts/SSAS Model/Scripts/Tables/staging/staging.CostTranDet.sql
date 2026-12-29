
set ansi_nulls on
go

set quoted_identifier on
go
--drop table [staging].[CostTranDet]
create table [staging].[CostTranDet](
	[CostTranDetID]					bigint identity(1,1) primary key,
	[Client]                      nvarchar(3)			null,
	[ControllingArea]             nvarchar(4)			null,
	[DocumentNumber]              nvarchar(10)		null,
	[ObjectNumber]                nvarchar(25)		null,
	[LedgerNumber]                nvarchar(2)			null,
	[FunctionalArea]              nvarchar(16)		null,
	[ScenarioID]						bigint				null,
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
	[UnitOfMeasure]               nvarchar(50)		null,
	[UnitOfMeasureID]             bigint				null,
	[GLAccount]                   nvarchar(10)		null,
	[FinancialYear]               int					null,
	[FinancialYearTxt]				nvarchar(4)			null,
	[FinancialPeriod]             int					null,
	[FinancialPeriodTxt]				nvarchar(2)			null,
	[YYYYMM]								int					null,
	[CostTranDate]						date					null,		-- first of Financial Year Financial Period
	[FinancialMonthShort]         nvarchar(3)			null,
	[DocumentDate]                date					null,
	[DocumentYear]                int				 	null,
	[DocumentPeriod]              int					null,
	[ProcessingDate]              date					null,
	[SystemDate]                  date					null,
	[Currency]                    nvarchar(5)			null,
	[CurrencyID]						bigint				null,
	[Amount]                      decimal(28, 2)		default 0,
	[Quantity]                    decimal(28, 2)		default 0,
	[Narration]                   nvarchar(255)		null,
	[CompanyCode]                 nvarchar(4)			null,
	[CompanyID]							bigint				null,
	[BusinessUnitCode]				nvarchar(4)			null,
	[BusinessUnitID]					bigint				null,
	[CC_CE_ID]							bigint				null,
	[CC_CE_Code]						nvarchar(100)		null,			-- CostCentreCode + '-' + Cost Element Code
	[CostCentreID]						bigint				null,
	[CostCentre]						nvarchar(50)		null,
	[CostCentreName]					nvarchar(255)		null,
	[CC_Level1]							nvarchar(50)		null,
	[CC_Level1_Name]					nvarchar(255)		null,
	[CC_Level2]							nvarchar(50)		null,
	[CC_Level2_Name]					nvarchar(255)		null,
	[CC_Level3]							nvarchar(50)		null,
	[CC_Level3_Name]					nvarchar(255)		null,
	[CC_Level4]							nvarchar(50)		null,
	[CC_Level4_Name]					nvarchar(255)		null,
	[CC_Level5]							nvarchar(50)		null,
	[CC_Level5_Name]					nvarchar(255)		null,
	[CC_Level6]							nvarchar(50)		null,
	[CC_Level6_Name]					nvarchar(255)		null,
	[CC_Level7]							nvarchar(50)		null,
	[CC_Level7_Name]					nvarchar(255)		null,
	[CC_Level8]							nvarchar(50)		null,
	[CC_Level8_Name]					nvarchar(255)		null,
	[CC_Level9]							nvarchar(50)		null,
	[CC_Level9_Name]					nvarchar(255)		null,
	[CC_Level10]						nvarchar(50)		null,
	[CC_Level10_Name]					nvarchar(255)		null,
	[CC_Level11]						nvarchar(50)		null,
	[CC_Level11_Name]					nvarchar(255)		null,
	[CostElementID]					bigint				null,
	[CostElement]						nvarchar(50)		null,
	[CostElementName]					nvarchar(255)		null,
	[CE_Level1]							nvarchar(50)		null,
	[CE_Level1_Name]			 		nvarchar(255)		null,
	[CE_Level2]							nvarchar(50)		null,
	[CE_Level2_Name]			 		nvarchar(255)		null,
	[CE_Level3]							nvarchar(50)		null,
	[CE_Level3_Name]			 		nvarchar(255)		null,
	[CE_Level4]							nvarchar(50)		null,
	[CE_Level4_Name]			 		nvarchar(255)		null,
	[CE_Level5]							nvarchar(50)		null,
	[CE_Level5_Name]			 		nvarchar(255)		null,
	[CE_Level6]							nvarchar(50)		null,
	[CE_Level6_Name]			 		nvarchar(255)		null,
	[CE_Level7]							nvarchar(50)		null,
	[CE_Level7_Name]			 		nvarchar(255)		null,
	[CE_Level8]							nvarchar(50)		null,
	[CE_Level8_Name]			 		nvarchar(255)		null,
	[CE_Level9]							nvarchar(50)		null,
	[CE_Level9_Name]			 		nvarchar(255)		null,
	[CE_Level10]						nvarchar(50)		null,
	[CE_Level10_Name]					nvarchar(255)		null,
	[CE_Level11]						nvarchar(50)		null,
	[CE_Level11_Name]					nvarchar(255)		null,
	[SourceTable]						nvarchar(255)		null,
	[TranDetTimestamp]				numeric(28,0)		null,
	[LoadDateTime]						datetime				null,
)

create unique index idx_costtrandet_unique_costtrandetid
on [staging].[CostTranDet] ([CostTranDetID])

create nonclustered index incx_costtrandet_documentnumber
on [staging].[CostTranDet] ([DocumentNumber])

create nonclustered index incx_costtrandet_objectnumber
on [staging].[CostTranDet] ([ObjectNumber])  

create nonclustered index incx_costtrandet_ledgernumber
on [staging].[CostTranDet] ([LedgerNumber])  

create nonclustered index incx_costtrandet_functionalarea
on [staging].[CostTranDet] ([FunctionalArea])

create nonclustered index incx_costtrandet_scenarioid
on [staging].[CostTranDet] ([ScenarioID])	

create nonclustered index incx_costtrandet_scenario
on [staging].[CostTranDet] ([Scenario])		

create nonclustered index incx_costtrandet_valuetypecode
on [staging].[CostTranDet] ([ValueTypeCode]) 

create nonclustered index incx_costtrandet_financialyear
on [staging].[CostTranDet] ([FinancialYear])

create nonclustered index incx_costtrandet_financialperiod
on [staging].[CostTranDet] ([FinancialPeriod])

create nonclustered index incx_costtrandet_costtrandate
on [staging].[CostTranDet] ([CostTranDate])

create nonclustered index incx_costtrandet_documentdate
on [staging].[CostTranDet] ([DocumentDate])  

create nonclustered index incx_costtrandet_documentyear
on [staging].[CostTranDet] ([DocumentYear])  

create nonclustered index incx_costtrandet_documentrdate
on [staging].[CostTranDet] ([DocumentPeriod])

create nonclustered index incx_costtrandet_processingdate
on [staging].[CostTranDet] ([ProcessingDate])

create nonclustered index incx_costtrandet_systemdate
on [staging].[CostTranDet] ([SystemDate])    

create nonclustered index incx_costtrandet_currency
on [staging].[CostTranDet] ([Currency])      

create nonclustered index incx_costtrandet_amount
on [staging].[CostTranDet] ([Amount])

create nonclustered index incx_costtrandet_narration
on [staging].[CostTranDet] ([Narration])    

create nonclustered index incx_costtrandet_companyid
on [staging].[CostTranDet] ([CompanyID])	

create nonclustered index incx_costtrandet_companycode
on [staging].[CostTranDet] ([CompanyCode])

create nonclustered index incx_costtrandet_businessunitid
on [staging].[CostTranDet] ([BusinessUnitID])	

create nonclustered index incx_costtrandet_businessunitcode
on [staging].[CostTranDet] ([BusinessUnitCode])				

create nonclustered index incx_costtrandet_cc_ce_id
on [staging].[CostTranDet] ([CC_CE_ID])	

create nonclustered index incx_costtrandet_cc_ce_code
on [staging].[CostTranDet] ([CC_CE_Code])	

create nonclustered index incx_costtrandet_costcentreid
on [staging].[CostTranDet] ([CostCentreID])	

create nonclustered index incx_costtrandet_costcentre
on [staging].[CostTranDet] ([CostCentre])	

create nonclustered index incx_costtrandet_cc_level1
on [staging].[CostTranDet] ([CC_Level1])

create nonclustered index incx_costtrandet_cc_level2
on [staging].[CostTranDet] ([CC_Level2])

create nonclustered index incx_costtrandet_cc_level3
on [staging].[CostTranDet] ([CC_Level3])

create nonclustered index incx_costtrandet_cc_level4
on [staging].[CostTranDet] ([CC_Level4])

create nonclustered index incx_costtrandet_cc_level5
on [staging].[CostTranDet] ([CC_Level5])

create nonclustered index incx_costtrandet_cc_level6
on [staging].[CostTranDet] ([CC_Level6])

create nonclustered index incx_costtrandet_cc_level7
on [staging].[CostTranDet] ([CC_Level7])

create nonclustered index incx_costtrandet_cc_level8
on [staging].[CostTranDet] ([CC_Level8])

create nonclustered index incx_costtrandet_cc_level9
on [staging].[CostTranDet] ([CC_Level9])

create nonclustered index incx_costtrandet_cc_level10
on [staging].[CostTranDet] ([CC_Level10])

create nonclustered index incx_costtrandet_cc_level11
on [staging].[CostTranDet] ([CC_Level11])

create nonclustered index incx_costtrandet_costelement
on [staging].[CostTranDet] ([CostElement])	

create nonclustered index incx_costtrandet_costelementid
on [staging].[CostTranDet] ([CostElementID])	

create nonclustered index incx_costtrandet_ce_level1
on [staging].[CostTranDet] ([CE_Level1])

create nonclustered index incx_costtrandet_ce_level2
on [staging].[CostTranDet] ([CE_Level2])

create nonclustered index incx_costtrandet_ce_level3
on [staging].[CostTranDet] ([CE_Level3])

create nonclustered index incx_costtrandet_ce_level4
on [staging].[CostTranDet] ([CE_Level4])

create nonclustered index incx_costtrandet_ce_level5
on [staging].[CostTranDet] ([CE_Level5])

create nonclustered index incx_costtrandet_ce_level6
on [staging].[CostTranDet] ([CE_Level6])

create nonclustered index incx_costtrandet_ce_level7
on [staging].[CostTranDet] ([CE_Level7])

create nonclustered index incx_costtrandet_ce_level8
on [staging].[CostTranDet] ([CE_Level8])

create nonclustered index incx_costtrandet_ce_level9
on [staging].[CostTranDet] ([CE_Level9])

create nonclustered index incx_costtrandet_ce_level10
on [staging].[CostTranDet] ([CE_Level10])

create nonclustered index incx_costtrandet_ce_level11
on [staging].[CostTranDet] ([CE_Level11])

create nonclustered index incx_costtrandet_trandettimestamp
on [staging].[CostTranDet] ([TranDetTimestamp])	

		



	



		
