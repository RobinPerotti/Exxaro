declare  @ValidationStatus int            =  1
declare  @Fcst             nvarchar(20)   = 'Forecast' 
declare  @Bud              nvarchar(20)   = 'Budget' 
declare  @Act              nvarchar(20)   = 'Actual' 

         insert into       [staging].[CPDValidatedData]
                           (RowNumber, Scenario, ScenarioSub, Header, KPI, KPI_Sub, KPI_Sub2, KPI_Sub3, KPI_Sub4, KPI_Sub5, 
                           FinancialYear, FinancialPeriod, PeriodRef, [MonthName], MonthNoTxt, YearTxt, Amount, Amount_Absolute, 
                           Actual, Budget, Forecast, Q1toDate, Q2toDate, Q3toDate, Q4toDate, JantoJun, JultoDec, CurrentMonthYTD, 
                           WholeYearYTD, SourceFile, SourceURL, Worksheet, TemplateCode, CPDRawDataID, LoadDate, ValidationStatus)
         select            [ColumnN]                                       [RowNumber], 
                           [Scenario]                                      [Scenario], 
                           [ScenarioSub]                                   [ScenarioSub],
                           [Header]                                        [Header], 
                           [KPI]                                           [KPI], 
                           [KPI_Sub]                                       [KPI_Sub], 
                           [KPI_Sub2]                                      [KPI_Sub2], 
                           [KPI_Sub3]                                      [KPI_Sub3], 
                           [KPI_Sub4]                                      [KPI_Sub4], 
                           [KPI_Sub5]                                      [KPI_Sub5], 
                           [Year]                                          [FinancialYear], 
                           1                                               [FinancialPeriod], 
                           (([Year] * 100) + 1)                            [PeriodRef], 
                           'January'                                       [MonthName], 
                           '01'                                            [MonthTxt], 
                           cast([Year] as nvarchar(4))                     [YearTxt], 
                           cast([ColumnB] as float)                        [Amount], 
                           abs(cast([ColumnB] as float))                   [Amount_Absolute], 
                           case [Scenario] 
                           when @Act then cast([ColumnB] as float) 
                           else 0 end                                      [Actual], 
                           CasE [Scenario] 
                           when @Bud then cast([ColumnB] as float) 
                           else 0 end                                      [Budget], 
                           case [Scenario] 
                           when @Fcst then cast([ColumnB] as float) 
                           else 0 end                                      [Forecast], 
                           isnull(cast([ColumnO] as float), 0)             [Q1toDate], 
                           isnull(cast([ColumnP] as float), 0)             [Q2toDate], 
                           isnull(cast([ColumnQ] as float), 0)             [Q3toDate], 
                           isnull(cast([ColumnR] as float), 0)             [Q4toDate], 
                           isnull(cast([ColumnS] as float), 0)             [JantoJun], 
                           isnull(cast([ColumnT] as float), 0)             [JultoDec],
                           isnull(cast([ColumnU] as float), 0)             [CurrentMonthYTD], 
                           isnull(cast([ColumnV] as float), 0)             [WholeYearYTD], 
                           [SourceFile]                                    [SourceFile], 
                           [SourceURL]                                     [SourceURL], 
                           [Worksheet]                                     [Worksheet], 
                           [TemplateCode]                                  [TemplateCode], 
                           [CPDRawDataID]                                  [CPDRawDataID], 
                           getdate()                                       [LoadDate], 
                           @ValidationStatus                               [ValidationStatus]
         from              [staging].[CPDRawData] (nolock)
