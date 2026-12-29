set ansi_nulls on
go

set quoted_identifier on
go

create table	[archive].[CoalPerformance](
	[CPArchiveID]			bigint identity(1,1) primary key,
	[CoalPerformanceID]	bigint				not null,
	[CPDValidatedID]		bigint				null,
	[RowNumber]				int					null,
	[Header]					nvarchar(500)		null,
	[KPI]						nvarchar(500)		null,
	[KPI_Sub]				nvarchar(500)		null,
	[KPI_Sub2]				nvarchar(500)		null,
	[KPI_Sub3]				nvarchar(500)		null,
	[KPI_Sub4]				nvarchar(500)		null,
	[KPI_Sub5]				nvarchar(500)		null,
	[FinancialYear]		int					null,
	[FinancialPeriod]		int					null,
	[Scenario]				nvarchar(10)		null,
	[ScenarioSub]			nvarchar(20)		null,
	[PeriodRef]				int					null,
	[Month_Name]			nvarchar(20)		null,
	[Month_Short]			nvarchar(20)		null,
	[YearTxt]				nvarchar(4)			null,
	[MonthNoTxt]			nvarchar(2)			null,
	[TransactionDate]		datetime				null,
	[Amount]					decimal(28,2)		default 0,
	[Amount_Absolute]		decimal(28,2)		default 0,
	[Actual]					decimal(28,2)		default 0,
	[Budget]					decimal(28,2)		default 0,
	[Forecast]				decimal(28,2)		default 0,
	[Q1toDate]				decimal(28,2)		default 0,
	[Q2toDate]				decimal(28,2)		default 0,
	[Q3toDate]				decimal(28,2)		default 0,
	[Q4toDate]				decimal(28,2)		default 0,
	[JantoJun]				decimal(28,2)		default 0,
	[JultoDec]				decimal(28,2)		default 0,
	[CurrentMonthYTD]		decimal(28,2)		default 0,
	[WholeYearYTD]			decimal(28,2)		default 0,
	[Forecast_1]			decimal(28,2)		default 0,
	[Forecast_2]			decimal(28,2)		default 0,
	[Forecast_3]			decimal(28,2)		default 0,
	[Forecast_4]			decimal(28,2)		default 0,
	[Forecast_5]			decimal(28,2)		default 0,
	[Forecast_6]			decimal(28,2)		default 0,
	[Forecast_7]			decimal(28,2)		default 0,
	[Forecast_8]			decimal(28,2)		default 0,
	[Forecast_9]			decimal(28,2)		default 0,
	[Forecast_10]			decimal(28,2)		default 0,
	[Forecast_11]			decimal(28,2)		default 0,
	[Forecast_12]			decimal(28,2)		default 0,
	[SourceFile]			nvarchar(100)		null,
	[SourceURL]				nvarchar(1000)		null,
	[Worksheet]				nvarchar(100)		null,
	[TemplateCode]			nvarchar(50)		null,
	[ViewYearSixMonths]	nvarchar(50)		null,
	[ViewYearMonth]		nvarchar(50)		null,
	[ViewYearQuarter]		nvarchar(50)		null,
	[ScenarioStatus]		int					null,
	[LoadDateTime]			datetime				default getdate(),
					) on [PRIMARY]
go

create unique index idx_coalperformance_unique_cparchiveid
on [archive].[CoalPerformance] ([CPArchiveID])

create nonclustered index ncidx_coalperformance_coalperformanceid
on [archive].[CoalPerformance] ([CoalPerformanceID])