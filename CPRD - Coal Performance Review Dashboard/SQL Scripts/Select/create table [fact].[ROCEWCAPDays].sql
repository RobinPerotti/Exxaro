USE [ManualCapture]
GO

/****** Object:  Table [fact].[ROCEWCAPDays]    Script Date: 2026/10/06 20:17:42 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO
--drop table [fact].[ROCEWCAPDays]
CREATE TABLE [fact].[ROCEWCAPDays](
	[ROCEWCAPDaysID]		bigint identity(1,1) primary key,
	[RawDataID]				bigint				null,
	[ExcelRowNumber]		int					null,
	[KPI]						nvarchar(200)		null,
	[FinancialYear]		int					null,
	[FinancialPeriod]		int					null,
	[Scenario]				nvarchar(20)		null,
	[ScenarioSub]			nvarchar(20)		null,
	[PeriodRef]				int					null,
	[Month_Name]			nvarchar(20)		null,
	[Month_Short]			nvarchar(3)			null,
	[YearTxt]				nvarchar(4)			null,
	[MonthNoTxt]			nvarchar(2)			null,
	[QuarterNo]				int					null,
	[SixMonthNo]			int					null,
	[TransactionDate]		datetime				null,
	[Amount]					decimal(28, 2)		default 0,
	[Amount_Absolute]		decimal(28, 2)		default 0,
	[Actual]					decimal(28, 2)		default 0,
	[Budget]					decimal(28, 2)		default 0,
	[Forecast]				decimal(28, 2)		default 0,
	[Percent]				decimal(28, 2)		default 0,
	[ActualPercent]		decimal(28, 2)		default 0,
	[BudgetPercent]		decimal(28, 2)		default 0,
	[ForecastPercent]		decimal(28, 2)		default 0,
	[Days]					decimal(28, 2)		default 0,
	[ActualDays]			decimal(28, 2)		default 0,
	[BudgetDays]			decimal(28, 2)		default 0,
	[ForecastDays]			decimal(28, 2)		default 0,
	[Q1Total]				decimal(28, 2)		default 0,
	[Q2Total]				decimal(28, 2)		default 0,
	[Q3Total]				decimal(28, 2)		default 0,
	[Q4Total]				decimal(28, 2)		default 0,
	[1stSixMonthTotal]	decimal(28, 2)		default 0,
	[2ndSixMonthTotal]	decimal(28, 2)		default 0,
	[SourceFile]			nvarchar(1000)		null,
	[SourceURL]				nvarchar(1000)		null,
	[Worksheet]				nvarchar(1000)		null,
	[LoadDate]				datetime				default getdate(),
) on [PRIMARY]
go

create unique index idx_rocewcapdays_unique_rocewcapdaysid 
on [fact].[ROCEWCAPDays] ([ROCEWCAPDaysID])

create nonclustered index incx_rocewcapdays_excelrownumber
on [fact].[ROCEWCAPDays] ([ExcelRowNumber])

create nonclustered index incx_rocewcapdays_kpi
on [fact].[ROCEWCAPDays] ([KPI])

create nonclustered index incx_rocewcapdays_financialyear
on [fact].[ROCEWCAPDays] ([FinancialYear])

create nonclustered index incx_rocewcapdays_financialperiod
on [fact].[ROCEWCAPDays] ([FinancialPeriod])

create nonclustered index incx_rocewcapdays_scenario
on [fact].[ROCEWCAPDays] ([Scenario])

create nonclustered index incx_rocewcapdays_scenariosub
on [fact].[ROCEWCAPDays] ([ScenarioSub])

create nonclustered index incx_rocewcapdays_transactiondate
on [fact].[ROCEWCAPDays] ([TransactionDate])




--select [RawDataID]
--      ,[ExcelRowNumber]
--      ,[KPI]
--      ,[FinancialYear]
--      ,[FinancialPeriod]
--      ,[Scenario]
--      ,[ScenarioSub]
--      ,[PeriodRef]
--      ,[Month_Name]
--      ,[Month_Short]
--      ,[YearTxt]
--      ,[MonthNoTxt]
--      ,[QuarterNo]
--      ,[SixMonthNo]
--      ,[TransactionDate]
--      ,[Amount]
--      ,[Amount_Absolute]
--      ,[Actual]
--      ,[Budget]
--      ,[Forecast]
--      ,[Percent]
--      ,[ActualPercent]
--      ,[BudgetPercent]
--      ,[ForecastPercent]
--      ,[Days]
--		,case when left(Scenario,1) = 'A' then [Days] else 0 end [ActualDays]	
--		,case when left(Scenario,1) = 'B' then [Days] else 0 end [BudgetDays]	
--		,case when left(Scenario,1) = 'F' then [Days] else 0 end [ForecastDays]
--      ,[Q1Total]
--      ,[Q2Total]
--      ,[Q3Total]
--      ,[Q4Total]
--      ,[1stSixMonthTotal]
--      ,[2ndSixMonthTotal]
--      ,[SourceFile]
--      ,[SourceURL]
--      ,[Worksheet]
--      ,[LoadDate]			
--into #RC
--from [fact].[ROCEWCAPDays] (nolock) 

insert into [fact].[ROCEWCAPDays] (
					[RawDataID]				
					,[ExcelRowNumber]		
					,[KPI]						
					,[FinancialYear]		
					,[FinancialPeriod]		
					,[Scenario]				
					,[ScenarioSub]			
					,[PeriodRef]				
					,[Month_Name]			
					,[Month_Short]			
					,[YearTxt]				
					,[MonthNoTxt]			
					,[QuarterNo]				
					,[SixMonthNo]			
					,[TransactionDate]		
					,[Amount]					
					,[Amount_Absolute]		
					,[Actual]					
					,[Budget]					
					,[Forecast]				
					,[Percent]				
					,[ActualPercent]		
					,[BudgetPercent]		
					,[ForecastPercent]		
					,[Days]	
					,[ActualDays]	
					,[BudgetDays]	
					,[ForecastDays]
					,[Q1Total]				
					,[Q2Total]				
					,[Q3Total]				
					,[Q4Total]				
					,[1stSixMonthTotal]	
					,[2ndSixMonthTotal]	
					,[SourceFile]			
					,[SourceURL]				
					,[Worksheet]				
					,[LoadDate])	
SELECT			[RawDataID]				
					,[ExcelRowNumber]		
					,[KPI]						
					,[FinancialYear]		
					,[FinancialPeriod]		
					,[Scenario]				
					,[ScenarioSub]			
					,[PeriodRef]				
					,[Month_Name]			
					,[Month_Short]			
					,[YearTxt]				
					,[MonthNoTxt]			
					,[QuarterNo]				
					,[SixMonthNo]			
					,[TransactionDate]		
					,[Amount]					
					,[Amount_Absolute]		
					,[Actual]					
					,[Budget]					
					,[Forecast]				
					,[Percent]				
					,[ActualPercent]		
					,[BudgetPercent]		
					,[ForecastPercent]		
					,[Days]
					,[ActualDays]	
					,[BudgetDays]	
					,[ForecastDays]					
					,[Q1Total]				
					,[Q2Total]				
					,[Q3Total]				
					,[Q4Total]				
					,[1stSixMonthTotal]	
					,[2ndSixMonthTotal]	
					,[SourceFile]			
					,[SourceURL]				
					,[Worksheet]				
					,[LoadDate]
FROM #RC					