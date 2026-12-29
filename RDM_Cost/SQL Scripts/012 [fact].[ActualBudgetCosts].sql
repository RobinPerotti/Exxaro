set ansi_nulls on
go

set quoted_identifier on
go

create table [fact].[ActualBudgetCosts](
	[Ledger]					[nvarchar](2)		null,
	[ObjectNumber]				[nvarchar](22)		null,
	[ControllingArea]			[nvarchar](4)		null,
	[CostCenter]				[nvarchar](10)		null,
	[CostCentrDescription]		[nvarchar](40)		null,
	[CompanyCode]				[nvarchar](4)		null,
	[Year]						[nvarchar](4)		null,
	[ValueType]					[nvarchar](2)		null,
	[Version]					[nvarchar](3)		null,
	[CostElement]				[nvarchar](10)		null,
	[CostElementDesciption]		[nvarchar](20)		null,
	[BusTran]					[nvarchar](4)		null,
	[ValueTypeReporting]		[nvarchar](3)		null,
	[MeasureTypeReporting]		[nvarchar](6)		null,
	[ValueTypeDetailReporting]	[nvarchar](2)		null,
	[StatisticsID]				[nvarchar](1)		null,
	[ValuationView]				[nvarchar](1)		null,
	[DebitCredit]				[nvarchar](1)		null,
	[Currency]					[nvarchar](5)		null,
	[PeriodBlock]				[nvarchar](3)		null,
	[UnitOfMeasure]				[nvarchar](3)		null,
	[ActualTC]					[nvarchar](128)		null,
	[Month]						[nvarchar](4000)	null,
	[Value]						[numeric](28, 2)	null,
	[Type]						[nvarchar](6)		null,
	[DebitType]					[nvarchar](1)		null,
	[TIMESTMP]					[numeric](28, 0)	null,
	[FunctionalArea]			[nvarchar](16)		null,
	[Segment]					[nvarchar](10)		null,
	[Fund]						[nvarchar](10)		null,
	[Grant]						[nvarchar](20)		null,
	[BudgetPeriod]				[nvarchar](10)		null,
	[LoadDate]					[datetime]			null
) on [PRIMARY]
go


