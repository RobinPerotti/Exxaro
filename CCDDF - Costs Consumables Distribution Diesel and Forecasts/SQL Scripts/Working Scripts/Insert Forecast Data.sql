        select
            Scenario,
            [Year],
            [Version],
            Entity,
            case
                when Entity LIKE 'B%' THEN 'BC01'
                when Entity LIKE 'G%' THEN 'GG01'
                when Entity LIKE 'E%' THEN 'EMC1'
                when Entity LIKE 'L%' THEN 'LP01'
                else 'Other'
            end as   [Company_Code],
            Entity_Alias,
            Account,
            Account_Alias,
            Customer,
            ProductServices,
            PlanElement,
            Currency,
            'Jan' as [Month],
            [Jan] Amount_Raw,
            TRY_CONVERT(INT, RIGHT([Scenario], LEN([Scenario]) - CHARINDEX('_', [Scenario]))) Fcst_Number,
            case
                when (TRY_CONVERT(INT, RIGHT([Scenario], LEN([Scenario]) - CHARINDEX('_', [Scenario])))) is not null then TRY_CONVERT(INT, RIGHT([Scenario], LEN([Scenario]) - CHARINDEX('_', [Scenario]))) + 1
                else null
            end as   Forecast_Month_Number,
            case
                when cast([Year] as int) is not null
                 and (TRY_CONVERT(INT, RIGHT([Scenario], LEN([Scenario]) - CHARINDEX('_', [Scenario])))) is not null
                 and ((TRY_CONVERT(INT, RIGHT([Scenario], LEN([Scenario]) - CHARINDEX('_', [Scenario])))) + 1) between 1 and 12
                then datename(month, datefromparts(cast([Year] as int), (TRY_CONVERT(INT, RIGHT([Scenario], LEN([Scenario]) - CHARINDEX('_', [Scenario])))) + 1, 1))
                else null
            end as   Forecast_Month_Name,
            case
                when cast([Year] as int) is not null
                 and (TRY_CONVERT(INT, RIGHT([Scenario], LEN([Scenario]) - CHARINDEX('_', [Scenario])))) is not null
                 and ((TRY_CONVERT(INT, RIGHT([Scenario], LEN([Scenario]) - CHARINDEX('_', [Scenario])))) + 1) between 1 and 12
                then datefromparts(cast([Year] as int), (TRY_CONVERT(INT, RIGHT([Scenario], LEN([Scenario]) - CHARINDEX('_', [Scenario])))) + 1, 1)
                else null
            end as   Forecast_Date,
            1 MonthNumber,
            TRY_CAST([Jan] AS DECIMAL(18, 2)) Amount,
            case
                when (TRY_CONVERT(INT, RIGHT([Scenario], LEN([Scenario]) - CHARINDEX('_', [Scenario])))) is not null
                 --and MonthNumber is not null
                 and ((TRY_CONVERT(INT, RIGHT([Scenario], LEN([Scenario]) - CHARINDEX('_', [Scenario])))) + 1) between 1 and 12
                 and 1 >= (TRY_CONVERT(INT, RIGHT([Scenario], LEN([Scenario]) - CHARINDEX('_', [Scenario]))) + 1)
                then 'Forecast'
                when (TRY_CONVERT(INT, RIGHT([Scenario], LEN([Scenario]) - CHARINDEX('_', [Scenario])))) is not null
                 --and MonthNumber is not null
                 and ((TRY_CONVERT(INT, RIGHT([Scenario], LEN([Scenario]) - CHARINDEX('_', [Scenario])))) + 1) between 1 and 12
                 and 1 < (TRY_CONVERT(INT, RIGHT([Scenario], LEN([Scenario]) - CHARINDEX('_', [Scenario]))) + 1)
                then 'Actual'
                else null
            end as   [Type],
            convert(date, getdate()) as Load_date,
            TRY_CAST([Jan] AS DECIMAL(18, 2)) [Jan],
            TRY_CAST([Feb] AS DECIMAL(18, 2)) [Feb],
            TRY_CAST([Mar] AS DECIMAL(18, 2)) [Mar],
            TRY_CAST([Apr] AS DECIMAL(18, 2)) [Apr],
            TRY_CAST([May] AS DECIMAL(18, 2)) [May],
            TRY_CAST([Jun] AS DECIMAL(18, 2)) [Jun],
            TRY_CAST([Jul] AS DECIMAL(18, 2)) [Jul],
            TRY_CAST([Aug] AS DECIMAL(18, 2)) [Aug],
            TRY_CAST([Sep] AS DECIMAL(18, 2)) [Sep],
            TRY_CAST([Oct] AS DECIMAL(18, 2)) [Oct],
            TRY_CAST([Nov] AS DECIMAL(18, 2)) [Nov],
            TRY_CAST([Dec] AS DECIMAL(18, 2)) [Dec]
            into #ForecastData
        from dbo.Forecast4

