
set ansi_nulls on
go

set quoted_identifier on
go
drop table if exists [UAT].[CoalPerformance]

create table [UAT].[CoalPerformance](
	[UATCoalPerformanceID]	bigint identity(1,1) primary key,
	[CPDValidatedID]		bigint				not null,
	[Factor]					decimal(28, 2)		default 1,
	[RowNumber]				int					not null,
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
	[Amount]					decimal(28, 2)		default 0,
	[Amount_Absolute]		decimal(28, 2)		default 0,
	[Actual]					decimal(28, 2)		default 0,
	[Budget]					decimal(28, 2)		default 0,
	[Forecast]				decimal(28, 2)		default 0,
	[Q1toDate]				decimal(28, 2)		default 0,
	[Q2toDate]				decimal(28, 2)		default 0,
	[Q3toDate]				decimal(28, 2)		default 0,
	[Q4toDate]				decimal(28, 2)		default 0,
	[JantoJun]				decimal(28, 2)		default 0,
	[JultoDec]				decimal(28, 2)		default 0,
	[CurrentMonthYTD]		decimal(28, 2)		default 0,
	[WholeYearYTD]			decimal(28, 2)		default 0,
	[Forecast_1]			decimal(28, 2)		default 0,
	[Forecast_2]			decimal(28, 2)		default 0,
	[Forecast_3]			decimal(28, 2)		default 0,
	[Forecast_4]			decimal(28, 2)		default 0,
	[Forecast_5]			decimal(28, 2)		default 0,
	[Forecast_6]			decimal(28, 2)		default 0,
	[Forecast_7]			decimal(28, 2)		default 0,
	[Forecast_8]			decimal(28, 2)		default 0,
	[Forecast_9]			decimal(28, 2)		default 0,
	[Forecast_10]			decimal(28, 2)		default 0,
	[Forecast_11]			decimal(28, 2)		default 0,
	[Forecast_12]			decimal(28, 2)		default 0,
	[SourceFile]			nvarchar(100)		null,
	[SourceURL]				nvarchar(1000)		null,
	[Worksheet]				nvarchar(100)		null,
	[TemplateCode]			nvarchar(50)		null,
	[ViewYearSixMonths]	nvarchar(50)		null,
	[ViewYearMonth]		nvarchar(50)		null,
	[ViewYearQuarter]		nvarchar(50)		null,
	[ScenarioStatus]		int					default 1,
	[LoadDateTime]			datetime				default getdate(),
) on [PRIMARY]
go

create unique index ncidx_coalperformance_unique_uatcoalperformanceid
on [UAT].[CoalPerformance] ([UATCoalPerformanceID])

create nonclustered index ncncidx_coalperformance_rownumber
on [UAT].[CoalPerformance] ([RowNumber])

create nonclustered index ncncidx_coalperformance_header
on [UAT].[CoalPerformance] ([Header])

create nonclustered index ncncidx_coalperformance_kpi
on [UAT].[CoalPerformance] ([KPI])

create nonclustered index ncncidx_coalperformance_kpi_sub
on [UAT].[CoalPerformance] ([KPI_Sub])

create nonclustered index ncncidx_coalperformance_kpi_sub2
on [UAT].[CoalPerformance] ([KPI_Sub2])

create nonclustered index ncncidx_coalperformance_kpi_sub3
on [UAT].[CoalPerformance] ([KPI_Sub3])

create nonclustered index ncncidx_coalperformance_kpi_sub4
on [UAT].[CoalPerformance] ([KPI_Sub4])

create nonclustered index ncncidx_coalperformance_kpi_sub5
on [UAT].[CoalPerformance] ([KPI_Sub5])

set ansi_nulls on
go

