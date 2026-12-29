
set ansi_nulls on
go

set quoted_identifier on
go
-- drop table [staging].[CostRawData]
create table [staging].[CostRawData](
	[CostRawDataID]					bigint identity(1,1) primary key,
	[Client]								nvarchar(3) 	null,											 
	[ControllingArea]					nvarchar(4) 	null,											 
	[DocumentNumber]					nvarchar(10)	null,											 
	[ObjectNumber]						nvarchar(25)	null,											 
	[FinancialYear]					int				null,											 
	[FinancialPeriod]					int				null,											 
	[LedgerNumber]						nvarchar(2) 	null,											 
	[FunctionalArea]					nvarchar(16)	null,											 
	[ValueTypeCode]					nvarchar(2)		null,											 
	[Scenario]							nvarchar(20)	null,
	[ScenarioDet]						nvarchar(20)	null,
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
	[CompanyCode]						nvarchar(4)		null,											 
	[CostCentreCode]					nvarchar(20)	null,											 
	[CostElementCode]					nvarchar(20)	null,											 																	 
	[DocumentYear]						int				null,											 
	[DocumentPeriod]					int				null,											 
	[DocumentDate]						date				null,											 
	[PostingDate]						date				null,	
	[CostTranDate]						date				null,	
	[GLAccount]							nvarchar(10)	null,											 
	[LineNumber]						int				null,											 
	[CurrencyCode]						nvarchar(5)		null,											 
	[UnitOfMeasureCode]				nvarchar(50)	null,											 
	[AmountZAR]							decimal(28,2)	default 0,	
	[AmountTrxCur]						decimal(28,2)	default 0,
	[AmountObjCur]						decimal(28,2)	default 0,
	[Quantity]							decimal(28,2)	default 0,									 
	[HeadText]							nvarchar(255)	null,											 
	[Narration]							nvarchar(255)	null,											 
	[Grouping]							nvarchar(255)	null,											 
	[HeadTimeStamp]					numeric(28,0)	null,
	[LineTimeStamp]					numeric(28,0)	null,
	[LoadDateTime]						datetime			default getdate(),
) on [PRIMARY]																								 
go																												 

create unique index idx_costrawdata_unique_costrawdataid
on [staging].[CostRawData] ([CostRawDataID])

create nonclustered index ncix_costrawdata_documentnumber
on [staging].[CostRawData] ([DocumentNumber])

create nonclustered index ncix_costrawdata_financialyear
on [staging].[CostRawData] ([FinancialYear])

create nonclustered index ncix_costrawdata_financialperiod
on [staging].[CostRawData] ([FinancialPeriod])

create nonclustered index ncix_costrawdata_companycode
on [staging].[CostRawData] ([CompanyCode])

create nonclustered index ncix_costrawdata_costcentrecode
on [staging].[CostRawData] ([CostCentreCode])

create nonclustered index ncix_costrawdata_costelementcode
on [staging].[CostRawData] ([CostElementCode])

create nonclustered index ncix_costrawdata_documentdate
on [staging].[CostRawData] ([DocumentDate])

create nonclustered index ncix_costrawdata_postingdate
on [staging].[CostRawData] ([PostingDate])