INSERT INTO dbo.Forecast
        (
            Scenario,
            [Year],
            [Version],
            Entity,
            [Company_Code],
            Entity_Alias,
            Account,
            Account_Alias,
            Customer,
            ProductServices,
            PlanElement,
            Currency,
            [Month],
            Amount_Raw,
            Fcst_Number,
            Forecast_Month_Number,
            Forecast_Month_Name,
            Forecast_Date,
            MonthNumber,
            Amount,
            [Type],
            Load_date
        )
        select Scenario,
            [Year],
            [Version],
            Entity,
            [Company_Code],
            Entity_Alias,
            Account,
            Account_Alias,
            Customer,
            ProductServices,
            PlanElement,
            Currency,
       'Jan' [Month],
       [Jan] Amount_Raw,
            Fcst_Number,
            Forecast_Month_Number,
            Forecast_Month_Name,
            Forecast_Date,
       1    MonthNumber,
       [Jan]     Amount,
       'Actual'     [Type],
            Load_date
        from #ForecastData
union all
        select Scenario,
            [Year],
            [Version],
            Entity,
            [Company_Code],
            Entity_Alias,
            Account,
            Account_Alias,
            Customer,
            ProductServices,
            PlanElement,
            Currency,
       'Feb' [Month],
       [Feb] Amount_Raw,
            Fcst_Number,
            Forecast_Month_Number,
            Forecast_Month_Name,
            Forecast_Date,
       2    MonthNumber,
       [Feb]     Amount,
       'Actual'     [Type],
            Load_date
        from #ForecastData
union all
        select Scenario,
            [Year],
            [Version],
            Entity,
            [Company_Code],
            Entity_Alias,
            Account,
            Account_Alias,
            Customer,
            ProductServices,
            PlanElement,
            Currency,
       'Mar' [Month],
       [Mar] Amount_Raw,
            Fcst_Number,
            Forecast_Month_Number,
            Forecast_Month_Name,
            Forecast_Date,
       3    MonthNumber,
       [Mar]     Amount,
       'Actual'     [Type],
            Load_date
        from #ForecastData
union all
        select Scenario,
            [Year],
            [Version],
            Entity,
            [Company_Code],
            Entity_Alias,
            Account,
            Account_Alias,
            Customer,
            ProductServices,
            PlanElement,
            Currency,
       'Apr' [Month],
       [Apr] Amount_Raw,
            Fcst_Number,
            Forecast_Month_Number,
            Forecast_Month_Name,
            Forecast_Date,
       4    MonthNumber,
       [Apr]     Amount,
       'Actual'     [Type],
            Load_date
        from #ForecastData
union all
        select Scenario,
            [Year],
            [Version],
            Entity,
            [Company_Code],
            Entity_Alias,
            Account,
            Account_Alias,
            Customer,
            ProductServices,
            PlanElement,
            Currency,
       'May' [Month],
       [May] Amount_Raw,
            Fcst_Number,
            Forecast_Month_Number,
            Forecast_Month_Name,
            Forecast_Date,
       5    MonthNumber,
       [May]     Amount,
       'Forecast'     [Type],
            Load_date
        from #ForecastData