set quoted_identifier on
go
SELECT	CPDValidatedID, 1 Factor, RowNumber, Header, KPI, KPI_Sub, KPI_Sub2, KPI_Sub3, KPI_Sub4, KPI_Sub5, FinancialYear, FinancialPeriod, Scenario, ScenarioSub, PeriodRef, Month_Name, Month_Short, YearTxt, MonthNoTxt, 
         TransactionDate, Amount, Amount_Absolute, Actual, Budget, Forecast, Q1toDate, Q2toDate, Q3toDate, Q4toDate, JantoJun, JultoDec, CurrentMonthYTD, WholeYearYTD, Forecast_1, Forecast_2, Forecast_3, Forecast_4, Forecast_5, 
         Forecast_6, Forecast_7, Forecast_8, Forecast_9, Forecast_10, Forecast_11, Forecast_12, SourceFile, SourceURL, Worksheet, TemplateCode, ViewYearSixMonths, ViewYearMonth, ViewYearQuarter, ScenarioStatus, 
         [LoadDateTime]
into		#CP1
FROM     fact.CoalPerformance

drop table if exists [fact].[CoalPerformance]

create table [fact].[CoalPerformance](
	[CoalPerformanceID]	bigint identity(1,1) primary key,
	[CPDValidatedID]		bigint				not null,
	[Factor]					decimal(28, 2)		default 1,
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
	[Amount]					decimal(28, 2)		default 0,
	[Amount_Absolute]		decimal(28, 2)		default 0,
	[Actual]					decimal(28, 2)		default 0,
	[Budget]					decimal(28, 2)		default 0,
	[Forecast]				decimal(28, 2)		default 0,
	[Q1toDate]				decimal(28, 2)		default 0,
	[Q2toDate]				decimal(28, 2)		default 0,
	[Q3toDate]				decimal(28, 2)		default 0,
	[Q4toDate]				decimal(28, 2)		default 0,
	[JantoJun]				decimal(28, 2)		default 0,
	[JultoDec]				decimal(28, 2)		default 0,
	[CurrentMonthYTD]		decimal(28, 2)		default 0,
	[WholeYearYTD]			decimal(28, 2)		default 0,
	[Forecast_1]			decimal(28, 2)		default 0,
	[Forecast_2]			decimal(28, 2)		default 0,
	[Forecast_3]			decimal(28, 2)		default 0,
	[Forecast_4]			decimal(28, 2)		default 0,
	[Forecast_5]			decimal(28, 2)		default 0,
	[Forecast_6]			decimal(28, 2)		default 0,
	[Forecast_7]			decimal(28, 2)		default 0,
	[Forecast_8]			decimal(28, 2)		default 0,
	[Forecast_9]			decimal(28, 2)		default 0,
	[Forecast_10]			decimal(28, 2)		default 0,
	[Forecast_11]			decimal(28, 2)		default 0,
	[Forecast_12]			decimal(28, 2)		default 0,
	[SourceFile]			nvarchar(100)		null,
	[SourceURL]				nvarchar(1000)		null,
	[Worksheet]				nvarchar(100)		null,
	[TemplateCode]			nvarchar(50)		null,
	[ViewYearSixMonths]	nvarchar(50)		null,
	[ViewYearMonth]		nvarchar(50)		null,
	[ViewYearQuarter]		nvarchar(50)		null,
	[ScenarioStatus]		int					default 1,
	[LoadDateTime]			datetime				default getdate(),
) on [PRIMARY]
go

create unique index ncidx_coalperformance_unique_coalperformanceid
on [fact].[CoalPerformance] ([CoalPerformanceID])

create nonclustered index ncncidx_coalperformance_cpdvalidatedid
on [fact].[CoalPerformance] ([CPDValidatedID])

create nonclustered index ncncidx_coalperformance_rownumber
on [fact].[CoalPerformance] ([RowNumber])

create nonclustered index ncncidx_coalperformance_header
on [fact].[CoalPerformance] ([Header])

create nonclustered index ncncidx_coalperformance_kpi
on [fact].[CoalPerformance] ([KPI])

create nonclustered index ncncidx_coalperformance_kpi_sub
on [fact].[CoalPerformance] ([KPI_Sub])

create nonclustered index ncncidx_coalperformance_kpi_sub2
on [fact].[CoalPerformance] ([KPI_Sub2])

create nonclustered index ncncidx_coalperformance_kpi_sub3
on [fact].[CoalPerformance] ([KPI_Sub3])

create nonclustered index ncncidx_coalperformance_kpi_sub4
on [fact].[CoalPerformance] ([KPI_Sub4])