/*Jan*/  union all
         select            [ColumnN]                                       [RowNumber], 
                           [Scenario]                                      [Scenario], 
                           [ScenarioSub]                                   [ScenarioSub],
                           [Header]                                        [Header], 
                           [KPI]                                           [KPI], 
                           [KPI_Sub]                                       [KPI_Sub], 
                           [KPI_Sub2]                                      [KPI_Sub2], 
                           [KPI_Sub3]                                      [KPI_Sub3], 
                           [KPI_Sub4]                                      [KPI_Sub4], 
                           [KPI_Sub5]                                      [KPI_Sub5], 
                           [Year]                                          [FinancialYear], 
                           2                                               [FinancialPeriod], 
                           (([Year] * 100) + 2)                            [PeriodRef], 
                           'February'                                      [MonthName], 
                           '02'                                            [MonthTxt], 
                           cast([Year] as nvarchar(4))                     [YearTxt], 
                           cast([ColumnC] as float)                        [Amount], 
                           abs(cast([ColumnC] as float))                   [Amount_Absolute], 
                           case [Scenario] 
                           when @Act then cast([ColumnB] as float) 
                           else 0 end                                      [Actual], 
                           CasE [Scenario] 
                           when @Bud then cast([ColumnB] as float) 
                           else 0 end                                      [Budget], 
                           case [Scenario] 
                           when @Fcst then cast([ColumnB] as float) 
                           else 0 end                                      [Forecast],
                           isnull(cast([ColumnO] as float), 0)             [Q1toDate], 
                           isnull(cast([ColumnP] as float), 0)             [Q2toDate], 
                           isnull(cast([ColumnQ] as float), 0)             [Q3toDate], 
                           isnull(cast([ColumnR] as float), 0)             [Q4toDate], 
                           isnull(cast([ColumnS] as float), 0)             [JantoJun], 
                           isnull(cast([ColumnT] as float), 0)             [JultoDec],
                           isnull(cast([ColumnU] as float), 0)             [CurrentMonthYTD], 
                           isnull(cast([ColumnV] as float), 0)             [WholeYearYTD], 
                           [SourceFile], [SourceURL], [Worksheet], 
                           [TemplateCode], [CPDRawDataID], 
                           getdate()                                       [LoadDate], 
                           @ValidationStatus                               [ValidationStatus]
         from              [staging].[CPDRawData] (nolock)
/*Feb*/  union all
         select            [ColumnN]                                       [RowNumber], 
                           [Scenario]                                      [Scenario], 
                           [ScenarioSub]                                   [ScenarioSub],
                           [Header]                                        [Header], 
                           [KPI]                                           [KPI], 
                           [KPI_Sub]                                       [KPI_Sub], 
                           [KPI_Sub2]                                      [KPI_Sub2], 
                           [KPI_Sub3]                                      [KPI_Sub3], 
                           [KPI_Sub4]                                      [KPI_Sub4], 
                           [KPI_Sub5]                                      [KPI_Sub5], 
                           [Year]                                          [FinancialYear], 
                           3                                               [FinancialPeriod], 
                           (([Year] * 100) + 3)                            [PeriodRef], 
                           'March'                                         [MonthName], 
                           '03'                                            [MonthTxt], 
                           cast([Year] as nvarchar(4))                     [YearTxt], 
                           cast([ColumnD] as float)                        [Amount], 
                           abs(cast([ColumnD] as float))                   [Amount_Absolute], 
                           case [Scenario] 
                           when @Act then cast([ColumnB] as float) 
                           else 0 end                                      [Actual], 
                           CasE [Scenario] 
                           when @Bud then cast([ColumnB] as float) 
                           else 0 end                                      [Budget], 
                           case [Scenario] 
                           when @Fcst then cast([ColumnB] as float) 
                           else 0 end                                      [Forecast],
                           isnull(cast([ColumnO] as float), 0)             [Q1toDate], 
                           isnull(cast([ColumnP] as float), 0)             [Q2toDate], 
                           isnull(cast([ColumnQ] as float), 0)             [Q3toDate], 
                           isnull(cast([ColumnR] as float), 0)             [Q4toDate], 
                           isnull(cast([ColumnS] as float), 0)             [JantoJun], 
                           isnull(cast([ColumnT] as float), 0)             [JultoDec],
                           isnull(cast([ColumnU] as float), 0)             [CurrentMonthYTD], 
                           isnull(cast([ColumnV] as float), 0)             [WholeYearYTD], 
                           [SourceFile]                                    [SourceFile], 
                           [SourceURL]                                     [SourceURL], 
                           [Worksheet]                                     [Worksheet], 
                           [TemplateCode]                                  [TemplateCode], 
                           [CPDRawDataID]                                  [CPDRawDataID], 
                           getdate()                                       [LoadDate], 
                           @ValidationStatus                               [ValidationStatus]
         from              [staging].[CPDRawData] (nolock)
