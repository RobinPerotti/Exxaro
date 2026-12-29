truncate table [fact].[ROCEWCAPDays]

INSERT INTO [fact].[ROCEWCAPDays]
           ([RawDataID]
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
           ,[Percentage]
           ,[Days]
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
select     [ROCERawDataID],
           [ExcelRowNumber],
           [KPI],
           '2024'         [FinancialYear],
           '1'            [FinancialPeriod],
           'Budget'       [Scenario],
           'Budget'       [ScenarioSub],
           202401         [PeriodRef],
           'January'      [Month_Name],
           'Jan'          [Month_Short],
           '2024'         [YearTxt],
           '01'           [MonthNoTxt],
           '1'            [QuarterNo],
           '1'            [SixMonthNo],
           '2024-01-31'   [TransactionDate],
           cast(replace([Jan2024],'%','') as decimal(28,2))     [Amount],
           abs(cast(replace([Jan2024],'%','') as decimal(28,2))) [Amount_Absolute],
           cast(replace([Jan2024],'%','') as decimal(28,2))      [Percentage],
           0              [Days],
           cast(replace([Jan2024],'%','') as decimal(28,2))      [Q1Total],
           0              [Q2Total],
           0              [Q3Total],
           0              [Q4Total],
           cast(replace([Jan2024],'%','') as decimal(28,2))      [1stSixMonthTotal],
           0              [2ndSixMonthTotal],
           '07 Performance overview ROCE and WC July 2026' [SourceFile],
           'https://exxaro.sharepoint.com/:f:/s/FinancialData/IgC5Uh_8BEalR40wbhO0SDZpAQ3417xVglfl382oYXjDHwU?e=BTPwLC' [SourceURL],
           'ROCE Target ' [Worksheet],
           getdate()  [LoadDate]
from        [staging].[ROCERawData] (nolock) ROCEBudget
where      [KPI] = 'Report Value ROCE Core'
union all
select     [ROCERawDataID],
           [ExcelRowNumber],
           [KPI],
           '2024'         [FinancialYear],
           '2'            [FinancialPeriod],
           'Budget'       [Scenario],
           'Budget'       [ScenarioSub],
           202402         [PeriodRef],
           'February'     [Month_Name],
           'Feb'          [Month_Short],
           '2024'         [YearTxt],
           '02'           [MonthNoTxt],
           '1'            [QuarterNo],
           '1'            [SixMonthNo],
           '2024-02-28'   [TransactionDate],
           cast(replace([Feb2024],'%','') as decimal(28,2))     [Amount],
           abs(cast(replace([Feb2024],'%','') as decimal(28,2))) [Amount_Absolute],
           cast(replace([Feb2024],'%','') as decimal(28,2))      [Percentage],
           0              [Days],
           cast(replace([Feb2024],'%','') as decimal(28,2))      [Q1Total],
           0              [Q2Total],
           0              [Q3Total],
           0              [Q4Total],
           cast(replace([Feb2024],'%','') as decimal(28,2))      [1stSixMonthTotal],
           0              [2ndSixMonthTotal],
           '07 Performance overview ROCE and WC July 2026' [SourceFile],
           'https://exxaro.sharepoint.com/:f:/s/FinancialData/IgC5Uh_8BEalR40wbhO0SDZpAQ3417xVglfl382oYXjDHwU?e=BTPwLC' [SourceURL],
           'ROCE Target ' [Worksheet],
           getdate()  [LoadDate]
from        [staging].[ROCERawData] (nolock) ROCEBudget
where      [KPI] = 'Report Value ROCE Core'