create nonclustered index ncncidx_coalperformance_kpi_sub5
on [fact].[CoalPerformance] ([KPI_Sub5])

insert into fact.CoalPerformance (
			CPDValidatedID, Factor, RowNumber, Header, KPI, KPI_Sub, KPI_Sub2, KPI_Sub3, KPI_Sub4, KPI_Sub5, FinancialYear, FinancialPeriod, Scenario, ScenarioSub, PeriodRef, Month_Name, Month_Short, YearTxt, MonthNoTxt, 
         TransactionDate, Amount, Amount_Absolute, Actual, Budget, Forecast, Q1toDate, Q2toDate, Q3toDate, Q4toDate, JantoJun, JultoDec, CurrentMonthYTD, WholeYearYTD, Forecast_1, Forecast_2, Forecast_3, Forecast_4, Forecast_5, 
         Forecast_6, Forecast_7, Forecast_8, Forecast_9, Forecast_10, Forecast_11, Forecast_12, SourceFile, SourceURL, Worksheet, TemplateCode, ViewYearSixMonths, ViewYearMonth, ViewYearQuarter, ScenarioStatus, 
         [LoadDateTime])
SELECT	CPDValidatedID, Factor, RowNumber, Header, KPI, KPI_Sub, KPI_Sub2, KPI_Sub3, KPI_Sub4, KPI_Sub5, FinancialYear, FinancialPeriod, Scenario, ScenarioSub, PeriodRef, Month_Name, Month_Short, YearTxt, MonthNoTxt, 
         TransactionDate, Amount, Amount_Absolute, Actual, Budget, Forecast, Q1toDate, Q2toDate, Q3toDate, Q4toDate, JantoJun, JultoDec, CurrentMonthYTD, WholeYearYTD, Forecast_1, Forecast_2, Forecast_3, Forecast_4, Forecast_5, 
         Forecast_6, Forecast_7, Forecast_8, Forecast_9, Forecast_10, Forecast_11, Forecast_12, SourceFile, SourceURL, Worksheet, TemplateCode, ViewYearSixMonths, ViewYearMonth, ViewYearQuarter, ScenarioStatus, 
         [LoadDateTime]
from		#CP1

set ansi_nulls on
go

set quoted_identifier on
go


SELECT	CoalPerformanceID, CPDValidatedID, 1 Factor, RowNumber, Header, KPI, KPI_Sub, KPI_Sub2, KPI_Sub3, KPI_Sub4, KPI_Sub5, FinancialYear, FinancialPeriod, Scenario, ScenarioSub, PeriodRef, Month_Name, Month_Short, YearTxt, MonthNoTxt, 
         TransactionDate, Amount, Amount_Absolute, Actual, Budget, Forecast, Q1toDate, Q2toDate, Q3toDate, Q4toDate, JantoJun, JultoDec, CurrentMonthYTD, WholeYearYTD, Forecast_1, Forecast_2, Forecast_3, Forecast_4, Forecast_5, 
         Forecast_6, Forecast_7, Forecast_8, Forecast_9, Forecast_10, Forecast_11, Forecast_12, SourceFile, SourceURL, Worksheet, TemplateCode, ViewYearSixMonths, ViewYearMonth, ViewYearQuarter, ScenarioStatus, LoadDateTime
into		#CPARC			
FROM     archive.CoalPerformance

drop table if exists [archive].[CoalPerformance]