/*Mar*/  union all
         select            [ColumnN]                                       [RowNumber], 
                           [Scenario]                                      [Scenario], 
                           [ScenarioSub]                                   [ScenarioSub],
                           [Header]                                        [Header], 
                           [KPI]                                           [KPI], 
                           [KPI_Sub]                                       [KPI_Sub], 
                           [KPI_Sub2]                                      [KPI_Sub2], 
                           [KPI_Sub3]                                      [KPI_Sub3], 
                           [KPI_Sub4]                                      [KPI_Sub4], 
                           [KPI_Sub5]                                      [KPI_Sub5], 
                           [Year]                                          [FinancialYear], 
                           4                                               [FinancialPeriod], 
                           (([Year] * 100) + 4)                            [PeriodRef], 
                           'April'                                         [MonthName], 
                           '04'                                            [MonthTxt], 
                           cast([Year] as nvarchar(4))                     [YearTxt], 
                           cast([ColumnE] as float)                        [Amount], 
                           abs(cast([ColumnE] as float))                   [Amount_Absolute], 
                           case [Scenario] 
                           when @Act then cast([ColumnB] as float) 
                           else 0 end                                      [Actual], 
                           CasE [Scenario] 
                           when @Bud then cast([ColumnB] as float) 
                           else 0 end                                      [Budget], 
                           case [Scenario] 
                           when @Fcst then cast([ColumnB] as float) 
                           else 0 end                                      [Forecast],
                           isnull(cast([ColumnO] as float), 0)             [Q1toDate], 
                           isnull(cast([ColumnP] as float), 0)             [Q2toDate], 
                           isnull(cast([ColumnQ] as float), 0)             [Q3toDate], 
                           isnull(cast([ColumnR] as float), 0)             [Q4toDate], 
                           isnull(cast([ColumnS] as float), 0)             [JantoJun], 
                           isnull(cast([ColumnT] as float), 0)             [JultoDec],
                           isnull(cast([ColumnU] as float), 0)             [CurrentMonthYTD], 
                           isnull(cast([ColumnV] as float), 0)             [WholeYearYTD], 
                           [SourceFile]                                    [SourceFile], 
                           [SourceURL]                                     [SourceURL], 
                           [Worksheet]                                     [Worksheet], 
                           [TemplateCode]                                  [TemplateCode], 
                           [CPDRawDataID]                                  [CPDRawDataID], 
                           getdate()                                       [LoadDate], 
                           @ValidationStatus                               [ValidationStatus]
         from              [staging].[CPDRawData] (nolock)
