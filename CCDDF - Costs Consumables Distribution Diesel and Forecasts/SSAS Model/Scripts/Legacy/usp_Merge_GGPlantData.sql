/****** Object:  StoredProcedure [dbo].[usp_Merge_GGPlantData]    Script Date: 2026/08/25 12:21:16 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[usp_Merge_GGPlantData]
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        

        -- Step 1: Populate BK_Hash on staging rows that don't have it yet
        UPDATE [staging].[stgGGPlantData]
        SET [BK_Hash] = CONVERT(CHAR(64),
            HASHBYTES('SHA2_256',
                CONCAT(
                    ISNULL(CAST([MeasureID]                AS VARCHAR(10)),  ''),'|',
                    ISNULL(CONVERT(VARCHAR(50),[PeriodStart],121),           ''),'|',
                    ISNULL(CONVERT(VARCHAR(50),[PeriodEnd],  121),           ''),'|',
                    ISNULL(CAST([IntervalType]       AS VARCHAR(400)),       ''),'|',
                    ISNULL(CAST([Version]            AS VARCHAR(400)),       ''),'|',
                    ISNULL([RetrievalType],                                  ''),'|',
                    ISNULL(CAST([ValueChain]         AS VARCHAR(400)),       ''),'|',
                    ISNULL(CAST([CalculationRule]    AS VARCHAR(400)),       ''),'|',
                    ISNULL(CAST([KPI_L1]             AS VARCHAR(400)),       ''),'|',
                    ISNULL(CAST([KPI_L2]             AS VARCHAR(400)),       ''),'|',
                    ISNULL(CAST([KPI_L3]             AS VARCHAR(400)),       ''),'|',
                    ISNULL(CAST([KPI_L4]             AS VARCHAR(400)),       ''),'|',
                    ISNULL(CAST([KPI_L5]             AS VARCHAR(400)),       ''),'|',
                    ISNULL([KPI],                                            ''),'|',
                    ISNULL(CAST([Unit_of_Measure]    AS VARCHAR(400)),       ''),'|',
                    ISNULL(CAST([Wet_Indicator]      AS VARCHAR(400)),       ''),'|',
                    ISNULL(CAST([MaterialType]       AS VARCHAR(400)),       ''),'|',
                    ISNULL(CAST([AreaOfResponsibility] AS VARCHAR(400)),     ''),'|',
                    ISNULL(CAST([BusinessUnit]       AS VARCHAR(400)),       ''),'|',
                    ISNULL(CAST([LOC_L1]             AS VARCHAR(400)),       ''),'|',
                    ISNULL(CAST([LOC_L2]             AS VARCHAR(400)),       ''),'|',
                    ISNULL(CAST([LOC_L3]             AS VARCHAR(400)),       ''),'|',
                    ISNULL(CAST([LOC_L4]             AS VARCHAR(400)),       ''),'|',
                    ISNULL(CAST([LOC_L5]             AS VARCHAR(400)),       ''),'|',
                    ISNULL([Location],                                       '')
                )
            ), 2)
        WHERE [BK_Hash] IS NULL;

        -- Step 2: Populate BK_Hash on production rows that don't have it yet
        --         (only needed on first run after column is added)
        UPDATE [production].[GGPlantData]
        SET [BK_Hash] = CONVERT(CHAR(64),
            HASHBYTES('SHA2_256',
                CONCAT(
                    ISNULL(CAST([MeasureID]                AS VARCHAR(10)),  ''),'|',
                    ISNULL(CONVERT(VARCHAR(50),[PeriodStart],121),           ''),'|',
                    ISNULL(CONVERT(VARCHAR(50),[PeriodEnd],  121),           ''),'|',
                    ISNULL(CAST([IntervalType]       AS VARCHAR(400)),       ''),'|',
                    ISNULL(CAST([Version]            AS VARCHAR(400)),       ''),'|',
                    ISNULL([RetrievalType],                                  ''),'|',
                    ISNULL(CAST([ValueChain]         AS VARCHAR(400)),       ''),'|',
                    ISNULL(CAST([CalculationRule]    AS VARCHAR(400)),       ''),'|',
                    ISNULL(CAST([KPI_L1]             AS VARCHAR(400)),       ''),'|',
                    ISNULL(CAST([KPI_L2]             AS VARCHAR(400)),       ''),'|',
                    ISNULL(CAST([KPI_L3]             AS VARCHAR(400)),       ''),'|',
                    ISNULL(CAST([KPI_L4]             AS VARCHAR(400)),       ''),'|',
                    ISNULL(CAST([KPI_L5]             AS VARCHAR(400)),       ''),'|',
                    ISNULL([KPI],                                            ''),'|',
                    ISNULL(CAST([Unit_of_Measure]    AS VARCHAR(400)),       ''),'|',
                    ISNULL(CAST([Wet_Indicator]      AS VARCHAR(400)),       ''),'|',
                    ISNULL(CAST([MaterialType]       AS VARCHAR(400)),       ''),'|',
                    ISNULL(CAST([AreaOfResponsibility] AS VARCHAR(400)),     ''),'|',
                    ISNULL(CAST([BusinessUnit]       AS VARCHAR(400)),       ''),'|',
                    ISNULL(CAST([LOC_L1]             AS VARCHAR(400)),       ''),'|',
                    ISNULL(CAST([LOC_L2]             AS VARCHAR(400)),       ''),'|',
                    ISNULL(CAST([LOC_L3]             AS VARCHAR(400)),       ''),'|',
                    ISNULL(CAST([LOC_L4]             AS VARCHAR(400)),       ''),'|',
                    ISNULL(CAST([LOC_L5]             AS VARCHAR(400)),       ''),'|',
                    ISNULL([Location],                                       '')
                )
            ), 2)
        WHERE [BK_Hash] IS NULL;


		WITH CTE_StagingDupes AS (
			SELECT 
				ROW_NUMBER() OVER (
					PARTITION BY BK_Hash 
					ORDER BY LastUpdate DESC
				) AS rn
			FROM [staging].[stgGGPlantData]
		)
		DELETE FROM CTE_StagingDupes
		WHERE rn > 1;

        -- Step 3: MERGE staging into production
        DECLARE @MergeOutput TABLE ([Action] NVARCHAR(10));

        MERGE [production].[GGPlantData] AS tgt
        USING [staging].[stgGGPlantData] AS src
        ON tgt.[BK_Hash] = src.[BK_Hash]
        WHEN MATCHED THEN
            UPDATE SET
                 tgt.[Value]                      = src.[Value]
                ,tgt.[ReportDateTime]             = src.[ReportDateTime]
                ,tgt.[ReportDateYear]             = src.[ReportDateYear]
                ,tgt.[ReportDateMonth]            = src.[ReportDateMonth]
                ,tgt.[ReportDateDay]              = src.[ReportDateDay]
                ,tgt.[RetrievalType]              = src.[RetrievalType]
                ,tgt.[ValueChain]                 = src.[ValueChain]
                ,tgt.[CalculationRule]            = src.[CalculationRule]
                ,tgt.[Confidentiality]            = src.[Confidentiality]
                ,tgt.[KPI]                        = src.[KPI]
                ,tgt.[Unit_of_Measure]            = src.[Unit_of_Measure]
                ,tgt.[Wet_Indicator]              = src.[Wet_Indicator]
                ,tgt.[MaterialType]               = src.[MaterialType]
                ,tgt.[AreaOfResponsibility]       = src.[AreaOfResponsibility]
                ,tgt.[BusinessUnit]               = src.[BusinessUnit]
                ,tgt.[LOC_L1]                     = src.[LOC_L1]
                ,tgt.[LOC_L2]                     = src.[LOC_L2]
                ,tgt.[LOC_L3]                     = src.[LOC_L3]
                ,tgt.[LOC_L4]                     = src.[LOC_L4]
                ,tgt.[LOC_L5]                     = src.[LOC_L5]
                ,tgt.[Location]                   = src.[Location]
                ,tgt.[DisplayName_L1]             = src.[DisplayName_L1]
                ,tgt.[DisplayName_L2]             = src.[DisplayName_L2]
                ,tgt.[DisplayName_L3]             = src.[DisplayName_L3]
                ,tgt.[ReportDisplayName]          = src.[ReportDisplayName]
                ,tgt.[Recommended_Display_Format] = src.[Recommended_Display_Format]
                ,tgt.[LimitLow]                   = src.[LimitLow]
                ,tgt.[LimitLowChartColor]         = src.[LimitLowChartColor]
                ,tgt.[LimitHigh]                  = src.[LimitHigh]
                ,tgt.[LimitHighChartColor]        = src.[LimitHighChartColor]
                ,tgt.[LimitLowLow]                = src.[LimitLowLow]
                ,tgt.[LimitLowLowChartColor]      = src.[LimitLowLowChartColor]
                ,tgt.[LimitHighHigh]              = src.[LimitHighHigh]
                ,tgt.[LimitHighHighColor]         = src.[LimitHighHighColor]
                ,tgt.[ValidFromDate]              = src.[ValidFromDate]
                ,tgt.[LastUpdate]                 = src.[LastUpdate]
                ,tgt.[BK_Hash]                    = src.[BK_Hash]  -- keep in sync
        WHEN NOT MATCHED BY TARGET THEN
            INSERT (
                 [MeasureID],[Value],[PeriodStart],[PeriodEnd],[IntervalType]
                ,[ReportDateTime],[ReportDateYear],[ReportDateMonth],[ReportDateDay]
                ,[RetrievalType],[ValueChain],[Version],[CalculationRule],[Confidentiality]
                ,[KPI_L1],[KPI_L2],[KPI_L3],[KPI_L4],[KPI_L5],[KPI]
                ,[Unit_of_Measure],[Wet_Indicator],[MaterialType],[AreaOfResponsibility],[BusinessUnit]
                ,[LOC_L1],[LOC_L2],[LOC_L3],[LOC_L4],[LOC_L5],[Location]
                ,[DisplayName_L1],[DisplayName_L2],[DisplayName_L3],[ReportDisplayName]
                ,[Recommended_Display_Format]
                ,[LimitLow],[LimitLowChartColor],[LimitHigh],[LimitHighChartColor]
                ,[LimitLowLow],[LimitLowLowChartColor],[LimitHighHigh],[LimitHighHighColor]
                ,[ValidFromDate],[LastUpdate],[InsertDate],[BK_Hash]
            )
            VALUES (
                 src.[MeasureID],src.[Value],src.[PeriodStart],src.[PeriodEnd],src.[IntervalType]
                ,src.[ReportDateTime],src.[ReportDateYear],src.[ReportDateMonth],src.[ReportDateDay]
                ,src.[RetrievalType],src.[ValueChain],src.[Version],src.[CalculationRule],src.[Confidentiality]
                ,src.[KPI_L1],src.[KPI_L2],src.[KPI_L3],src.[KPI_L4],src.[KPI_L5],src.[KPI]
                ,src.[Unit_of_Measure],src.[Wet_Indicator],src.[MaterialType],src.[AreaOfResponsibility],src.[BusinessUnit]
                ,src.[LOC_L1],src.[LOC_L2],src.[LOC_L3],src.[LOC_L4],src.[LOC_L5],src.[Location]
                ,src.[DisplayName_L1],src.[DisplayName_L2],src.[DisplayName_L3],src.[ReportDisplayName]
                ,src.[Recommended_Display_Format]
                ,src.[LimitLow],src.[LimitLowChartColor],src.[LimitHigh],src.[LimitHighChartColor]
                ,src.[LimitLowLow],src.[LimitLowLowChartColor],src.[LimitHighHigh],src.[LimitHighHighColor]
                ,src.[ValidFromDate],src.[LastUpdate],GETDATE(),src.[BK_Hash]
            )
        OUTPUT $action INTO @MergeOutput([Action]);

        -- Step 4: Row count logging
        DECLARE @Inserted INT, @Updated INT;
        SELECT
             @Inserted = SUM(CASE WHEN [Action] = 'INSERT' THEN 1 ELSE 0 END)
            ,@Updated  = SUM(CASE WHEN [Action] = 'UPDATE' THEN 1 ELSE 0 END)
        FROM @MergeOutput;

      

        PRINT 'usp_Merge_GGPlantData completed. Inserted: '
              + CAST(ISNULL(@Inserted,0) AS VARCHAR)
              + ', Updated: '
              + CAST(ISNULL(@Updated,0) AS VARCHAR);

    END TRY
    BEGIN CATCH

      

        DECLARE @ErrMsg  NVARCHAR(4000) = ERROR_MESSAGE();
        DECLARE @ErrLine INT            = ERROR_LINE();
        DECLARE @ErrProc NVARCHAR(128)  = ERROR_PROCEDURE();

        RAISERROR('Error in %s at line %d: %s', 16, 1, @ErrProc, @ErrLine, @ErrMsg);

    END CATCH;
END;
GO


