insert into fact.forecast_New(
[BU]				
,[CompanyCode]		
,[CC_CE_ID]			
,[Type]				
,[Scenario]			
,[Year]				
,[YearTxt]			
,[Month]				
,[MonthTxt]			
,[Version]			
,[Entity]			
,[Entity_Alias]		
,[Account]			
,[AccountAlias]		
,[Customer]			
,[ProductServices]	
,[PlanElement]		
,[Currency]			
,[MonthShort]		
,[AmountRaw]			
,[FcstNumber]		
,[ForecastMonthName]	
,[ForecastDate]		
,[Amount]			)
SELECT CASE
                WHEN Entity LIKE 'B%' THEN 'BEL'
                WHEN Entity LIKE 'G%' THEN 'GGC'
                WHEN Entity LIKE 'E%' THEN 'MAT'
                WHEN Entity LIKE 'L%' THEN 'LPN'
                ELSE 'UNA'
            END AS [BU]
        ,CASE
                WHEN Entity LIKE 'B%' THEN 'BC01'
                WHEN Entity LIKE 'G%' THEN 'GG01'
                WHEN Entity LIKE 'E%' THEN 'EMC1'
                WHEN Entity LIKE 'L%' THEN 'LP01'
                ELSE 'UNA'
            END AS [CompanyCode]
        ,concat([Entity],'-0000',[Account])       [CC_CE_ID]
        ,'Forecast' [Type]
        ,[Scenario]
        ,[Year]
        ,cast([Year] as nvarchar(4)) YearTxt
        ,1 [Month]
        ,'1' [MonthText]
        ,[Version]
        ,[Entity]			
,[Entity_Alias]		
,[Account]			
,[Account_Alias]		
,[Customer]			
,[ProductServices]	
,[PlanElement]		
,[Currency]	
,'Jan' [MonthShort]		
,cast([Jan] as nvarchar(max)) [AmountRaw]			
,substring(Scenario,6,2) [FcstNumber]		
,'January' [ForecastMonthName]	
,'2024-01-31'[ForecastDate]		
,[Jan] [Amount]
  FROM [dbo].[2024]
union all
SELECT CASE
                WHEN Entity LIKE 'B%' THEN 'BEL'
                WHEN Entity LIKE 'G%' THEN 'GGC'
                WHEN Entity LIKE 'E%' THEN 'MAT'
                WHEN Entity LIKE 'L%' THEN 'LPN'
                ELSE 'UNA'
            END AS [BU]
        ,CASE
                WHEN Entity LIKE 'B%' THEN 'BC01'
                WHEN Entity LIKE 'G%' THEN 'GG01'
                WHEN Entity LIKE 'E%' THEN 'EMC1'
                WHEN Entity LIKE 'L%' THEN 'LP01'
                ELSE 'UNA'
            END AS [CompanyCode]
        ,concat([Entity],'-0000',[Account])       [CC_CE_ID]
        ,'Forecast' [Type]
        ,[Scenario]
        ,[Year]
        ,cast([Year] as nvarchar(4)) YearTxt
        ,2 [Month]
        ,'2' [MonthText]
        ,[Version]
        ,[Entity]			
,[Entity_Alias]		
,[Account]			
,[Account_Alias]		
,[Customer]			
,[ProductServices]	
,[PlanElement]		
,[Currency]	
,'Feb' [MonthShort]		
,cast([Feb] as nvarchar(max)) [AmountRaw]			
,substring(Scenario,6,2) [FcstNumber]		
,'February' [ForecastMonthName]	
,'2024-02-28'[ForecastDate]		
,[Feb] [Amount]
  FROM [dbo].[2024]
union all
SELECT CASE
                WHEN Entity LIKE 'B%' THEN 'BEL'
                WHEN Entity LIKE 'G%' THEN 'GGC'
                WHEN Entity LIKE 'E%' THEN 'MAT'
                WHEN Entity LIKE 'L%' THEN 'LPN'
                ELSE 'UNA'
            END AS [BU]
        ,CASE
                WHEN Entity LIKE 'B%' THEN 'BC01'
                WHEN Entity LIKE 'G%' THEN 'GG01'
                WHEN Entity LIKE 'E%' THEN 'EMC1'
                WHEN Entity LIKE 'L%' THEN 'LP01'
                ELSE 'UNA'
            END AS [CompanyCode]
        ,concat([Entity],'-0000',[Account])       [CC_CE_ID]
        ,'Forecast' [Type]
        ,[Scenario]
        ,[Year]
        ,cast([Year] as nvarchar(4)) YearTxt
        ,3 [Month]
        ,'3' [MonthText]
        ,[Version]
        ,[Entity]			
