declare     @ValidationStatus int            =  1
declare     @For              nvarchar(20)   = 'Forecast' 
declare     @Bud              nvarchar(20)   = 'Budget' 
declare     @Act              nvarchar(20)   = 'Actual' 
declare     @SourceFile       nvarchar(100)  =  '|##| Coal Performance Dashboard Data |MonthName| |FinancialYear| (incl FC|MonthNo|) values.xlsx'
declare     @SourceURL        nvarchar(1000) =  'https://exxaro.sharepoint.com/:f:/s/FinancialData/IgC5Uh_8BEalR40wbhO0SDZpAQ3417xVglfl382oYXjDHwU?e=LYimD1'

         insert into       [staging].[CPDValidatedData]
                          ([CPDRawDataID], [RowNumber], [Header], [KPI], [KPI_Sub], [KPI_Sub2], [KPI_Sub3], [KPI_Sub4], [KPI_Sub5]
                          ,[FinancialYear], [FinancialPeriod], [Scenario], [ScenarioSub], [PeriodRef], [MonthName], [YearTxt]
                          ,[MonthNoTxt], [Amount], [Amount_Absolute], [Actual], [Budget], [Forecast]
                          ,[Q1toDate], [Q2toDate], [Q3toDate], [Q4toDate], [JantoJun], [JultoDec], [CurrentMonthYTD], [WholeYearYTD]
                          ,[SourceFile], [SourceURL], [Worksheet], [TemplateCode], [ValidationStatus], [LoadDate])
         select            [t].[CPDRawDataID]                                                [CPDRawDataID], 
                           case when isnumeric([ColumnN]) = 0 
                           then cast([CPDRawDataID] as nvarchar(4)) else [ColumnN] end       [RowNumber],
                           ltrim(rtrim([Header]))                                            [Header], 
                           ltrim(rtrim([KPI]))                                               [KPI], 
                           ltrim(rtrim([KPI_Sub]))                                           [KPI_Sub], 
                           ltrim(rtrim([KPI_Sub2]))                                          [KPI_Sub2],
                           ltrim(rtrim([KPI_Sub3]))                                          [KPI_Sub3],
                           ltrim(rtrim([KPI_Sub4]))                                          [KPI_Sub4],
                           ltrim(rtrim([KPI_Sub5]))                                          [KPI_Sub5],
                           [Year]                                                            [FinancialYear], 
                           [V].[FinancialPeriod]                                             [FinancialPeriod],
                           [Scenario]                                                        [Scenario], 
                           [ScenarioSub]                                                     [ScenarioSub],
                           (([Year] * 100) + [V].[FinancialPeriod])                          [PeriodRef], 
                           [V].[MonthName]                                                   [MonthName],
                           cast([Year] as nvarchar(4))                                       [YearTxt],
                           concat(case when len([V].[FinancialPeriod]) = 1                   
                           then '0' else '' end,
                           cast([V].[FinancialPeriod] as nvarchar(2)))                       [MonthNoTxt],
                           [V].[Amount]                                                      [Amount],
                           abs([V].[Amount])                                                 [Amount_Absolute],
                           case [Scenario] when @Act then [V].[Amount] else 0 end            [Actual], 
                           case [Scenario] when @Bud then [V].[Amount] else 0 end            [Budget], 
                           case [Scenario] when @For then [V].[Amount] else 0 end            [Forecast],
                           try_cast([ColumnO] as float)                                      [Q1toDate], 
                           try_cast([ColumnP] as float)                                      [Q2toDate], 
                           try_cast([ColumnQ] as float)                                      [Q3toDate], 
                           try_cast([ColumnR] as float)                                      [Q4toDate], 
                           try_cast([ColumnS] as float)                                      [JantoJun], 
                           try_cast([ColumnT] as float)                                      [JultoDec],
                           try_cast([ColumnU] as float)                                      [CurrentMonthYTD],
                           try_cast([ColumnV] as float)                                      [WholeYearYTD], 
                           isnull([t].[SourceFile],replace(replace(replace(replace(
                           @SourceFile,'|##|',concat(case when 
                           len([V].[FinancialPeriod]) = 1 then '0' else '' end,
                           cast([V].[FinancialPeriod] as nvarchar(2)))),'|MonthName|',
                           [V].[MonthName]),'|FinancialYear|',cast([Year] as 
                           nvarchar(4))),'|MonthNo|',cast([V].[FinancialPeriod] 
                           as nvarchar(2))))                                                 [SourceFile], 
                           isnull([t].[SourceURL],@SourceURL)                                [SourceURL], 
                           isnull([t].[Worksheet],[ScenarioSub])                             [Worksheet], 
                           isnull([t].[TemplateCode],concat(cast([Year] as 
                           nvarchar(4)),[ScenarioSub]))                                      [TemplateCode], 
                           @ValidationStatus                                                 [ValidationStatus],
                           getdate()                                                         [LoadDate] 
         from              [staging].[CPDRawData] (nolock) [t]
         cross apply       (values  (1,  'January',   try_cast(t.[ColumnB] as float)),
                                    (2,  'February',  try_cast(t.[ColumnC] as float)),
                                    (3,  'March',     try_cast(t.[ColumnD] as float)),
                                    (4,  'April',     try_cast(t.[ColumnE] as float)),
                                    (5,  'May',       try_cast(t.[ColumnF] as float)),
                                    (6,  'June',      try_cast(t.[ColumnG] as float)),
                                    (7,  'July',      try_cast(t.[ColumnH] as float)),
                                    (8,  'August',    try_cast(t.[ColumnI] as float)),
                                    (9,  'September', try_cast(t.[ColumnJ] as float)),
                                    (10, 'October',   try_cast(t.[ColumnK] as float)),
                                    (11, 'November',  try_cast(t.[ColumnL] as float)),
                                    (12, 'December',  try_cast(t.[ColumnM] as float))
                           ) [V] ([FinancialPeriod], [MonthName], [Amount])