/*Apr*/  union all
         select            [ColumnN]                                       [RowNumber], 
                           [Scenario]                                      [Scenario], 
                           [ScenarioSub]                                   [ScenarioSub],
                           [Header]                                        [Header], 
                           [KPI]                                           [KPI], 
                           [KPI_Sub]                                       [KPI_Sub], 
                           [KPI_Sub2]                                      [KPI_Sub2], 
                           [KPI_Sub3]                                      [KPI_Sub3], 
                           [KPI_Sub4]                                      [KPI_Sub4], 
                           [KPI_Sub5]                                      [KPI_Sub5], 
                           [Year]                                          [FinancialYear], 
                           5                                               [FinancialPeriod], 
                           (([Year] * 100) + 5)                            [PeriodRef], 
                           'May'                                           [MonthName], 
                           '05'                                            [MonthTxt], 
                           cast([Year] as nvarchar(4))                     [YearTxt], 
                           cast([ColumnF] as float)                        [Amount], 
                           abs(cast([ColumnF] as float))                   [Amount_Absolute], 
                           case [Scenario] 
                           when @Act then cast([ColumnB] as float) 
                           else 0 end                                      [Actual], 
                           CasE [Scenario] 
                           when @Bud then cast([ColumnB] as float) 
                           else 0 end                                      [Budget], 
                           case [Scenario] 
                           when @Fcst then cast([ColumnB] as float) 
                           else 0 end                                      [Forecast], 
                           isnull(cast([ColumnO] as float), 0)             [Q1toDate], 
                           isnull(cast([ColumnP] as float), 0)             [Q2toDate], 
                           isnull(cast([ColumnQ] as float), 0)             [Q3toDate], 
                           isnull(cast([ColumnR] as float), 0)             [Q4toDate], 
                           isnull(cast([ColumnS] as float), 0)             [JantoJun], 
                           isnull(cast([ColumnT] as float), 0)             [JultoDec],
                           isnull(cast([ColumnU] as float), 0)             [CurrentMonthYTD], 
                           isnull(cast([ColumnV] as float), 0)             [WholeYearYTD], 
                           [SourceFile]                                    [SourceFile], 
                           [SourceURL]                                     [SourceURL], 
                           [Worksheet]                                     [Worksheet], 
                           [TemplateCode]                                  [TemplateCode], 
                           [CPDRawDataID]                                  [CPDRawDataID], 
                           getdate()                                       [LoadDate],  
                           @ValidationStatus                               [ValidationStatus]
         from              [staging].[CPDRawData] (nolock)
/*May*/  union all
         select            [ColumnN]                                       [RowNumber], 
                           [Scenario]                                      [Scenario], 
                           [ScenarioSub]                                   [ScenarioSub],
                           [Header]                                        [Header], 
                           [KPI]                                           [KPI], 
                           [KPI_Sub]                                       [KPI_Sub], 
                           [KPI_Sub2]                                      [KPI_Sub2], 
                           [KPI_Sub3]                                      [KPI_Sub3], 
                           [KPI_Sub4]                                      [KPI_Sub4], 
                           [KPI_Sub5]                                      [KPI_Sub5],
                           [Year]                                          [FinancialYear], 
                           6                                               [FinancialPeriod], 
                           (([Year] * 100) + 6)                            [PeriodRef], 
                           'June'                                          [MonthName], 
                           '06'                                            [MonthTxt], 
                           cast([Year] as nvarchar(4))                     [YearTxt], 
                           cast([ColumnG] as float)                        [Amount], 
                           abs(cast([ColumnG] as float))                   [Amount_Absolute], 
                           case [Scenario] 
                           when @Act then cast([ColumnB] as float) 
                           else 0 end                                      [Actual], 
                           CasE [Scenario] 
                           when @Bud then cast([ColumnB] as float) 
                           else 0 end                                      [Budget], 
                           case [Scenario] 
                           when @Fcst then cast([ColumnB] as float) 
                           else 0 end                                      [Forecast], 
                           isnull(cast([ColumnO] as float), 0)             [Q1toDate], 
                           isnull(cast([ColumnP] as float), 0)             [Q2toDate], 
                           isnull(cast([ColumnQ] as float), 0)             [Q3toDate], 
                           isnull(cast([ColumnR] as float), 0)             [Q4toDate], 
                           isnull(cast([ColumnS] as float), 0)             [JantoJun], 
                           isnull(cast([ColumnT] as float), 0)             [JultoDec],
                           isnull(cast([ColumnU] as float), 0)             [CurrentMonthYTD], 
                           isnull(cast([ColumnV] as float), 0)             [WholeYearYTD], 
                           [SourceFile]                                    [SourceFile], 
                           [SourceURL]                                     [SourceURL], 
                           [Worksheet]                                     [Worksheet], 
                           [TemplateCode]                                  [TemplateCode], 
                           [CPDRawDataID]                                  [CPDRawDataID], 
                           getdate()                                       [LoadDate], 
                           @ValidationStatus                               [ValidationStatus]
         from              [staging].[CPDRawData] (nolock)