,[Entity_Alias]		
,[Account]			
,[Account_Alias]		
,[Customer]			
,[ProductServices]	
,[PlanElement]		
,[Currency]	
,'Mar' [MonthShort]		
,cast([Mar] as nvarchar(max)) [AmountRaw]			
,substring(Scenario,6,2) [FcstNumber]		
,'March' [ForecastMonthName]	
,'2024-03-31'[ForecastDate]		
,[Mar] [Amount]
  FROM [dbo].[2024]
union all
SELECT CASE
                WHEN Entity LIKE 'B%' THEN 'BEL'
                WHEN Entity LIKE 'G%' THEN 'GGC'
                WHEN Entity LIKE 'E%' THEN 'MAT'
                WHEN Entity LIKE 'L%' THEN 'LPN'
                ELSE 'UNA'
            END AS [BU]
        ,CASE
                WHEN Entity LIKE 'B%' THEN 'BC01'
                WHEN Entity LIKE 'G%' THEN 'GG01'
                WHEN Entity LIKE 'E%' THEN 'EMC1'
                WHEN Entity LIKE 'L%' THEN 'LP01'
                ELSE 'UNA'
            END AS [CompanyCode]
        ,concat([Entity],'-0000',[Account])       [CC_CE_ID]
        ,'Forecast' [Type]
        ,[Scenario]
        ,[Year]
        ,cast([Year] as nvarchar(4)) YearTxt
        ,4 [Month]
        ,'4' [MonthText]
        ,[Version]
        ,[Entity]			
,[Entity_Alias]		
,[Account]			
,[Account_Alias]		
,[Customer]			
,[ProductServices]	
,[PlanElement]		
,[Currency]	
,'Apr' [MonthShort]		
,cast([Apr] as nvarchar(max)) [AmountRaw]			
,substring(Scenario,6,2) [FcstNumber]		
,'April' [ForecastMonthName]	
,'2024-04-30'[ForecastDate]		
,[Apr] [Amount]
  FROM [dbo].[2024]
  union all
SELECT CASE
                WHEN Entity LIKE 'B%' THEN 'BEL'
                WHEN Entity LIKE 'G%' THEN 'GGC'
                WHEN Entity LIKE 'E%' THEN 'MAT'
                WHEN Entity LIKE 'L%' THEN 'LPN'
                ELSE 'UNA'
            END AS [BU]
        ,CASE
                WHEN Entity LIKE 'B%' THEN 'BC01'
                WHEN Entity LIKE 'G%' THEN 'GG01'
                WHEN Entity LIKE 'E%' THEN 'EMC1'
                WHEN Entity LIKE 'L%' THEN 'LP01'
                ELSE 'UNA'
            END AS [CompanyCode]
        ,concat([Entity],'-0000',[Account])       [CC_CE_ID]
        ,'Forecast' [Type]
        ,[Scenario]
        ,[Year]
        ,cast([Year] as nvarchar(4)) YearTxt
        ,5 [Month]
        ,'5' [MonthText]
        ,[Version]
        ,[Entity]			
,[Entity_Alias]		
,[Account]			
,[Account_Alias]		
,[Customer]			
,[ProductServices]	
,[PlanElement]		
,[Currency]	
,'May' [MonthShort]		
,cast([May] as nvarchar(max)) [AmountRaw]			
,substring(Scenario,6,2) [FcstNumber]		
,'May' [ForecastMonthName]	
,'2024-05-31'[ForecastDate]		
,[May] [Amount]
  FROM [dbo].[2024]
union all
SELECT CASE
                WHEN Entity LIKE 'B%' THEN 'BEL'
                WHEN Entity LIKE 'G%' THEN 'GGC'
                WHEN Entity LIKE 'E%' THEN 'MAT'
                WHEN Entity LIKE 'L%' THEN 'LPN'
                ELSE 'UNA'
            END AS [BU]
        ,CASE
                WHEN Entity LIKE 'B%' THEN 'BC01'
                WHEN Entity LIKE 'G%' THEN 'GG01'
                WHEN Entity LIKE 'E%' THEN 'EMC1'
                WHEN Entity LIKE 'L%' THEN 'LP01'
                ELSE 'UNA'
            END AS [CompanyCode]
        ,concat([Entity],'-0000',[Account])       [CC_CE_ID]
        ,'Forecast' [Type]
        ,[Scenario]
        ,[Year]
        ,cast([Year] as nvarchar(4)) YearTxt
        ,6 [Month]
        ,'6' [MonthText]
        ,[Version]
        ,[Entity]			
