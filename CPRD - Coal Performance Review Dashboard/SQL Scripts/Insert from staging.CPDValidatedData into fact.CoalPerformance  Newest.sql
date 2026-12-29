declare     @TemplateCode     nvarchar(100)  =  '2026FC10'
declare     @SourceFile       nvarchar(100)  =  '|##| Coal Performance Dashboard Data |MonthName| |FinancialYear| (incl FC|MonthNo|) values.xlsx'
declare     @SourceURL        nvarchar(1000) =  'https://exxaro.sharepoint.com/:f:/s/FinancialData/IgC5Uh_8BEalR40wbhO0SDZpAQ3417xVglfl382oYXjDHwU?e=LYimD1'
declare     @ScenarioStatus   int            =  1

insert into       fact.CoalPerformance
                  (CPDValidatedID, RowNumber, Header, KPI, KPI_Sub, KPI_Sub2, KPI_Sub3, KPI_Sub4, KPI_Sub5, FinancialYear, FinancialPeriod, Scenario, ScenarioSub, PeriodRef, Month_Name, Month_Short, YearTxt, MonthNoTxt, TransactionDate, 
                  Amount, Amount_Absolute, Actual, Budget, Forecast, Q1toDate, Q2toDate, Q3toDate, Q4toDate, JantoJun, JultoDec, CurrentMonthYTD, WholeYearYTD, Forecast_1, Forecast_2, Forecast_3, Forecast_4, Forecast_5, Forecast_6, 
                  Forecast_7, Forecast_8, Forecast_9, Forecast_10, Forecast_11, Forecast_12, SourceFile, SourceURL, Worksheet, TemplateCode, ViewYearSixMonths, ViewYearMonth, ViewYearQuarter, ScenarioStatus, LoadDate)
select            [CPDValidatedID], [RowNumber], [Header], [KPI], [KPI_Sub], [KPI_Sub2], [KPI_Sub3], [KPI_Sub4], [KPI_Sub5], 
                  [FinancialYear], [FinancialPeriod], [Scenario], [ScenarioSub], 
                  (([FinancialYear] *100) + [FinancialPeriod])                                        [PeriodRef], 
                  [MonthName], left([MonthName], 3) [Month_Short], 
                  cast(FinancialYear as nvarchar(4))                                                  [YearTxt], 
                  right(cast(PeriodRef as nvarchar(6)), 2)                                            [MonthNoTxt], 
                  datefromparts([FinancialYear],[FinancialPeriod],15)                                 [TransactionDate], 
                  [Amount]                                                                            [Amount], 
                  abs([Amount])                                                                       [Amount_Absolute], 
                  case when [Scenario] = 'Actual' then [Amount] else 0 end                            [Actual], 
                  case when [Scenario] = 'Budget' then [Amount] else 0 end                            [Budget], 
                  case when [Scenario] = 'Forecast' then [Amount] else 0 end                          [Forecast], 
                  [Q1toDate], [Q2toDate], [Q3toDate], [Q4toDate], 
                  [JantoJun], [JultoDec], [CurrentMonthYTD], [WholeYearYTD], 
                  case when right([ScenarioSub], 1) = '1'   then [Amount] else 0 end                  [Forecast_1], 
                  case when right([ScenarioSub], 1) = '2'   then [Amount] else 0 end                  [Forecast_2], 
                  case when right([ScenarioSub], 1) = '3'   then [Amount] else 0 end                  [Forecast_3], 
                  case when right([ScenarioSub], 1) = '4'   then [Amount] else 0 end                  [Forecast_4], 
                  case when right([ScenarioSub], 1) = '5'   then [Amount] else 0 end                  [Forecast_5], 
                  case when right([ScenarioSub], 1) = '6'   then [Amount] else 0 end                  [Forecast_6], 
                  case when right([ScenarioSub], 1) = '7'   then [Amount] else 0 end                  [Forecast_7], 
                  case when right([ScenarioSub], 1) = '8'   then [Amount] else 0 end                  [Forecast_8], 
                  case when right([ScenarioSub], 1) = '9'   then [Amount] else 0 end                  [Forecast_9], 
                  case when right([ScenarioSub], 1) = '0'   then [Amount] else 0 end                  [Forecast_10], 
                  case when right([ScenarioSub], 2) = '11'  then [Amount] else 0 end                  [Forecast_11], 
                  case when right([ScenarioSub], 2) = '12'  then [Amount] else 0 end                  [Forecast_12], 
                  isnull([SourceFile],replace(replace(replace(replace(@SourceFile,
                  '|##|',concat(case when len([ScenarioSub]) = 11 then '' else '0' end,
                         case when len([ScenarioSub]) = 11 
                              then cast(right([ScenarioSub],2) as nvarchar(2)) 
                              else cast(right([ScenarioSub],1) as nvarchar(1)) end)),
                  '|MonthName|',[MonthName]),
                  '|FinancialYear|',cast([FinancialYear] as nvarchar(4))),
                  '|MonthNo|',case when len([ScenarioSub]) = 11 
                              then cast(right([ScenarioSub],2) as nvarchar(2)) 
                              else cast(right([ScenarioSub],1) as nvarchar(1)) end))                  [SourceFile],
                  isnull([SourceURL],@SourceURL)                                                      [SourceURL], 
                  isnull([Worksheet],case when [ScenarioSub] like 'F%' 
                                          then concat('FC', replace(right([ScenarioSub],2),'_','')) 
                                          else [ScenarioSub] end)                                     [Worksheet], 
                  isnull([TemplateCode],@TemplateCode)                                                [TemplateCode], 
                  case when [FinancialPeriod] < 7 
                       then concat(cast([FinancialYear] as nvarchar(4)), ' Jan - Jun') 
                       else concat(cast([FinancialYear] as nvarchar(4)), ' Jul - Dec') end              [ViewYearSixMonths], 
                  concat(cast([FinancialYear] as nvarchar(4)), ' ', [MonthName])                      [ViewYearMonth], 
                  case when [FinancialPeriod] < 4 
                       then concat(cast([FinancialYear] as nvarchar(4)), ' Q1') 
                       when [FinancialPeriod] = 4 
                       then concat(cast([FinancialYear] as nvarchar(4)), ' Q2') 
                       when [FinancialPeriod] = 5 
                       then concat(cast([FinancialYear] as nvarchar(4)), ' Q2') 
                       when [FinancialPeriod] = 6 
                       then concat(cast([FinancialYear] as nvarchar(4)), ' Q2') 
                       when [FinancialPeriod] = 7 
                       then concat(cast([FinancialYear] as nvarchar(4)), ' Q3') 
                       when [FinancialPeriod] = 8 
                       then concat(cast([FinancialYear] as nvarchar(4)), ' Q3') 
                       when [FinancialPeriod] = 9 
                       then concat(cast([FinancialYear] as nvarchar(4)), ' Q3') 
                       else concat(cast([FinancialYear] as nvarchar(4)), ' Q4') end                   [ViewYearQuarter], 
                  @ScenarioStatus                                                                     [ScenarioStatus], 
                  getdate()                                                                           [LoadDate]
from              [staging].[CPDValidatedData] (nolock)
where             [FinancialYear]      =  2026
--  and             [FinancialPeriod]    =  9
  and             [Scenario]           =  'Actual'
  and             [ScenarioSub]        =  'Forecast_10'
--  and             [ValidationStatus]   =  0


                                                
                                                
                                                
                                                
                                                
                                                
                                                
                                                
                                                
                                                
                                                
                                                

                                                
                                                