/*Jun*/  union all
         select            [ColumnN]                                       [RowNumber], 
                           [Scenario]                                      [Scenario], 
                           [ScenarioSub]                                   [ScenarioSub],
                           [Header]                                        [Header], 
                           [KPI]                                           [KPI], 
                           [KPI_Sub]                                       [KPI_Sub], 
                           [KPI_Sub2]                                      [KPI_Sub2], 
                           [KPI_Sub3]                                      [KPI_Sub3], 
                           [KPI_Sub4]                                      [KPI_Sub4], 
                           [KPI_Sub5]                                      [KPI_Sub5],
                           [Year]                                          [FinancialYear], 
                           7                                               [FinancialPeriod], 
                           (([Year] * 100) + 7)                            [PeriodRef], 
                           'July'                                          [MonthName], 
                           '07'                                            [MonthTxt], 
                           cast([Year] as nvarchar(4))                     [YearTxt], 
                           cast([ColumnH] as float)                        [Amount], 
                           abs(cast([ColumnH] as float))                   [Amount_Absolute], 
                           case [Scenario] 
                           when @Act then cast([ColumnB] as float) 
                           else 0 end                                      [Actual], 
                           CasE [Scenario] 
                           when @Bud then cast([ColumnB] as float) 
                           else 0 end                                      [Budget], 
                           case [Scenario] 
                           when @Fcst then cast([ColumnB] as float) 
                           else 0 end                                      [Forecast],
                           isnull(cast([ColumnO] as float), 0)             [Q1toDate], 
                           isnull(cast([ColumnP] as float), 0)             [Q2toDate], 
                           isnull(cast([ColumnQ] as float), 0)             [Q3toDate], 
                           isnull(cast([ColumnR] as float), 0)             [Q4toDate], 
                           isnull(cast([ColumnS] as float), 0)             [JantoJun], 
                           isnull(cast([ColumnT] as float), 0)             [JultoDec],
                           isnull(cast([ColumnU] as float), 0)             [CurrentMonthYTD], 
                           isnull(cast([ColumnV] as float), 0)             [WholeYearYTD], 
                           [SourceFile]                                    [SourceFile], 
                           [SourceURL]                                     [SourceURL], 
                           [Worksheet]                                     [Worksheet], 
                           [TemplateCode]                                  [TemplateCode], 
                           [CPDRawDataID]                                  [CPDRawDataID], 
                           getdate()                                       [LoadDate],  
                           @ValidationStatus                               [ValidationStatus]
         from              [staging].[CPDRawData] (nolock)
/*Jul*/  union all
         select            [ColumnN]                                       [RowNumber], 
                           [Scenario]                                      [Scenario], 
                           [ScenarioSub]                                   [ScenarioSub],
                           [Header]                                        [Header], 
                           [KPI]                                           [KPI], 
                           [KPI_Sub]                                       [KPI_Sub], 
                           [KPI_Sub2]                                      [KPI_Sub2], 
                           [KPI_Sub3]                                      [KPI_Sub3], 
                           [KPI_Sub4]                                      [KPI_Sub4], 
                           [KPI_Sub5]                                      [KPI_Sub5], 
                           [Year]                                          [FinancialYear], 
                           8                                               [FinancialPeriod], 
                           (([Year] * 100) + 8)                            [PeriodRef], 
                           'August'                                        [MonthName], 
                           '08'                                            [MonthTxt], 
                           cast([Year] as nvarchar(4))                     [YearTxt], 
                           cast([ColumnI] as float)                        [Amount], 
                           abs(cast([ColumnI] as float))                   [Amount_Absolute], 
