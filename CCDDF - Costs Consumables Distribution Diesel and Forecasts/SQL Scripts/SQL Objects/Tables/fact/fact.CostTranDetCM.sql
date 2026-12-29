
set ansi_nulls on
go

set quoted_identifier on
go
-- drop table [fact].[CostTranDetCM]
create table [fact].[CostTranDetCM](
	[CostTranDetCMID]					bigint identity(1,1) primary key,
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

create unique index idx_costrawdata_unique_costtrandetcmid
on [fact].[CostTranDetCM] ([CostTranDetCMID])

create nonclustered index ncidx_costrawdata_costrawdataid
on [fact].[CostTranDetCM] ([CostRawDataID])

create nonclustered index ncix_costrawdata_documentnumber
on [fact].[CostTranDetCM] ([DocumentNumber])

create nonclustered index ncix_costrawdata_objectnumber
on [fact].[CostTranDetCM] ([ObjectNumber])

create nonclustered index ncix_costrawdata_financialyear
on [fact].[CostTranDetCM] ([FinancialYear])

create nonclustered index ncix_costrawdata_financialperiod
on [fact].[CostTranDetCM] ([FinancialPeriod])

create nonclustered index ncix_costrawdata_companyid
on [fact].[CostTranDetCM] ([CompanyID])

create nonclustered index ncix_costrawdata_businessunitid
on [fact].[CostTranDetCM] ([BusinessUnitID])

create nonclustered index ncix_costrawdata_costcentreid
on [fact].[CostTranDetCM] ([CostCentreID])

create nonclustered index ncix_costrawdata_costelementid
on [fact].[CostTranDetCM] ([CostElementID])

create nonclustered index ncix_costrawdata_cc_ce_id
on [fact].[CostTranDetCM] ([CC_CE_ID])

create nonclustered index ncix_costrawdata_documentdate
on [fact].[CostTranDetCM] ([DocumentDate])

create nonclustered index ncix_costrawdata_postingdate
on [fact].[CostTranDetCM] ([PostingDate])

create nonclustered index ncix_costrawdata_currencyid
on [fact].[CostTranDetCM] ([CurrencyID])

create nonclustered index ncix_costrawdata_scenarioid
on [fact].[CostTranDetCM] ([ScenarioID])	

create nonclustered index ncix_costrawdata_scenariodetid
on [fact].[CostTranDetCM] ([ScenarioDetID])

create nonclustered index ncix_costrawdata_unitofmeasureid
on [fact].[CostTranDetCM] ([UnitOfMeasureID])

create nonclustered index ncix_costrawdata_groupid
on [fact].[CostTranDetCM] ([GroupID])