union all
        select Scenario,
            [Year],
            [Version],
            Entity,
            [Company_Code],
            Entity_Alias,
            Account,
            Account_Alias,
            Customer,
            ProductServices,
            PlanElement,
            Currency,
       'Jun' [Month],
       [Jun] Amount_Raw,
            Fcst_Number,
            Forecast_Month_Number,
            Forecast_Month_Name,
            Forecast_Date,
       6    MonthNumber,
       [Jun]     Amount,
       'Forecast'     [Type],
            Load_date
        from #ForecastData
union all
        select Scenario,
            [Year],
            [Version],
            Entity,
            [Company_Code],
            Entity_Alias,
            Account,
            Account_Alias,
            Customer,
            ProductServices,
            PlanElement,
            Currency,
       'Jul' [Month],
       [Jul] Amount_Raw,
            Fcst_Number,
            Forecast_Month_Number,
            Forecast_Month_Name,
            Forecast_Date,
       7    MonthNumber,
       [Jul]     Amount,
       'Forecast'     [Type],
            Load_date
        from #ForecastData
union all
        select Scenario,
            [Year],
            [Version],
            Entity,
            [Company_Code],
            Entity_Alias,
            Account,
            Account_Alias,
            Customer,
            ProductServices,
            PlanElement,
            Currency,
       'Aug' [Month],
       [Aug] Amount_Raw,
            Fcst_Number,
            Forecast_Month_Number,
            Forecast_Month_Name,
            Forecast_Date,
       8    MonthNumber,
       [Aug]     Amount,
       'Forecast'     [Type],
            Load_date
        from #ForecastData
union all
        select Scenario,
            [Year],
            [Version],
            Entity,
            [Company_Code],
            Entity_Alias,
            Account,
            Account_Alias,
            Customer,
            ProductServices,
            PlanElement,
            Currency,
       'Sep' [Month],
       [Sep] Amount_Raw,
            Fcst_Number,
            Forecast_Month_Number,
            Forecast_Month_Name,
            Forecast_Date,
       9    MonthNumber,
       [Sep]     Amount,
       'Forecast'     [Type],
            Load_date
        from #ForecastData
union all
        select Scenario,
            [Year],
            [Version],
            Entity,
            [Company_Code],
            Entity_Alias,
            Account,
            Account_Alias,
            Customer,
            ProductServices,
            PlanElement,
            Currency,
       'Oct' [Month],
       [Oct] Amount_Raw,
            Fcst_Number,
            Forecast_Month_Number,
            Forecast_Month_Name,
            Forecast_Date,
       10    MonthNumber,
       [Oct]     Amount,
       'Forecast'     [Type],
            Load_date
        from #ForecastData
union all
        select Scenario,
            [Year],
            [Version],
            Entity,
            [Company_Code],
            Entity_Alias,
            Account,
            Account_Alias,
            Customer,
            ProductServices,
            PlanElement,
            Currency,
       'Nov' [Month],
       [Nov] Amount_Raw,
            Fcst_Number,
            Forecast_Month_Number,
            Forecast_Month_Name,
            Forecast_Date,
       11    MonthNumber,
       [Nov]     Amount,
       'Forecast'     [Type],
            Load_date
        from #ForecastData
union all
        select Scenario,
            [Year],
            [Version],
            Entity,
            [Company_Code],
            Entity_Alias,
            Account,
            Account_Alias,
            Customer,
            ProductServices,
            PlanElement,
            Currency,
       'Dec' [Month],
       [Dec] Amount_Raw,
            Fcst_Number,
            Forecast_Month_Number,
            Forecast_Month_Name,
            Forecast_Date,
       12    MonthNumber,
       [Dec]     Amount,
       'Forecast'     [Type],
            Load_date
        from #ForecastData

select  sum([Jan])
        ,sum([Feb])
        ,sum([Mar])
        ,sum([Apr])
        ,sum([May])
        ,sum([Jun])
        ,sum([Jul])
        ,sum([Aug])
        ,sum([Sep])
        ,sum([Oct])
        ,sum([Nov])
        ,sum([Dec])
from #ForecastData