
set ansi_nulls on
go

set quoted_identifier on
go
-- drop table [fact].[CostTranDetHQ]
create table [fact].[CostTranDetHQ](
	[CostTranDetHQID]					bigint identity(1,1) primary key,
	[CostRawDataID]					bigint			not null,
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
	[GLAccount]							nvarchar(10)	null,											 
	[LineNumber]						int				null,											 
	[CurrencyID]						bigint			null,											 
	[UnitOfMeasureID]					bigint			null,											 
	[Amount]								decimal(28,2)	default 0,									 
	[Quantity]							decimal(28,2)	default 0,									 
	[HeadText]							nvarchar(255)	null,											 
	[Narration]							nvarchar(255)	null,											 
	[GroupID]							nvarchar(255)	null,											 
	[HeadTimeStamp]					numeric(28,0)	null,
	[LineTimeStamp]					numeric(28,0)	null,
	[LoadDateTime]						datetime			default getdate(),
) on [PRIMARY]																								 
go																												 

create unique index idx_costrawdata_unique_costtrandethqid
on [fact].[CostTranDetHQ] ([CostTranDetHQID])

create nonclustered index ncidx_costrawdata_costrawdataid
on [fact].[CostTranDetHQ] ([CostRawDataID])

create nonclustered index ncix_costrawdata_documentnumber
on [fact].[CostTranDetHQ] ([DocumentNumber])

create nonclustered index ncix_costrawdata_objectnumber
on [fact].[CostTranDetHQ] ([ObjectNumber])

create nonclustered index ncix_costrawdata_financialyear
on [fact].[CostTranDetHQ] ([FinancialYear])

create nonclustered index ncix_costrawdata_financialperiod
on [fact].[CostTranDetHQ] ([FinancialPeriod])

create nonclustered index ncix_costrawdata_companyid
on [fact].[CostTranDetHQ] ([CompanyID])

create nonclustered index ncix_costrawdata_businessunitid
on [fact].[CostTranDetHQ] ([BusinessUnitID])

create nonclustered index ncix_costrawdata_costcentreid
on [fact].[CostTranDetHQ] ([CostCentreID])

create nonclustered index ncix_costrawdata_costelementid
on [fact].[CostTranDetHQ] ([CostElementID])

create nonclustered index ncix_costrawdata_cc_ce_id
on [fact].[CostTranDetHQ] ([CC_CE_ID])

create nonclustered index ncix_costrawdata_documentdate
on [fact].[CostTranDetHQ] ([DocumentDate])

create nonclustered index ncix_costrawdata_postingdate
on [fact].[CostTranDetHQ] ([PostingDate])

create nonclustered index ncix_costrawdata_currencyid
on [fact].[CostTranDetHQ] ([CurrencyID])

create nonclustered index ncix_costrawdata_scenarioid
on [fact].[CostTranDetHQ] ([ScenarioID])	

create nonclustered index ncix_costrawdata_scenariodetid
on [fact].[CostTranDetHQ] ([ScenarioDetID])

create nonclustered index ncix_costrawdata_unitofmeasureid
on [fact].[CostTranDetHQ] ([UnitOfMeasureID])

create nonclustered index ncix_costrawdata_groupid
on [fact].[CostTranDetHQ] ([GroupID])