-                           case [Scenario] 
                           when @Act then cast([ColumnB] as float) 
                           else 0 end                                      [Actual], 
                           CasE [Scenario] 
                           when @Bud then cast([ColumnB] as float) 
                           else 0 end                                      [Budget], 
                           case [Scenario] 
                           when @Fcst then cast([ColumnB] as float) 
                           else 0 end                                      [Forecast],
                           isnull(cast([ColumnO] as float), 0)             [Q1toDate], 
                           isnull(cast([ColumnP] as float), 0)             [Q2toDate], 
                           isnull(cast([ColumnQ] as float), 0)             [Q3toDate], 
                           isnull(cast([ColumnR] as float), 0)             [Q4toDate], 
                           isnull(cast([ColumnS] as float), 0)             [JantoJun], 
                           isnull(cast([ColumnT] as float), 0)             [JultoDec],
                           isnull(cast([ColumnU] as float), 0)             [CurrentMonthYTD], 
                           isnull(cast([ColumnV] as float), 0)             [WholeYearYTD], 
                           [SourceFile]                                    [SourceFile], 
                           [SourceURL]                                     [SourceURL], 
                           [Worksheet]                                     [Worksheet], 
                           [TemplateCode]                                  [TemplateCode], 
                           [CPDRawDataID]                                  [CPDRawDataID], 
                           getdate()                                       [LoadDate], 
                           @ValidationStatus                               [ValidationStatus]
         from              [staging].[CPDRawData] (nolock)
/*Aug*/  union all                    
         select            [ColumnN]                                       [RowNumber], 
                           [Scenario]                                      [Scenario], 
                           [ScenarioSub]                                   [ScenarioSub],
                           [Header]                                        [Header], 
                           [KPI]                                           [KPI], 
                           [KPI_Sub]                                       [KPI_Sub], 
                           [KPI_Sub2]                                      [KPI_Sub2], 
                           [KPI_Sub3]                                      [KPI_Sub3], 
                           [KPI_Sub4]                                      [KPI_Sub4], 
                           [KPI_Sub5]                                      [KPI_Sub5],
                           [Year]                                          [FinancialYear], 
                           9                                               [FinancialPeriod], 
                           (([Year] * 100) + 9)                            [PeriodRef], 
                           'September'                                     [MonthName], 
                           '09'                                            [MonthTxt], 
                           cast([Year] as nvarchar(4))                     [YearTxt], 
                           cast([ColumnJ] as float)                        [Amount], 
                           abs(cast([ColumnJ] as float))                   [Amount_Absolute], 
                           case [Scenario] 
                           when @Act then cast([ColumnB] as float) 
                           else 0 end                                      [Actual], 
                           CasE [Scenario] 
                           when @Bud then cast([ColumnB] as float) 
                           else 0 end                                      [Budget], 
                           case [Scenario] 
                           when @Fcst then cast([ColumnB] as float) 
                           else 0 end                                      [Forecast],
                           isnull(cast([ColumnO] as float), 0)             [Q1toDate], 
                           isnull(cast([ColumnP] as float), 0)             [Q2toDate], 
                           isnull(cast([ColumnQ] as float), 0)             [Q3toDate], 
                           isnull(cast([ColumnR] as float), 0)             [Q4toDate], 
                           isnull(cast([ColumnS] as float), 0)             [JantoJun], 
                           isnull(cast([ColumnT] as float), 0)             [JultoDec],
                           isnull(cast([ColumnU] as float), 0)             [CurrentMonthYTD], 
                           isnull(cast([ColumnV] as float), 0)             [WholeYearYTD], 
                           [SourceFile]                                    [SourceFile], 
                           [SourceURL]                                     [SourceURL], 
                           [Worksheet]                                     [Worksheet], 
                           [TemplateCode]                                  [TemplateCode], 
                           [CPDRawDataID]                                  [CPDRawDataID], 
                           getdate()                                       [LoadDate], 
                           @ValidationStatus                               [ValidationStatus]
         from              [staging].[CPDRawData] (nolock)
