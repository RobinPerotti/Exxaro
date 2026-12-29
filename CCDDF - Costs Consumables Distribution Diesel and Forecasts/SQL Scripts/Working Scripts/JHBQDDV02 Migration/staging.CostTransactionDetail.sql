set ansi_nulls on
go

set quoted_identifier on
go

create table [staging].[CostTransactionDetail](
			[CostTransactionDetailID]	bigint identity(1,1) primary key,
			[Client]					nvarchar(3)		null,
			[ControllingArea]			nvarchar(4)		null,
			[DocumentNumber]			nvarchar(10)	null,
			[ObjectNumber]				nvarchar(25)	null,
			[LedgerNumber]				nvarchar(2)		null,
			[FunctionalArea]			nvarchar(16)	null,
			[Scenario]					nvarchar(8) 	null,
			[ValueTypeCode]				nvarchar(2)		null,
			[TranDetVersion]			nvarchar(3)		null,
			[BusinessTransaction]		nvarchar(4)		null,
			[ValueTypeReporting]		nvarchar(3)		null,
			[MeasureTypeReporting]		nvarchar(6)		null,
			[ValueTypeDetailReporting]	nvarchar(2)		null,
			[StatisticsID]				nvarchar(1)		null,
			[ValuationView]				nvarchar(1)		null,
			[DebitCredit]				nvarchar(1)		null,
			[DebitType]					nvarchar(1)		null,
			[Segment]					nvarchar(10)	null,
			[Fund]						nvarchar(10)	null,
			[Grant]						nvarchar(20)	null,
			[BudgetPeriod]				nvarchar(10)	null,
			[PeriodBlock]				int				null,
			[UnitOfMeasure]				nvarchar(3)		null,
			[GLAccount]					nvarchar(10)	null,
			[FinancialYear]				nvarchar(4)		null,
			[FinancialPeriod]			int				null,
			[FinancialMonthShort]		nvarchar(3)		null,
			[DocumentDate]				date			null,
			[DocumentYear]				nvarchar(4)		null,
			[DocumentPeriod]			int				null,
			[ProcessingDate]			date			null,
			[SystemDate]				date			null,
			[Currency]					nvarchar(5)		null,
			[Amount]					decimal(28, 2)	default 0,
			[Quantity]					decimal(28, 2)	default 0,
			[Narration]					nvarchar(50)	null,
			[CompanyCode]				nvarchar(4)		null,
			[CostCentre]				nvarchar(10)	null,
			[CostElement]				nvarchar(10)	null,
			[TranDetTimestamp]			decimal(28, 0)	default 0,
			[LoadDate]					datetime		default getdate()
) on [PRIMARY]
go

create unique index idx_costtransactiondetail_unique_costtransactiondetailid 
on [staging].[CostTransactionDetail] ([CostTransactionDetailID])

create index idx_costtransactiondetail_documentnumber
on [staging].[CostTransactionDetail] ([DocumentNumber])

create index idx_costtransactiondetail_objectnumber
on [staging].[CostTransactionDetail] ([ObjectNumber])

create index idx_costtransactiondetail_companycode
on [staging].[CostTransactionDetail] ([CompanyCode])

create index idx_costtransactiondetail_costcentre
on [staging].[CostTransactionDetail] ([CostCentre])

create index idx_costtransactiondetail_costelement
on [staging].[CostTransactionDetail] ([CostElement])


	
	
	
	
	