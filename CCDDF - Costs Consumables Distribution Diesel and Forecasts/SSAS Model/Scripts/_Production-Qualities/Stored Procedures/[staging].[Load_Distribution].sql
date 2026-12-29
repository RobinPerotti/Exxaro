/****** Object:  StoredProcedure [dbo].[usp_Load_Distribution]    Script Date: 2026/10/15 02:28:24 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:      Zipho-Zihle Mphela 
-- Create Date: 30/04/2026
-- Description: <Description, , >
-- =============================================
/*====================================================
  2. MERGE LOAD PROC
====================================================*/
CREATE   PROCEDURE [staging].[Load_Distribution]
AS
BEGIN
    SET NOCOUNT ON;

    ;WITH SourceData AS
    (
        SELECT 
            A.SGTXT        AS [Name],
            A.BELNR        AS [Document Number],
            A.OBJNR        AS [Object_number],
            TRY_CONVERT(DECIMAL(18,2), A.WTGBTR) AS [Amount],
            A.OWAER        AS [Currency_Key],
            C.KOKRS        AS [Controlling Area],
            C.BUKRS        AS [Company Code],
            C.ABTEI        AS [Department],
            A.KSTAR        AS [CostElement],
            B.LTEXT        AS [CostElement Name],
            C.KOSTL        AS [Cost Center],
            D.LTEXT        AS [Cost Center Name],  
            TRY_CONVERT(DATE, A.BLDAT) AS [Document Date],
            TRY_CONVERT(DATE, A.BUDAT) AS [Posting Date],
            TRY_CONVERT(INT, A.GJAHR) AS [Year],
            TRY_CONVERT(INT, A.PERIO) AS [Month]
        FROM staging.COVP AS A
        INNER JOIN staging.CSKU AS B 
            ON B.KSTAR = A.KSTAR
            AND B.KTOPL = 'ISCO'
            AND B.SPRAS = 'E'
        LEFT JOIN staging.CSKS AS C 
            ON C.OBJNR = A.OBJNR
            AND C.DATBI >= GETDATE()   
        LEFT JOIN staging.CSKT AS D 
            ON D.KOSTL = C.KOSTL
            AND D.SPRAS = 'E'          
        WHERE TRY_CONVERT(DATE, A.BLDAT) > '2021-01-01'
          and A.KSTAR IN ('0000883100','0000882030','0000882110','0000883035')
          AND A.GJAHR IN ('2021', '2022', '2023', '2024','2025','2026')
          AND A.SCOPE = 'OC'
    )

    MERGE dbo.Distribution AS T
    USING SourceData AS S
        ON  ISNULL(T.[Document Number], '') = ISNULL(S.[Document Number], '')
        AND ISNULL(T.[Object_number], '')   = ISNULL(S.[Object_number], '')
        AND ISNULL(T.[CostElement], '')     = ISNULL(S.[CostElement], '')
        AND ISNULL(T.[Year], 0)             = ISNULL(S.[Year], 0)
        AND ISNULL(T.[Month], 0)            = ISNULL(S.[Month], 0)
        AND ISNULL(T.[Amount], 0)           = ISNULL(S.[Amount], 0)

    WHEN MATCHED THEN
        UPDATE SET
            T.[Name] = S.[Name],
            T.[Currency_Key] = S.[Currency_Key],
            T.[Controlling Area] = S.[Controlling Area],
            T.[Company Code] = S.[Company Code],
            T.[Department] = S.[Department],
            T.[CostElement Name] = S.[CostElement Name],
            T.[Cost Center] = S.[Cost Center],
            T.[Cost Center Name] = S.[Cost Center Name],
            T.[Document Date] = S.[Document Date],
            T.[Posting Date] = S.[Posting Date],
            T.MartUpdateDate = GETDATE()

    WHEN NOT MATCHED BY TARGET THEN
        INSERT
        (
            [Name],
            [Document Number],
            [Object_number],
            [Amount],
            [Currency_Key],
            [Controlling Area],
            [Company Code],
            [Department],
            [CostElement],
            [CostElement Name],
            [Cost Center],
            [Cost Center Name],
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
            S.[Object_number],
            S.[Amount],
            S.[Currency_Key],
            S.[Controlling Area],
            S.[Company Code],
            S.[Department],
            S.[CostElement],
            S.[CostElement Name],
            S.[Cost Center],
            S.[Cost Center Name],
            S.[Document Date],
            S.[Posting Date],
            S.[Year],
            S.[Month],
            GETDATE()
        );

END;
GO


