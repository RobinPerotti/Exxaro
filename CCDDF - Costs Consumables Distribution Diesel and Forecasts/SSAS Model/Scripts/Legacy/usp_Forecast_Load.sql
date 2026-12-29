/****** Object:  StoredProcedure [dbo].[usp_Forecast_Load]    Script Date: 2026/08/25 12:20:02 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:      Zipho-Zihle Mphela
-- Create Date: 2026/04/15 
-- Description: Forecast Proc
-- =============================================

CREATE   PROCEDURE [dbo].[usp_Forecast_Load]

AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        BEGIN TRANSACTION;


        ;WITH Base AS
        (
            SELECT
                [Scenario],
                [Year],
                [Version],
                [Entity],
                [Entity_Alias],
                [Account],
                [Account_Alias],
                [Customer],
                [ProductServices],
                [PlanElement],
                [Currency],
                TRY_CONVERT(INT, RIGHT([Scenario], LEN([Scenario]) - CHARINDEX('_', [Scenario]))) AS Fcst_Number,
                [Jan],
                [Feb],
                [Mar],
                [Apr],
                [May],
                [Jun],
                [Jul],
                [Aug],
                [Sep],
                [Oct],
                [Nov],
                [Dec]
            FROM staging.ForecastLanding
            WHERE [Scenario] LIKE 'Fcst_%'
        ),
        Unpivoted AS
        (
            SELECT
                [Scenario],
                [Year],
                [Version],
                [Entity],
                [Entity_Alias],
                [Account],
                [Account_Alias],
                [Customer],
                [ProductServices],
                [PlanElement],
                [Currency],
                [Month],
                Amount_Raw,
                CASE [Month]
                    WHEN 'Jan' THEN 1
                    WHEN 'Feb' THEN 2
                    WHEN 'Mar' THEN 3
                    WHEN 'Apr' THEN 4
                    WHEN 'May' THEN 5
                    WHEN 'Jun' THEN 6
                    WHEN 'Jul' THEN 7
                    WHEN 'Aug' THEN 8
                    WHEN 'Sep' THEN 9
                    WHEN 'Oct' THEN 10
                    WHEN 'Nov' THEN 11
                    WHEN 'Dec' THEN 12
                END AS MonthNumber,
                Fcst_Number
            FROM
            (
                SELECT
                    [Scenario],
                    [Year],
                    [Version],
                    [Entity],
                    [Entity_Alias],
                    [Account],
                    [Account_Alias],
                    [Customer],
                    [ProductServices],
                    [PlanElement],
                    [Currency],
                    Fcst_Number,
                    [Jan],
                    [Feb],
                    [Mar],
                    [Apr],
                    [May],
                    [Jun],
                    [Jul],
                    [Aug],
                    [Sep],
                    [Oct],
                    [Nov],
                    [Dec]
                FROM Base
            ) src
            UNPIVOT
            (
                Amount_Raw FOR [Month] IN
                (
                    [Jan], [Feb], [Mar], [Apr], [May], [Jun],
                    [Jul], [Aug], [Sep], [Oct], [Nov], [Dec]
                )
            ) up
        ),
        FinalData AS
(
    SELECT
          [Scenario]
        , [Year]
        , [Version]
        , [Entity]
        , [Entity_Alias]
        , [Account]
        , [Account_Alias]
        , [Customer]
        , [ProductServices]
        , [PlanElement]
        , [Currency]
        , [Month]
        , Amount_Raw
        , MonthNumber
        , Fcst_Number
        , TRY_CONVERT(INT, [Year])                     AS Year_Int
        , TRY_CAST(Amount_Raw AS DECIMAL(18, 2))       AS Amount 
    FROM Unpivoted
)
        
        INSERT INTO fact.Forecast
        (
            [BU],
            Scenario,
            [Year],
            [Version],
            Entity,
            [CompanyCode],
            Entity_Alias,
            Account,
            AccountAlias,
            Customer,
            ProductServices,
            PlanElement,
            Currency,
            [Month],
            AmountRaw,
            FcstNumber,
            ForecastMonthNumber,
            ForecastMonthName,
            ForecastDate,
            MonthNumber,
            Amount,
            [Type],
            Loaddate
        )
        SELECT
            CASE
                WHEN Entity LIKE 'B%' THEN 'BEL'
                WHEN Entity LIKE 'G%' THEN 'GGC'
                WHEN Entity LIKE 'E%' THEN 'MAT'
                WHEN Entity LIKE 'L%' THEN 'LPN'
                ELSE 'Other'
            END AS [BU],
            Scenario,
            [Year],
            [Version],
            Entity,
            CASE
                WHEN Entity LIKE 'B%' THEN 'BC01'
                WHEN Entity LIKE 'G%' THEN 'GG01'
                WHEN Entity LIKE 'E%' THEN 'EMC1'
                WHEN Entity LIKE 'L%' THEN 'LP01'
                ELSE 'Other'
            END AS [Company_Code],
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
            CASE
                WHEN Fcst_Number IS NOT NULL THEN Fcst_Number + 1
                ELSE NULL
            END AS Forecast_Month_Number,
            CASE
                WHEN Year_Int IS NOT NULL
                 AND Fcst_Number IS NOT NULL
                 AND (Fcst_Number + 1) BETWEEN 1 AND 12
                THEN DATENAME(MONTH, DATEFROMPARTS(Year_Int, Fcst_Number + 1, 1))
                ELSE NULL
            END AS Forecast_Month_Name,
            CASE
                WHEN Year_Int IS NOT NULL
                 AND Fcst_Number IS NOT NULL
                 AND (Fcst_Number + 1) BETWEEN 1 AND 12
                THEN DATEFROMPARTS(Year_Int, Fcst_Number + 1, 1)
                ELSE NULL
            END AS Forecast_Date,
            MonthNumber,
            Amount,
            CASE
                WHEN Fcst_Number IS NOT NULL
                 AND MonthNumber IS NOT NULL
                 AND (Fcst_Number + 1) BETWEEN 1 AND 12
                 AND MonthNumber >= (Fcst_Number + 1)
                THEN 'Forecast'
                WHEN Fcst_Number IS NOT NULL
                 AND MonthNumber IS NOT NULL
                 AND (Fcst_Number + 1) BETWEEN 1 AND 12
                 AND MonthNumber < (Fcst_Number + 1)
                THEN 'Actual'
                ELSE NULL
            END AS [Type],
          
            CONVERT(DATE, GETDATE()) AS Load_date
        FROM FinalData;

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        THROW;
    END CATCH
END;
GO


