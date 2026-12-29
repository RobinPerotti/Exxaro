
set ansi_nulls on
go

set quoted_identifier on
go
-- drop table [fact].[CostTranDetB]
create table [fact].[CostTranDetB](
	[CostTranDetBID]					bigint identity(1,1) primary key,
	[CostTranDetID]					bigint			not null,
	[Client]								nvarchar(3) 	null,											 
	[ControllingArea]					nvarchar(4) 	null,											 
	[DocumentNumber]					nvarchar(10)	null,											 
	[ObjectNumber]						nvarchar(25)	null,											 
	[FinancialYear]					int				null,											 
	[FinancialPeriod]					int				null,											 
	[LedgerNumber]						nvarchar(2) 	null,											 
	[FunctionalArea]					nvarchar(16)	null,											 
	[ValueTypeCode]					nvarchar(2)		null,											 
	[ScenarioID]						bigint			null,
	[ScenarioDetID]					bigint			null,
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
	[CompanyID]							bigint			null,		
	[BusinessUnitID]					bigint			null,	
	[CostCentreID]						bigint			null,											 
	[CostElementID]					bigint			null,		
	[CC_CE_ID]							bigint			null,		
	[DocumentYear]						int				null,											 
	[DocumentPeriod]					int				null,											 
	[DocumentDate]						date				null,											 
	[PostingDate]						date				null,
	[CostTranDate]						date				null,
	[GLAccount]							nvarchar(10)	null,											 
	[LineNumber]						int				null,											 
	[CurrencyID]						bigint			null,											 
	[UnitOfMeasureID]					bigint			null,											 
	[AmountZAR]							decimal(28,2)	default 0,	
	[AmountTrxCur]						decimal(28,2)	default 0,	
	[AmountObjCur]						decimal(28,2)	default 0,	
	[Quantity]							decimal(28,2)	default 0,									 
	[HeadText]							nvarchar(255)	null,											 
	[Narration]							nvarchar(255)	null,											 
	[GroupID]							nvarchar(255)	null,											 
	[HeadTimeStamp]					numeric(28,0)	null,
	[LineTimeStamp]					numeric(28,0)	null,
	[LoadDateTime]						datetime			default getdate(),
) on [PRIMARY]																								 
go																												 

create unique index idx_costtrandetb_unique_costtrandetbid
on [fact].[CostTranDetB] ([CostTranDetBID])

create nonclustered index ncix_costtrandetb_documentnumber
on [fact].[CostTranDetB] ([DocumentNumber])

create nonclustered index ncix_costtrandetb_financialyear
on [fact].[CostTranDetB] ([FinancialYear])

create nonclustered index ncix_costtrandetb_financialperiod
on [fact].[CostTranDetB] ([FinancialPeriod])

create nonclustered index ncix_costtrandetb_companyid
on [fact].[CostTranDetB] ([CompanyID])

create nonclustered index ncix_costtrandetb_businessunitid
on [fact].[CostTranDetB] ([BusinessUnitID])

create nonclustered index ncix_costtrandetb_costcentreid
on [fact].[CostTranDetB] ([CostCentreID])

create nonclustered index ncix_costtrandetb_costelementid
on [fact].[CostTranDetB] ([CostElementID])

create nonclustered index ncix_costtrandetb_cc_ce_id
on [fact].[CostTranDetB] ([CC_CE_ID])

create nonclustered index ncix_costtrandetb_costtrandate
on [fact].[CostTranDetB] ([CostTranDate])

create nonclustered index ncix_costtrandetb_postingdate
on [fact].[CostTranDetB] ([PostingDate])

create nonclustered index ncix_costtrandetb_scenarioid
on [fact].[CostTranDetB] ([ScenarioID])	

create nonclustered index ncix_costtrandetb_unitofmeasureid
on [fact].[CostTranDetB] ([UnitOfMeasureID])

create nonclustered index ncix_costtrandetb_groupid
on [fact].[CostTranDetB] ([GroupID])

