/****** Object:  StoredProcedure [dbo].[usp_Load_Consumables]    Script Date: 2026/10/15 02:26:50 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:      Zipho_Zihle Mphela 
-- Create Date: 30/04/2026
-- Description: <Description, , >
-- =============================================
/*====================================================
  2. MERGE LOAD PROC
====================================================*/
CREATE   PROCEDURE [staging].[Load_Consumables]
AS
BEGIN
    SET NOCOUNT ON;

    ;WITH SourceData AS
    (
        SELECT 
            A.SGTXT AS [Name],
            A.BELNR AS [Document Number],
            TRY_CONVERT(DECIMAL(18,2), A.WTGBTR) AS [Amount],
            TRY_CONVERT(DECIMAL(18,3), A.MEGBTR) AS [Total_Quantity],
            A.OWAER AS [Currency_Key],
            A.MEINH AS [Unit_of_Measure],
            A.MEINB AS [Posted_Unit_of_Measure],

            C.KOKRS AS [Controlling Area],
            C.BUKRS AS [Company Code],
            C.ABTEI AS [Department],

            A.KSTAR AS [CostElement],
            B.LTEXT AS [CostElement Name],

            CASE A.KSTAR 
                WHEN '0000405120' THEN 1                       
                WHEN '0000405121' THEN 1                       
                WHEN '0000484936' THEN 1                       
                WHEN '0000404310' THEN 3                       
                WHEN '0000405170' THEN 3                       
                WHEN '0000419030' THEN 3                       
                WHEN '0000484935' THEN 3                       
                WHEN '0000416100' THEN 4                       
                WHEN '0000416200' THEN 4                       
                WHEN '0000416210' THEN 4                       
                WHEN '0000416220' THEN 4                       
                WHEN '0000416230' THEN 4                       
                WHEN '0000416260' THEN 4                       
                WHEN '0000406105' THEN 2                       
                WHEN '0000405002' THEN 6                       
                WHEN '0000405264' THEN 5                       
                ELSE 7                                         
            END AS Consumables_ID,

            C.KOSTL AS [Cost Center],
            D.LTEXT AS [Cost Center Name],

            A.MATNR AS [Material Number],
            A.EBELN AS [Purchasing Document Number],

            TRY_CONVERT(DATE, A.BLDAT) AS [Document Date],
            TRY_CONVERT(DATE, A.BUDAT) AS [Posting Date],
            TRY_CONVERT(INT, A.GJAHR) AS [Year],
            TRY_CONVERT(INT, A.PERIO) AS [Month]
        FROM staging.COVP AS A
        LEFT JOIN staging.CSKU AS B 
            ON B.KSTAR = A.KSTAR
           AND B.KTOPL = 'ISCO'
           AND B.SPRAS = 'E'
        LEFT JOIN staging.CSKS AS C 
            ON C.OBJNR = A.OBJNR
        LEFT JOIN staging.CSKT AS D 
            ON D.KOSTL = C.KOSTL
           AND D.SPRAS = 'E'
        WHERE TRY_CONVERT(DATE, A.BLDAT) >'2021-01-01'
          and A.KSTAR IN 
        (
            '0000405120',
            '0000405121',
            '0000484936',
            '0000404310',
            '0000405170',
            '0000419030',
            '0000484935',
            '0000416100',
            '0000416200',
            '0000416210',
            '0000416220',
            '0000416230',
            '0000416260',
            '0000406112',
            '0000405002',
            '0000405264',
            '0000406105'
        )
        
    )

    merge dbo.Consumables as T
    using SourceData as S
        on  isnull(T.[Document Number], '')             = isnull(S.[Document Number], '')
        and isnull(T.[CostElement], '')                 = isnull(S.[CostElement], '')
        and isnull(T.[Cost Center], '')                 = isnull(S.[Cost Center], '')
        and isnull(T.[Material Number], '')             = isnull(S.[Material Number], '')
        and isnull(T.[Purchasing Document Number], '')  = isnull(S.[Purchasing Document Number], '')
        and isnull(T.[Year], 0)                         = isnull(S.[Year], 0)
        and isnull(T.[Month], 0)                        = isnull(S.[Month], 0)

    when matched then
        update set
            T.[Name]                                    = S.[Name],
            T.[Amount]                                  = S.[Amount],
            T.[Total_Quantity]                          = S.[Total_Quantity],
            T.[Currency_Key]                            = S.[Currency_Key],
            T.[Unit_of_Measure]                         = S.[Unit_of_Measure],
            T.[Posted_Unit_of_Measure]                  = S.[Posted_Unit_of_Measure],
            T.[Controlling Area]                        = S.[Controlling Area],
            T.[Company Code]                            = S.[Company Code],
            T.[Department]                              = S.[Department],
            T.[CostElement Name]                        = S.[CostElement Name],
            T.Consumables_ID                            = S.Consumables_ID,
            T.[Cost Center Name]                        = S.[Cost Center Name],
            T.[Document Date]                           = S.[Document Date],
            T.[Posting Date]                            = S.[Posting Date],
            T.MartUpdateDate                            = GETDATE()

    WHEN NOT MATCHED BY TARGET THEN
        INSERT
        (
            [Name],
            [Document Number],
            [Amount],
            [Total_Quantity],
            [Currency_Key],
            [Unit_of_Measure],
            [Posted_Unit_of_Measure],
            [Controlling Area],
            [Company Code],
            [Department],
            [CostElement],
            [CostElement Name],
            Consumables_ID,
            [Cost Center],
            [Cost Center Name],
            [Material Number],
            [Purchasing Document Number],
            [Document Date],
            [Posting Date],
            [Year],
            [Month],
            MartLoadDate
        )
        VALUES
        (
            S.[Name],
            S.[Document Number],
            S.[Amount],
            S.[Total_Quantity],
            S.[Currency_Key],
            S.[Unit_of_Measure],
            S.[Posted_Unit_of_Measure],
            S.[Controlling Area],
            S.[Company Code],
            S.[Department],
            S.[CostElement],
            S.[CostElement Name],
            S.Consumables_ID,
            S.[Cost Center],
            S.[Cost Center Name],
            S.[Material Number],
            S.[Purchasing Document Number],
            S.[Document Date],
            S.[Posting Date],
            S.[Year],
            S.[Month],
            GETDATE()
        );

END;
GO


