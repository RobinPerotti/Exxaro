INSERT INTO       fact.CoalPerformance
                  (CPDValidatedID, RowNumber, Header, KPI, KPI_Sub, KPI_Sub2, KPI_Sub3, KPI_Sub4, KPI_Sub5, FinancialYear, FinancialPeriod, Scenario, ScenarioSub, PeriodRef, Month_Name, Month_Short, YearTxt, MonthNoTxt, TransactionDate, 
                  Amount, Amount_Absolute, Actual, Budget, Forecast, Q1toDate, Q2toDate, Q3toDate, Q4toDate, JantoJun, JultoDec, CurrentMonthYTD, WholeYearYTD, Forecast_1, Forecast_2, Forecast_3, Forecast_4, Forecast_5, Forecast_6, 
                  Forecast_7, Forecast_8, Forecast_9, Forecast_10, Forecast_11, Forecast_12, SourceFile, SourceURL, Worksheet, TemplateCode, ViewYearSixMonths, ViewYearMonth, ViewYearQuarter, ScenarioStatus, LoadDate)
SELECT            CPDValidatedID, RowNumber, Header, KPI, KPI_Sub, KPI_Sub2, KPI_Sub3, KPI_Sub4, KPI_Sub5, FinancialYear, FinancialPeriod, Scenario, ScenarioSub, PeriodRef, [MonthName], left([MonthName], 3) [Month_Short], 
                  cast(FinancialYear as nvarchar(4))                                                  [YearTxt], 
                  right(cast(PeriodRef as nvarchar(6)), 2)                                            [MonthNoTxt], 
                  cast(concat('01/',[MonthNoTxt],'/',[YearTxt]) as datetime)                          [TransactionDate], 
                  [Amount], abs([Amount])                                                             [Amount_Absolute], 
                  case when [Scenario] = 'Actual' then [Amount] else 0 end                            [Actual], 
                  case when [Scenario] = 'Budget' then [Amount] else 0 end                            [Budget], 
                  case when [Scenario] = 'Forecast' then [Amount] else 0 end                          [Forecast], 
                  Q1toDate, Q2toDate, Q3toDate, Q4toDate, JantoJun, JultoDec, CurrentMonthYTD, WholeYearYTD, 
                  case when right([ScenarioSub], 1) = '1' then [Amount] else 0 end                    [Forecast_1], 
                  case when right([ScenarioSub], 1) = '2' then [Amount] else 0 end                    [Forecast_2], 
                  case when right([ScenarioSub], 1) = '3' then [Amount] else 0 end                    [Forecast_3], 
                  case when right([ScenarioSub], 1) = '4' then [Amount] else 0 end                    [Forecast_4], 
                  case when right([ScenarioSub], 1) = '5' then [Amount] else 0 end                    [Forecast_5], 
                  case when right([ScenarioSub], 1) = '6' then [Amount] else 0 end                    [Forecast_6], 
                  case when right([ScenarioSub], 1) = '7' then [Amount] else 0 end                    [Forecast_7], 
                  case when right([ScenarioSub], 1) = '8' then [Amount] else 0 end                    [Forecast_8], 
                  case when right([ScenarioSub], 1) = '9' then [Amount] else 0 end                    [Forecast_9], 
                  case when right([ScenarioSub], 1) = '0' then [Amount] else 0 end                    [Forecast_10], 
                  0 Forecast_11, 0 Forecast_12, SourceFile, SourceURL, Worksheet, 
                  '2026FC10' AS TemplateCode, CASE WHEN [FinancialPeriod] < 7 THEN concat(CAST(FinancialYear AS nvarchar(4)), ' Jan - Jun') 
                  else concat(cast(FinancialYear AS nvarchar(4)), ' Jul - Dec') END AS ViewYearSixMonths, { fn CONCAT(CAST(FinancialYear AS nvarchar(4)), ' ', MonthName) } AS ViewYearMonth, 
                  CASE WHEN [FinancialPeriod] < 4 THEN concat(CAST(FinancialYear AS nvarchar(4)), ' Q1') WHEN [FinancialPeriod] = 4 THEN concat(CAST(FinancialYear AS nvarchar(4)), ' Q2') 
                  WHEN [FinancialPeriod] = 5 THEN concat(CAST(FinancialYear AS nvarchar(4)), ' Q2') WHEN [FinancialPeriod] = 6 THEN concat(CAST(FinancialYear AS nvarchar(4)), ' Q2') 
                  WHEN [FinancialPeriod] = 7 THEN concat(CAST(FinancialYear AS nvarchar(4)), ' Q3') WHEN [FinancialPeriod] = 8 THEN concat(CAST(FinancialYear AS nvarchar(4)), ' Q3') 
                  WHEN [FinancialPeriod] = 9 THEN concat(CAST(FinancialYear AS nvarchar(4)), ' Q3') ELSE concat(CAST(FinancialYear AS nvarchar(4)), ' Q4') END AS ViewYearQuarter, 1 AS ScenarioStatus, GETDATE() AS LoadDate
FROM     staging.CPDValidatedData
WHERE  (FinancialYear = 2024) AND (Scenario = 'Actual') AND (ScenarioSub = 'Actual')


                                                
                                                
                                                
                                                
                                                
                                                
                                                
                                                
                                                
                                                
                                                
                                                

                                                
                                                