/*Sep*/  union all
         select            [ColumnN]                                       [RowNumber], 
                           [Scenario]                                      [Scenario], 
                           [ScenarioSub]                                   [ScenarioSub],
                           [Header]                                        [Header], 
                           [KPI]                                           [KPI], 
                           [KPI_Sub]                                       [KPI_Sub], 
                           [KPI_Sub2]                                      [KPI_Sub2], 
                           [KPI_Sub3]                                      [KPI_Sub3], 
                           [KPI_Sub4]                                      [KPI_Sub4], 
                           [KPI_Sub5]                                      [KPI_Sub5],
                           [Year]                                          [FinancialYear], 
                           10                                              [FinancialPeriod], 
                           (([Year] * 100) + 10)                           [PeriodRef], 
                           'October'                                       [MonthName], 
                           '10'                                            [MonthTxt], 
                           cast([Year] as nvarchar(4))                     [YearTxt], 
                           cast([ColumnK] as float)                        [Amount], 
                           abs(cast([ColumnK] as float))                   [Amount_Absolute], 
                           case [Scenario] 
                           when @Act then cast([ColumnB] as float) 
                           else 0 end                                      [Actual], 
                           CasE [Scenario] 
                           when @Bud then cast([ColumnB] as float) 
                           else 0 end                                      [Budget], 
                           case [Scenario] 
                           when @Fcst then cast([ColumnB] as float) 
                           else 0 end                                      [Forecast],
                           isnull(cast([ColumnO] as float), 0)             [Q1toDate], 
                           isnull(cast([ColumnP] as float), 0)             [Q2toDate], 
                           isnull(cast([ColumnQ] as float), 0)             [Q3toDate], 
                           isnull(cast([ColumnR] as float), 0)             [Q4toDate], 
                           isnull(cast([ColumnS] as float), 0)             [JantoJun], 
                           isnull(cast([ColumnT] as float), 0)             [JultoDec],
                           isnull(cast([ColumnU] as float), 0)             [CurrentMonthYTD], 
                           isnull(cast([ColumnV] as float), 0)             [WholeYearYTD], 
                           [SourceFile]                                    [SourceFile], 
                           [SourceURL]                                     [SourceURL], 
                           [Worksheet]                                     [Worksheet], 
                           [TemplateCode]                                  [TemplateCode], 
                           [CPDRawDataID]                                  [CPDRawDataID], 
                           getdate()                                       [LoadDate], 
                           @ValidationStatus                               [ValidationStatus]
         from              [staging].[CPDRawData] (nolock)
