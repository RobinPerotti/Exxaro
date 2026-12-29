INSERT INTO [fact].[CoalPerformance]
           ([CPDValidatedID]
           ,[RowNumber]
           ,[Header]
           ,[KPI]
           ,[KPI_Sub]
           ,[KPI_Sub2]
           ,[KPI_Sub3]
           ,[KPI_Sub4]
           ,[KPI_Sub5]
           ,[FinancialYear]
           ,[FinancialPeriod]
           ,[Scenario]
           ,[ScenarioSub]
           ,[PeriodRef]
           ,[Month_Name]
           ,[Month_Short]
           ,[YearTxt]
           ,[MonthNoTxt]
           ,[TransactionDate]
           ,[Amount]
           ,[Amount_Absolute]
           ,[Actual]
           ,[Budget]
           ,[Forecast]
           ,[Q1toDate]
           ,[Q2toDate]
           ,[Q3toDate]
           ,[Q4toDate]
           ,[JantoJun]
           ,[JultoDec]
           ,[CurrentMonthYTD]
           ,[WholeYearYTD]
           ,[Forecast_1]
           ,[Forecast_2]
           ,[Forecast_3]
           ,[Forecast_4]
           ,[Forecast_5]
           ,[Forecast_6]
           ,[Forecast_7]
           ,[Forecast_8]
           ,[Forecast_9]
           ,[Forecast_10]
           ,[Forecast_11]
           ,[Forecast_12]
           ,[SourceFile]
           ,[SourceURL]
           ,[Worksheet]
           ,[TemplateCode]
           ,[ViewYearSixMonths]
           ,[ViewYearMonth]
           ,[ViewYearQuarter]
           ,[ScenarioStatus]
           ,[LoadDate])
select  [CPDValidatedID]
           ,[RowNumber]
           ,[Header]
           ,[KPI]
           ,[KPI_Sub]
           ,[KPI_Sub2]
           ,[KPI_Sub3]
           ,[KPI_Sub4]
           ,[KPI_Sub5]
           ,[FinancialYear]
           ,[FinancialPeriod]
           ,[Scenario]
           ,[ScenarioSub]
           ,[PeriodRef]
           ,[MonthName]
           ,left([MonthName],3) [Month_Short]
           ,cast([FinancialYear] as nvarchar(4)) [YearTxt]
           ,right(cast([PeriodRef]as nvarchar(6)),2) [MonthNoTxt]
           ,cast(concat('01/',case when len([FinancialPeriod]) = 1 then '0'  else '' end,cast([FinancialPeriod] as nvarchar(2)),'/2024') as datetime) [TransactionDate]
           ,[Amount]                            [Amount] 
           ,abs([Amount])                       [Amount_Absolute] 
           ,0              [Actual] 
           ,[Amount]       [Budget]
           ,0              [Forecast]
           ,[Q1toDate]
           ,[Q2toDate]
           ,[Q3toDate]
           ,[Q4toDate]
           ,[JantoJun]
           ,[JultoDec]
           ,[CurrentMonthYTD]
           ,[WholeYearYTD]
           ,0              [Forecast_1] 
           ,0              [Forecast_2] 
           ,0              [Forecast_3] 
           ,0              [Forecast_4] 
           ,0              [Forecast_5] 
           ,0              [Forecast_6] 
           ,0              [Forecast_7] 
           ,0              [Forecast_8] 
           ,0              [Forecast_9] 
           ,0              [Forecast_10] 
           ,0              [Forecast_11] 
           ,0              [Forecast_12] 
           ,[SourceFile]
           ,[SourceURL]
           ,[Worksheet]
           ,'2026FC9' [TemplateCode]
           ,case when [FinancialPeriod] < 7 then '2026 Jan - Jun' else '2026 Jul - Dec' end                                        [ViewYearSixMonths] 
           ,concat('2026 ',[MonthName])                                         [ViewYearMonth] 
           ,case when [FinancialPeriod] < 4 then '2026 Q1'
            when [FinancialPeriod] = 4 then '2026 Q2'
            when [FinancialPeriod] = 5 then '2026 Q2'
            when [FinancialPeriod] = 6 then '2026 Q2'
            when [FinancialPeriod] = 7 then '2026 Q3'
            when [FinancialPeriod] = 8 then '2026 Q3'
            when [FinancialPeriod] = 9 then '2026 Q3'
            else '2026 Q4' end [ViewYearQuarter] 
           ,1 [ScenarioStatus]
           ,getdate() [LoadDate]
  FROM [staging].[CPDValidatedData] 
  where FinancialYear = 2026
   and Scenario = 'Budget'
   and ScenarioSub = 'Forecast_9'


                                                
                                                
                                                
                                                
                                                
                                                
                                                
                                                
                                                
                                                
                                                
                                                
                                                

                                                
                                                