create table [archive].[CoalPerformance](
	[CPArchiveID]			bigint identity(1,1) primary key,
	[CoalPerformanceID]	bigint				not null,
	[CPDValidatedID]		bigint				not null,
	[Factor]					decimal(28, 2)		default 1,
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
	[Amount]					decimal(28, 2)		default 0,
	[Amount_Absolute]		decimal(28, 2)		default 0,
	[Actual]					decimal(28, 2)		default 0,
	[Budget]					decimal(28, 2)		default 0,
	[Forecast]				decimal(28, 2)		default 0,
	[Q1toDate]				decimal(28, 2)		default 0,
	[Q2toDate]				decimal(28, 2)		default 0,
	[Q3toDate]				decimal(28, 2)		default 0,
	[Q4toDate]				decimal(28, 2)		default 0,
	[JantoJun]				decimal(28, 2)		default 0,
	[JultoDec]				decimal(28, 2)		default 0,
	[CurrentMonthYTD]		decimal(28, 2)		default 0,
	[WholeYearYTD]			decimal(28, 2)		default 0,
	[Forecast_1]			decimal(28, 2)		default 0,
	[Forecast_2]			decimal(28, 2)		default 0,
	[Forecast_3]			decimal(28, 2)		default 0,
	[Forecast_4]			decimal(28, 2)		default 0,
	[Forecast_5]			decimal(28, 2)		default 0,
	[Forecast_6]			decimal(28, 2)		default 0,
	[Forecast_7]			decimal(28, 2)		default 0,
	[Forecast_8]			decimal(28, 2)		default 0,
	[Forecast_9]			decimal(28, 2)		default 0,
	[Forecast_10]			decimal(28, 2)		default 0,
	[Forecast_11]			decimal(28, 2)		default 0,
	[Forecast_12]			decimal(28, 2)		default 0,
	[SourceFile]			nvarchar(100)		null,
	[SourceURL]				nvarchar(1000)		null,
	[Worksheet]				nvarchar(100)		null,
	[TemplateCode]			nvarchar(50)		null,
	[ViewYearSixMonths]	nvarchar(50)		null,
	[ViewYearMonth]		nvarchar(50)		null,
	[ViewYearQuarter]		nvarchar(50)		null,
	[ScenarioStatus]		int					default 1,
	[LoadDateTime]			datetime				default getdate(),
) on [PRIMARY]
go

create unique index ncidx_coalperformance_unique_cparchiveid
on [archive].[CoalPerformance] ([CPArchiveID])

create nonclustered index ncidx_coalperformance_coalperformanceid
on [archive].[CoalPerformance] ([CoalPerformanceID])

create nonclustered index ncncidx_coalperformance_cpdvalidatedid
on [archive].[CoalPerformance] ([CPDValidatedID])

insert into [archive].[CoalPerformance] (
			CoalPerformanceID, CPDValidatedID, Factor, RowNumber, Header, KPI, KPI_Sub, KPI_Sub2, KPI_Sub3, KPI_Sub4, KPI_Sub5, FinancialYear, FinancialPeriod, Scenario, ScenarioSub, PeriodRef, Month_Name, Month_Short, YearTxt, MonthNoTxt, 
         TransactionDate, Amount, Amount_Absolute, Actual, Budget, Forecast, Q1toDate, Q2toDate, Q3toDate, Q4toDate, JantoJun, JultoDec, CurrentMonthYTD, WholeYearYTD, Forecast_1, Forecast_2, Forecast_3, Forecast_4, Forecast_5, 
         Forecast_6, Forecast_7, Forecast_8, Forecast_9, Forecast_10, Forecast_11, Forecast_12, SourceFile, SourceURL, Worksheet, TemplateCode, ViewYearSixMonths, ViewYearMonth, ViewYearQuarter, ScenarioStatus, LoadDateTime)
SELECT	distinct CoalPerformanceID, CPDValidatedID, Factor, RowNumber, Header, KPI, KPI_Sub, KPI_Sub2, KPI_Sub3, KPI_Sub4, KPI_Sub5, FinancialYear, FinancialPeriod, Scenario, ScenarioSub, PeriodRef, Month_Name, Month_Short, YearTxt, MonthNoTxt, 
         TransactionDate, Amount, Amount_Absolute, Actual, Budget, Forecast, Q1toDate, Q2toDate, Q3toDate, Q4toDate, JantoJun, JultoDec, CurrentMonthYTD, WholeYearYTD, Forecast_1, Forecast_2, Forecast_3, Forecast_4, Forecast_5, 
         Forecast_6, Forecast_7, Forecast_8, Forecast_9, Forecast_10, Forecast_11, Forecast_12, SourceFile, SourceURL, Worksheet, TemplateCode, ViewYearSixMonths, ViewYearMonth, ViewYearQuarter, ScenarioStatus, LoadDateTime
from		#CPARC	