/*Oct*/  union all
         select            [ColumnN]                                       [RowNumber], 
                           [Scenario]                                      [Scenario], 
                           [ScenarioSub]                                   [ScenarioSub],
                           [Header]                                        [Header], 
                           [KPI]                                           [KPI], 
                           [KPI_Sub]                                       [KPI_Sub], 
                           [KPI_Sub2]                                      [KPI_Sub2], 
                           [KPI_Sub3]                                      [KPI_Sub3], 
                           [KPI_Sub4]                                      [KPI_Sub4], 
                           [KPI_Sub5]                                      [KPI_Sub5],
                           [Year]                                          [FinancialYear], 
                           11                                              [FinancialPeriod], 
                           (([Year] * 100) + 11)                           [PeriodRef], 
                           'November'                                      [MonthName], 
                           '11'                                            [MonthTxt], 
                           cast([Year] as nvarchar(4))                     [YearTxt], 
                           cast([ColumnL] as float)                        [Amount], 
                           abs(cast([ColumnL] as float))                   [Amount_Absolute], 
                           case [Scenario] 
                           when @Act then cast([ColumnB] as float) 
                           else 0 end                                      [Actual], 
                           CasE [Scenario] 
                           when @Bud then cast([ColumnB] as float) 
                           else 0 end                                      [Budget], 
                           case [Scenario] 
                           when @Fcst then cast([ColumnB] as float) 
                           else 0 end                                      [Forecast],
                           isnull(cast([ColumnO] as float), 0)             [Q1toDate], 
                           isnull(cast([ColumnP] as float), 0)             [Q2toDate], 
                           isnull(cast([ColumnQ] as float), 0)             [Q3toDate], 
                           isnull(cast([ColumnR] as float), 0)             [Q4toDate], 
                           isnull(cast([ColumnS] as float), 0)             [JantoJun], 
                           isnull(cast([ColumnT] as float), 0)             [JultoDec],
                           isnull(cast([ColumnU] as float), 0)             [CurrentMonthYTD], 
                           isnull(cast([ColumnV] as float), 0)             [WholeYearYTD], 
                           [SourceFile]                                    [SourceFile], 
                           [SourceURL]                                     [SourceURL], 
                           [Worksheet]                                     [Worksheet], 
                           [TemplateCode]                                  [TemplateCode], 
                           [CPDRawDataID]                                  [CPDRawDataID], 
                           getdate()                                       [LoadDate], 
                           @ValidationStatus                               [ValidationStatus]
         from              [staging].[CPDRawData] (nolock)
/*Nov*/  union all
         select            [ColumnN]                                       [RowNumber], 
                           [Scenario]                                      [Scenario], 
                           [ScenarioSub]                                   [ScenarioSub],
                           [Header]                                        [Header], 
                           [KPI]                                           [KPI], 
                           [KPI_Sub]                                       [KPI_Sub], 
                           [KPI_Sub2]                                      [KPI_Sub2], 
                           [KPI_Sub3]                                      [KPI_Sub3], 
                           [KPI_Sub4]                                      [KPI_Sub4], 
                           [KPI_Sub5]                                      [KPI_Sub5],
                           [Year]                                          [FinancialYear], 
                           12                                              [FinancialPeriod], 
                           (([Year] * 100) + 12)                           [PeriodRef], 
                           'December'                                      [MonthName], 
                           '12'                                            [MonthTxt], 
                           cast([Year] as nvarchar(4))                     [YearTxt], 
                           cast([ColumnL] as float)                        [Amount], 
                           abs(cast([ColumnL] as float))                   [Amount_Absolute], 
                           case [Scenario] 
                           when @Act then cast([ColumnB] as float) 
                           else 0 end                                      [Actual], 
                           CasE [Scenario] 
                           when @Bud then cast([ColumnB] as float) 
                           else 0 end                                      [Budget], 
                           case [Scenario] 
                           when @Fcst then cast([ColumnB] as float) 
                           else 0 end                                      [Forecast],
                           isnull(cast([ColumnO] as float), 0)             [Q1toDate], 
                           isnull(cast([ColumnP] as float), 0)             [Q2toDate], 
                           isnull(cast([ColumnQ] as float), 0)             [Q3toDate], 
                           isnull(cast([ColumnR] as float), 0)             [Q4toDate], 
                           isnull(cast([ColumnS] as float), 0)             [JantoJun], 
                           isnull(cast([ColumnT] as float), 0)             [JultoDec],
                           isnull(cast([ColumnU] as float), 0)             [CurrentMonthYTD], 
                           isnull(cast([ColumnV] as float), 0)             [WholeYearYTD], 
                           [SourceFile]                                    [SourceFile], 
                           [SourceURL]                                     [SourceURL], 
                           [Worksheet]                                     [Worksheet], 
                           [TemplateCode]                                  [TemplateCode], 
                           [CPDRawDataID]                                  [CPDRawDataID], 
                           getdate()                                       [LoadDate], 
                           @ValidationStatus                               [ValidationStatus]
         from              [staging].[CPDRawData] (nolock)





