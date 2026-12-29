/****** Object:  StoredProcedure [dbo].[usp_Dim_Cost_Center]    Script Date: 2026/10/15 02:32:29 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:      Zipho-Zihle Mphela 
-- Create Date: 30 April 2020
-- Description: Cost Center 
-- =============================================


create   PROCEDURE [staging].[Load_dim_CostCentre]
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY

        CREATE TABLE #MergeLog (MergeAction NVARCHAR(10));

        BEGIN TRANSACTION;

        MERGE dim.CostCentre AS TGT
        USING (
            -- Deduplicate source before merging
            SELECT
                  [Client], [Controlling_Area], [ObjectNumber], [Cost_Center]
                , [Valid_To_Date], [Valid_From_Date], [Company_Code]
                , [Cost_Center_Category], [Language_Key]
                , [CostCenter_Desc], [Long_Description], [Search_Term], [LoadDate]
            FROM (
                SELECT
                      A.[MANDT]   AS [Client]
                    , A.[KOKRS]   AS [Controlling_Area]
                    , A.[OBJNR]   AS [ObjectNumber]        -- ← pulled from CSKS
                    , A.[KOSTL]   AS [Cost_Center]
                    , A.[DATBI]   AS [Valid_To_Date]
                    , A.[DATAB]   AS [Valid_From_Date]
                    , A.[BUKRS]   AS [Company_Code]
                    , A.[KOSAR]   AS [Cost_Center_Category]
                    , B.[SPRAS]   AS [Language_Key]
                    , B.[KTEXT]   AS [CostCenter_Desc]
                    , B.[LTEXT]   AS [Long_Description]
                    , B.[MCTXT]   AS [Search_Term]
                    , A.[LOADDATE]
                    , ROW_NUMBER() OVER (
                        PARTITION BY A.KOSTL, A.KOKRS, B.SPRAS, A.DATAB, A.DATBI
                        ORDER BY A.LOADDATE DESC
                      ) AS RN
                FROM staging.CSKS AS A
                LEFT JOIN staging.CSKT AS B
                    ON  B.KOKRS = A.KOKRS
                    AND B.KOSTL = A.KOSTL
                    AND B.SPRAS = 'E'
                WHERE B.SPRAS = 'E'
            ) AS Deduped
            WHERE RN = 1
        ) AS SRC
        ON  TGT.[Cost_Center]      = SRC.[Cost_Center]
        AND TGT.[Controlling_Area] = SRC.[Controlling_Area]
        AND TGT.[Language_Key]     = SRC.[Language_Key]
        AND TGT.[Valid_From_Date]  = SRC.[Valid_From_Date]
        AND TGT.[Valid_To_Date]    = SRC.[Valid_To_Date]

        WHEN MATCHED AND (
                ISNULL(TGT.[Client],               '') <> ISNULL(SRC.[Client],               '')
             OR ISNULL(TGT.[ObjectNumber],         '') <> ISNULL(SRC.[ObjectNumber],         '')  -- ← change detection
             OR ISNULL(TGT.[Company_Code],         '') <> ISNULL(SRC.[Company_Code],         '')
             OR ISNULL(TGT.[Cost_Center_Category], '') <> ISNULL(SRC.[Cost_Center_Category], '')
             OR ISNULL(TGT.[CostCenter_Desc],      '') <> ISNULL(SRC.[CostCenter_Desc],      '')
             OR ISNULL(TGT.[Long_Description],     '') <> ISNULL(SRC.[Long_Description],     '')
             OR ISNULL(TGT.[Search_Term],          '') <> ISNULL(SRC.[Search_Term],          '')
        )
        THEN UPDATE SET
              TGT.[Client]                = SRC.[Client]
            , TGT.[ObjectNumber]          = SRC.[ObjectNumber]   -- ← updated when changed
            , TGT.[Company_Code]          = SRC.[Company_Code]
            , TGT.[Cost_Center_Category]  = SRC.[Cost_Center_Category]
            , TGT.[CostCenter_Desc]       = SRC.[CostCenter_Desc]
            , TGT.[Long_Description]      = SRC.[Long_Description]
            , TGT.[Search_Term]           = SRC.[Search_Term]
            , TGT.[Load_Date]             = SRC.[Load_Date]
            , TGT.[DWH_Load_Date]         = GETDATE()

        WHEN NOT MATCHED BY TARGET
        THEN INSERT (
              [Client], [Controlling_Area], [ObjectNumber], [Cost_Center]
            , [Valid_To_Date], [Valid_From_Date], [Company_Code]
            , [Cost_Center_Category], [Language_Key]
            , [CostCenter_Desc], [Long_Description], [Search_Term], [Load_Date]
        )
        VALUES (
              SRC.[Client], SRC.[Controlling_Area], SRC.[ObjectNumber], SRC.[Cost_Center]
            , SRC.[Valid_To_Date], SRC.[Valid_From_Date], SRC.[Company_Code]
            , SRC.[Cost_Center_Category], SRC.[Language_Key]
            , SRC.[CostCenter_Desc], SRC.[Long_Description], SRC.[Search_Term], SRC.[Load_Date]
        )

        OUTPUT $action INTO #MergeLog (MergeAction);

        COMMIT TRANSACTION;

        -- Summary
        SELECT
            GETDATE()                                                          AS [RunTime],
            SUM(CASE WHEN MergeAction = 'INSERT' THEN 1 ELSE 0 END)           AS [RowsInserted],
            SUM(CASE WHEN MergeAction = 'UPDATE' THEN 1 ELSE 0 END)           AS [RowsUpdated]
        FROM #MergeLog;

        DROP TABLE #MergeLog;

    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;

        DROP TABLE IF EXISTS #MergeLog;

        DECLARE @Msg  NVARCHAR(4000) = ERROR_MESSAGE();
        DECLARE @Sev  INT            = ERROR_SEVERITY();
        DECLARE @St   INT            = ERROR_STATE();

        RAISERROR(@Msg, @Sev, @St);
    END CATCH;
END;