,[Entity_Alias]		
,[Account]			
,[Account_Alias]		
,[Customer]			
,[ProductServices]	
,[PlanElement]		
,[Currency]	
,'Jun' [MonthShort]		
,cast([Jun] as nvarchar(max)) [AmountRaw]			
,substring(Scenario,6,2) [FcstNumber]		
,'June' [ForecastMonthName]	
,'2024-06-30'[ForecastDate]		
,[Jun] [Amount]
  FROM [dbo].[2024]
  union all
SELECT CASE
                WHEN Entity LIKE 'B%' THEN 'BEL'
                WHEN Entity LIKE 'G%' THEN 'GGC'
                WHEN Entity LIKE 'E%' THEN 'MAT'
                WHEN Entity LIKE 'L%' THEN 'LPN'
                ELSE 'UNA'
            END AS [BU]
        ,CASE
                WHEN Entity LIKE 'B%' THEN 'BC01'
                WHEN Entity LIKE 'G%' THEN 'GG01'
                WHEN Entity LIKE 'E%' THEN 'EMC1'
                WHEN Entity LIKE 'L%' THEN 'LP01'
                ELSE 'UNA'
            END AS [CompanyCode]
        ,concat([Entity],'-0000',[Account])       [CC_CE_ID]
        ,'Forecast' [Type]
        ,[Scenario]
        ,[Year]
        ,cast([Year] as nvarchar(4)) YearTxt
        ,7 [Month]
        ,'7' [MonthText]
        ,[Version]
        ,[Entity]			
,[Entity_Alias]		
,[Account]			
,[Account_Alias]		
,[Customer]			
,[ProductServices]	
,[PlanElement]		
,[Currency]	
,'Jul' [MonthShort]		
,cast([Jul] as nvarchar(max)) [AmountRaw]			
,substring(Scenario,6,2) [FcstNumber]		
,'July' [ForecastMonthName]	
,'2024-07-31'[ForecastDate]		
,[Jul] [Amount]
  FROM [dbo].[2024]
union all
SELECT CASE
                WHEN Entity LIKE 'B%' THEN 'BEL'
                WHEN Entity LIKE 'G%' THEN 'GGC'
                WHEN Entity LIKE 'E%' THEN 'MAT'
                WHEN Entity LIKE 'L%' THEN 'LPN'
                ELSE 'UNA'
            END AS [BU]
        ,CASE
                WHEN Entity LIKE 'B%' THEN 'BC01'
                WHEN Entity LIKE 'G%' THEN 'GG01'
                WHEN Entity LIKE 'E%' THEN 'EMC1'
                WHEN Entity LIKE 'L%' THEN 'LP01'
                ELSE 'UNA'
            END AS [CompanyCode]
        ,concat([Entity],'-0000',[Account])       [CC_CE_ID]
        ,'Forecast' [Type]
        ,[Scenario]
        ,[Year]
        ,cast([Year] as nvarchar(4)) YearTxt
        ,8 [Month]
        ,'8' [MonthText]
        ,[Version]
        ,[Entity]			
,[Entity_Alias]		
,[Account]			
,[Account_Alias]		
,[Customer]			
,[ProductServices]	
,[PlanElement]		
,[Currency]	
,'Aug' [MonthShort]		
,cast([Aug] as nvarchar(max)) [AmountRaw]			
,substring(Scenario,6,2) [FcstNumber]		
,'August' [ForecastMonthName]	
,'2024-08-31'[ForecastDate]		
,[Aug] [Amount]
  FROM [dbo].[2024]
union all
SELECT CASE
                WHEN Entity LIKE 'B%' THEN 'BEL'
                WHEN Entity LIKE 'G%' THEN 'GGC'
                WHEN Entity LIKE 'E%' THEN 'MAT'
                WHEN Entity LIKE 'L%' THEN 'LPN'
                ELSE 'UNA'
            END AS [BU]
        ,CASE
                WHEN Entity LIKE 'B%' THEN 'BC01'
                WHEN Entity LIKE 'G%' THEN 'GG01'
                WHEN Entity LIKE 'E%' THEN 'EMC1'
                WHEN Entity LIKE 'L%' THEN 'LP01'
                ELSE 'UNA'
            END AS [CompanyCode]
        ,concat([Entity],'-0000',[Account])       [CC_CE_ID]
        ,'Forecast' [Type]
        ,[Scenario]
        ,[Year]
        ,cast([Year] as nvarchar(4)) YearTxt
        ,9 [Month]
        ,'9' [MonthText]
        ,[Version]
        ,[Entity]			
,[Entity_Alias]		
,[Account]			
,[Account_Alias]		
,[Customer]			
,[ProductServices]	
,[PlanElement]		
,[Currency]	
,'Sep' [MonthShort]		
,cast([Sep] as nvarchar(max)) [AmountRaw]			
,substring(Scenario,6,2) [FcstNumber]		
,'September' [ForecastMonthName]	
,'2024-09-30'[ForecastDate]		
,[Sep] [Amount]
  FROM [dbo].[2024]
