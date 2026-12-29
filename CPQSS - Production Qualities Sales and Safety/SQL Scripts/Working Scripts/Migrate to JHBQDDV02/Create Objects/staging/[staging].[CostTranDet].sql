set ansi_nulls on
go

set quoted_identifier on
go

create table [staging].[CostTranDet](
	[CostTranDetID]				bigint identity(1,1) not null,
	[BU]						nvarchar(4)		not null,
	[CompanyCode]				nvarchar(4)		not null,
	[CC_CE_ID]					nvarchar(120)	not null,	--}
	[CostCentre]				nvarchar(20)	not null,	--}	Combination Records Must Exist in 
	[CostElement]				nvarchar(20)	not null,	--}
	[Client]					nvarchar(3)		null,
	[ControllingArea]			nvarchar(4)		null,
	[DocumentNumber]			nvarchar(10)	null,		-- Unique Reference
	[ObjectNumber]				nvarchar(25)	null,		
	[LedgerNumber]				nvarchar(2)		null,
	[FunctionalArea]			nvarchar(16)	null,
	[Scenario]					nvarchar(8)		null,		--	Type (Actual, Budget ot Forecast)
	[ScenarioSub]				nvarchar(15)	null,		--	E.g.	Forecast_10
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
	[Year]						int				null,
	[YearTxt]					nvarchar(4)		null,
	[Month]						int				null,
	[MonthTxt]					nvarchar(2)		null,
	[MonthShort]				nvarchar(3)		null,
	[DocDate]					date			null,
	[DocYear]					int				null,
	[DocMonth]					int				null,
	[DateProcess]				date			null,
	[DateSystem]				date			null,
	[Currency]					nvarchar(5)		null,
	[Amount]					decimal(28,2)	default 0,
	[Quantity]					decimal(28,2)	default 0,
	[Narration]					nvarchar(50)	null,
	[TranDetTimestamp]			decimal(28, 0)	null,
	[LoadDate]					datetime		default getdate(),
) on [PRIMARY]
go

create unique index idx_costtrandet_unique_costtrandetid
on [staging].[CostTranDet] ([CostTranDetID])




