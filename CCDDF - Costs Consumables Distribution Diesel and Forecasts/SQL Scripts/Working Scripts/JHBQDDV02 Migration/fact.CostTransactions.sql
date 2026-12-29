set ansi_nulls on
go

set quoted_identifier on
go
--drop table [fact].[CostTransactions]
create table [fact].[CostTransactions](
	[CostTransactionsID]			bigint identity(1,1) primary key,
	[Client]						nvarchar(3)			null,
	[ControllingArea]				nvarchar(4)			null,
	[DocumentNumber]				nvarchar(10)		null,
	[ObjectNumber]					nvarchar(25)		null,
	[LedgerNumber]					nvarchar(2)			null,
	[FunctionalArea]				nvarchar(16)		null,
	[ScenarioID]					int					null,
	[ValueTypeCode]					nvarchar(2)			null,
	[TranDetVersion]				nvarchar(3)			null,
	[BusinessTransaction]			nvarchar(4)			null,
	[ValueTypeReporting]			nvarchar(3)			null,
	[MeasureTypeReporting]			nvarchar(6)			null,
	[ValueTypeDetailReporting]		nvarchar(2)			null,
	[StatisticsID]					nvarchar(1)			null,
	[ValuationView]					nvarchar(1)			null,
	[DebitCredit]					nvarchar(1)			null,
	[DebitType]						nvarchar(1)			null,
	[Segment]						nvarchar(10)		null,
	[Fund]							nvarchar(10)		null,
	[Grant]							nvarchar(20)		null,
	[BudgetPeriod]					nvarchar(10)		null,
	[PeriodBlock]					int					null,
	[UnitOfMeasure]					nvarchar(3)			null,
	[GLAccount]						nvarchar(10)		null,
	[Year]							int					null,
	[MonthNo]						int					null,
	[DocumentDate]					date				null,
	[ProcessingDate]				date				null,
	[SystemDate]					date				null,
	[CurrencyID]					int					null,
	[Amount]						decimal(28, 2)		default 0,
	[Quantity]						decimal(28, 2)		default 0,
	[Narration]						nvarchar(255)		null,
	[CompanyID]						int					null,
	[BUID]							int					null,
	[CC_CE_ID]						int					null,
	[CostCentreID]					int					null,
	[CostElementID]					int					null,
	[TranDetTimestamp]				decimal(28, 0)		null,
	[LoadDate]						datetime			default getdate(),
) on [PRIMARY]
go

create unique index idx_costtransactions_unique_costtransactionsid 
on [fact].[CostTransactions] ([CostTransactionsID])