union all
SELECT CASE
                WHEN Entity LIKE 'B%' THEN 'BEL'
                WHEN Entity LIKE 'G%' THEN 'GGC'
                WHEN Entity LIKE 'E%' THEN 'MAT'
                WHEN Entity LIKE 'L%' THEN 'LPN'
                ELSE 'UNA'
            END AS [BU]
        ,CASE
                WHEN Entity LIKE 'B%' THEN 'BC01'
                WHEN Entity LIKE 'G%' THEN 'GG01'
                WHEN Entity LIKE 'E%' THEN 'EMC1'
                WHEN Entity LIKE 'L%' THEN 'LP01'
                ELSE 'UNA'
            END AS [CompanyCode]
        ,concat([Entity],'-0000',[Account])       [CC_CE_ID]
        ,'Forecast' [Type]
        ,[Scenario]
        ,[Year]
        ,cast([Year] as nvarchar(4)) YearTxt
        ,10 [Month]
        ,'10' [MonthText]
        ,[Version]
        ,[Entity]			
,[Entity_Alias]		
,[Account]			
,[Account_Alias]		
,[Customer]			
,[ProductServices]	
,[PlanElement]		
,[Currency]	
,'Oct' [MonthShort]		
,cast([Oct] as nvarchar(max)) [AmountRaw]			
,substring(Scenario,6,2) [FcstNumber]		
,'October' [ForecastMonthName]	
,'2024-10-31'[ForecastDate]		
,[Oct] [Amount]
  FROM [dbo].[2024]
union all
SELECT CASE
                WHEN Entity LIKE 'B%' THEN 'BEL'
                WHEN Entity LIKE 'G%' THEN 'GGC'
                WHEN Entity LIKE 'E%' THEN 'MAT'
                WHEN Entity LIKE 'L%' THEN 'LPN'
                ELSE 'UNA'
            END AS [BU]
        ,CASE
                WHEN Entity LIKE 'B%' THEN 'BC01'
                WHEN Entity LIKE 'G%' THEN 'GG01'
                WHEN Entity LIKE 'E%' THEN 'EMC1'
                WHEN Entity LIKE 'L%' THEN 'LP01'
                ELSE 'UNA'
            END AS [CompanyCode]
        ,concat([Entity],'-0000',[Account])       [CC_CE_ID]
        ,'Forecast' [Type]
        ,[Scenario]
        ,[Year]
        ,cast([Year] as nvarchar(4)) YearTxt
        ,11 [Month]
        ,'11' [MonthText]
        ,[Version]
        ,[Entity]			
,[Entity_Alias]		
,[Account]			
,[Account_Alias]		
,[Customer]			
,[ProductServices]	
,[PlanElement]		
,[Currency]	
,'Nov' [MonthShort]		
,cast([Nov] as nvarchar(max)) [AmountRaw]			
,substring(Scenario,6,2) [FcstNumber]		
,'November' [ForecastMonthName]	
,'2024-11-30'[ForecastDate]		
,[Nov] [Amount]
  FROM [dbo].[2024]
union all
SELECT CASE
                WHEN Entity LIKE 'B%' THEN 'BEL'
                WHEN Entity LIKE 'G%' THEN 'GGC'
                WHEN Entity LIKE 'E%' THEN 'MAT'
                WHEN Entity LIKE 'L%' THEN 'LPN'
                ELSE 'UNA'
            END AS [BU]
        ,CASE
                WHEN Entity LIKE 'B%' THEN 'BC01'
                WHEN Entity LIKE 'G%' THEN 'GG01'
                WHEN Entity LIKE 'E%' THEN 'EMC1'
                WHEN Entity LIKE 'L%' THEN 'LP01'
                ELSE 'UNA'
            END AS [CompanyCode]
        ,concat([Entity],'-0000',[Account])       [CC_CE_ID]
        ,'Forecast' [Type]
        ,[Scenario]
        ,[Year]
        ,cast([Year] as nvarchar(4)) YearTxt
        ,12 [Month]
        ,'12' [MonthText]
        ,[Version]
        ,[Entity]			
,[Entity_Alias]		
,[Account]			
,[Account_Alias]		
,[Customer]			
,[ProductServices]	
,[PlanElement]		
,[Currency]	
,'Dec' [MonthShort]		
,cast([Dec] as nvarchar(max)) [AmountRaw]			
,substring(Scenario,6,2) [FcstNumber]		
,'December' [ForecastMonthName]	
,'2024-12-31'[ForecastDate]		
,[Dec] [Amount]
  FROM [dbo].[2024]