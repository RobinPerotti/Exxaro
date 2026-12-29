/****** Object:  StoredProcedure [dbo].[usp_Dim_Cost_Element]    Script Date: 2026/10/15 02:37:24 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:      Zipho Mphela 
-- Create Date: 30 April 2026
-- Description: CostElement Proc
-- =============================================


CREATE PROCEDURE [staging].[Load_dim_CostElement]
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY

        -- Temp table to catch OUTPUT from MERGE
        CREATE TABLE #MergeLog (MergeAction NVARCHAR(10));

        BEGIN TRANSACTION;

        MERGE dim.CostElement AS TGT
        USING (
            SELECT
                  MANDT   AS [Client]
                , SPRAS   AS [Language_Key]
                , KTOPL   AS [Chart_of_Accounts]
                , KSTAR   AS [Cost_Element]
                , KTEXT   AS [CostElement_Desc]
                , LTEXT   AS [Long_Description]
                , MCTXT   AS [Search_Term]
                , LOAD_DATE
            FROM staging.CSKU
            WHERE SPRAS = 'E'
              AND KTOPL = 'ISCO'
        ) AS SRC
        ON  TGT.[Cost_Element]      = SRC.[Cost_Element]
        AND TGT.[Chart_of_Accounts] = SRC.[Chart_of_Accounts]
        AND TGT.[Language_Key]      = SRC.[Language_Key]

        WHEN MATCHED AND (
                ISNULL(TGT.[CostElement_Desc], '') <> ISNULL(SRC.[CostElement_Desc], '')
             OR ISNULL(TGT.[Long_Description], '') <> ISNULL(SRC.[Long_Description], '')
             OR ISNULL(TGT.[Search_Term],      '') <> ISNULL(SRC.[Search_Term],      '')
             OR ISNULL(TGT.[Client],           '') <> ISNULL(SRC.[Client],           '')
        )
        THEN UPDATE SET
              TGT.[Client]           = SRC.[Client]
            , TGT.[CostElement_Desc] = SRC.[CostElement_Desc]
            , TGT.[Long_Description] = SRC.[Long_Description]
            , TGT.[Search_Term]      = SRC.[Search_Term]
            , TGT.[Load_Date]        = SRC.[Load_Date]
            , TGT.[DWH_Load_Date]    = GETDATE()

        WHEN NOT MATCHED BY TARGET
        THEN INSERT (
              [Client], [Language_Key], [Chart_of_Accounts], [Cost_Element]
            , [CostElement_Desc], [Long_Description], [Search_Term], [Load_Date]
        )
        VALUES (
              SRC.[Client], SRC.[Language_Key], SRC.[Chart_of_Accounts], SRC.[Cost_Element]
            , SRC.[CostElement_Desc], SRC.[Long_Description], SRC.[Search_Term], SRC.[Load_Date]
        )
        -- ↓ OUTPUT must be the last clause, before the semicolon
        OUTPUT $action INTO #MergeLog (MergeAction);

        COMMIT TRANSACTION;

        -- ── Summary ──────────────────────────────────────────────
        SELECT
            GETDATE() AS [RunTime],
            SUM(CASE WHEN MergeAction = 'INSERT' THEN 1 ELSE 0 END) AS [RowsInserted],
            SUM(CASE WHEN MergeAction = 'UPDATE' THEN 1 ELSE 0 END) AS [RowsUpdated]
        FROM #MergeLog;

        DROP TABLE #MergeLog;

    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;

        DROP TABLE IF EXISTS #MergeLog;

        DECLARE @Msg NVARCHAR(4000) = ERROR_MESSAGE();
        DECLARE @Sev INT            = ERROR_SEVERITY();
        DECLARE @St  INT            = ERROR_STATE();

        RAISERROR(@Msg, @Sev, @St);
    END CATCH;
END;
GO


