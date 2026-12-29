/****** Object:  StoredProcedure [dbo].[usp_CostElement_HIERARCHY_FLAT_LEVEL]    Script Date: 2026/08/25 12:19:07 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[usp_CostElement_HIERARCHY_FLAT_LEVEL]
AS
BEGIN
    SET NOCOUNT ON;

    -- ================================================================
    -- STEP 1: Recursive hierarchy traversal
    -- ================================================================
    IF OBJECT_ID(N'tempdb..#LT_HIERARCHY') IS NOT NULL DROP TABLE #LT_HIERARCHY;

    ;WITH HIERARCHY_CTE AS
    (
        -- Anchor: roots that have child groups in SETNODE
        SELECT DISTINCT
            MANDT,
            CAST(NULL    AS VARCHAR(256))  AS PARENT,
            CAST(SETNAME AS VARCHAR(256))  AS GROUP_NODE,
            CAST(NULL    AS VARCHAR(256))  AS COST_ELEMENT,
            1                             AS [LEVEL],
            CAST('ISCO'  AS VARCHAR(10))  AS CONTROLLING_AREA,
            CAST(SETNAME AS VARCHAR(256)) AS ROOT_SETNAME,
            CAST(SETNAME AS VARCHAR(4000)) AS PATH
        FROM SETNODE
        WHERE SETCLASS = '0102'
          AND SUBCLASS  = 'ISCO'

        UNION

        -- Anchor: roots that only appear in SETLEAF
        SELECT DISTINCT
            MANDT,
            CAST(NULL    AS VARCHAR(256)),
            CAST(SETNAME AS VARCHAR(256)),
            CAST(NULL    AS VARCHAR(256)),
            1,
            CAST('ISCO'  AS VARCHAR(10)),
            CAST(SETNAME AS VARCHAR(256)),
            CAST(SETNAME AS VARCHAR(4000))
        FROM SETLEAF
        WHERE SETCLASS = '0102'
          AND SUBCLASS  = 'ISCO'

        UNION ALL

        -- Recursive: walk down through child nodes
        SELECT
            child.MANDT,
            CAST(child.SETNAME    AS VARCHAR(256)),
            CAST(child.SUBSETNAME AS VARCHAR(256)),
            CAST(NULL             AS VARCHAR(256)),
            parent_row.[LEVEL] + 1,
            CAST('ISCO'           AS VARCHAR(10)),
            parent_row.ROOT_SETNAME,
            CAST(parent_row.PATH + '>' + child.SUBSETNAME AS VARCHAR(4000))
        FROM HIERARCHY_CTE AS parent_row
        INNER JOIN SETNODE AS child
            ON  child.MANDT    = parent_row.MANDT
            AND child.SETNAME  = parent_row.GROUP_NODE
        WHERE child.SETCLASS = '0102'
          AND child.SUBCLASS  = 'ISCO'
          AND parent_row.PATH NOT LIKE '%>' + child.SUBSETNAME + '%'
    )
    SELECT DISTINCT
        MANDT, PARENT, GROUP_NODE, COST_ELEMENT,
        [LEVEL], CONTROLLING_AREA, ROOT_SETNAME
    INTO #LT_HIERARCHY
    FROM HIERARCHY_CTE
    OPTION (MAXRECURSION 50);

    -- ================================================================
    -- STEP 2: Resolve cost elements via CSKA
    -- ================================================================
    IF OBJECT_ID(N'tempdb..#LT_CE') IS NOT NULL DROP TABLE #LT_CE;

    SELECT DISTINCT
        h.MANDT,
        CAST(sl.SETNAME AS VARCHAR(256)) AS PARENT,
        CAST(NULL       AS VARCHAR(256)) AS GROUP_NODE,
        CAST(ca.KSTAR   AS VARCHAR(256)) AS COST_ELEMENT,
        h.[LEVEL] + 1                   AS [LEVEL],
        CAST('ISCO'     AS VARCHAR(10)) AS CONTROLLING_AREA,
        h.ROOT_SETNAME
    INTO #LT_CE
    FROM #LT_HIERARCHY AS h
    INNER JOIN SETLEAF AS sl
        ON  sl.MANDT    = h.MANDT
        AND sl.SETNAME  = h.GROUP_NODE
        AND sl.SETCLASS = '0102'
        AND sl.SUBCLASS = 'ISCO'
    INNER JOIN CSKA AS ca
        ON  ca.MANDT  = sl.MANDT
        AND ca.KSTAR >= sl.VALFROM
        AND ca.KSTAR <= sl.VALTO
        AND ca.KTOPL  = 'ISCO';

    -- ================================================================
    -- STEP 3: Combine hierarchy nodes + resolved cost elements
    -- ================================================================
    IF OBJECT_ID(N'tempdb..#CE_ALL') IS NOT NULL DROP TABLE #CE_ALL;

    SELECT MANDT, PARENT, GROUP_NODE, COST_ELEMENT,
           [LEVEL], CONTROLLING_AREA, ROOT_SETNAME
    INTO #CE_ALL
    FROM #LT_HIERARCHY
    UNION
    SELECT MANDT, PARENT, GROUP_NODE, COST_ELEMENT,
           [LEVEL], CONTROLLING_AREA, ROOT_SETNAME
    FROM #LT_CE;

    CREATE CLUSTERED INDEX IX_CEALL_Level
        ON #CE_ALL ([LEVEL], MANDT, PARENT, GROUP_NODE);

    -- ================================================================
    -- STEP 4: Enrich with descriptions
    -- Group nodes  → SETHEADERT
    -- Cost elements → CSKU (English only)
    -- ================================================================
    IF OBJECT_ID(N'tempdb..#CE_ENRICHED') IS NOT NULL DROP TABLE #CE_ENRICHED;

    SELECT
        ca.MANDT,
        ca.PARENT,
        ca.[LEVEL],
        ca.CONTROLLING_AREA,
        ca.ROOT_SETNAME,
        ISNULL(ca.GROUP_NODE, ca.COST_ELEMENT) AS LEVEL_NODE,
        ISNULL(sh.DESCRIPT, ck.LTEXT)          AS LEVEL_NODE_DESCRIPTION
    INTO #CE_ENRICHED
    FROM #CE_ALL AS ca
    LEFT JOIN dbo.SETHEADERT AS sh
        ON  sh.MANDT    = ca.MANDT
        AND sh.SETNAME  = ISNULL(ca.GROUP_NODE, ca.COST_ELEMENT)
        AND sh.SETCLASS = '0102'
        AND sh.SUBCLASS = 'ISCO'
    LEFT JOIN CSKU AS ck
        ON  ck.MANDT = ca.MANDT
        AND ck.KSTAR = ISNULL(ca.GROUP_NODE, ca.COST_ELEMENT)
        AND ck.KTOPL = ca.CONTROLLING_AREA
        AND ck.SPRAS = 'E';

    CREATE CLUSTERED INDEX IX_CEENR_Level
        ON #CE_ENRICHED ([LEVEL], MANDT, PARENT, LEVEL_NODE);

    -- ================================================================
    -- STEP 5: Materialize the full 11-level join once
    -- ================================================================
    IF OBJECT_ID(N'tempdb..#JOINED') IS NOT NULL DROP TABLE #JOINED;

    SELECT
        lvl1.MANDT,
        lvl1.CONTROLLING_AREA,
        lvl1.ROOT_SETNAME,
        lvl1.LEVEL_NODE  [LEVEL1],  lvl1.LEVEL_NODE_DESCRIPTION [LEVEL1_DESCRIPTION],
        lvl2.LEVEL_NODE  [LEVEL2],  lvl2.LEVEL_NODE_DESCRIPTION [LEVEL2_DESCRIPTION],
        lvl3.LEVEL_NODE  [LEVEL3],  lvl3.LEVEL_NODE_DESCRIPTION [LEVEL3_DESCRIPTION],
        lvl4.LEVEL_NODE  [LEVEL4],  lvl4.LEVEL_NODE_DESCRIPTION [LEVEL4_DESCRIPTION],
        lvl5.LEVEL_NODE  [LEVEL5],  lvl5.LEVEL_NODE_DESCRIPTION [LEVEL5_DESCRIPTION],
        lvl6.LEVEL_NODE  [LEVEL6],  lvl6.LEVEL_NODE_DESCRIPTION [LEVEL6_DESCRIPTION],
        lvl7.LEVEL_NODE  [LEVEL7],  lvl7.LEVEL_NODE_DESCRIPTION [LEVEL7_DESCRIPTION],
        lvl8.LEVEL_NODE  [LEVEL8],  lvl8.LEVEL_NODE_DESCRIPTION [LEVEL8_DESCRIPTION],
        lvl9.LEVEL_NODE  [LEVEL9],  lvl9.LEVEL_NODE_DESCRIPTION [LEVEL9_DESCRIPTION],
        lvl10.LEVEL_NODE [LEVEL10], lvl10.LEVEL_NODE_DESCRIPTION [LEVEL10_DESCRIPTION],
        lvl11.LEVEL_NODE [LEVEL11], lvl11.LEVEL_NODE_DESCRIPTION [LEVEL11_DESCRIPTION],
        COALESCE(
            lvl11.LEVEL_NODE, lvl10.LEVEL_NODE, lvl9.LEVEL_NODE,
            lvl8.LEVEL_NODE,  lvl7.LEVEL_NODE,  lvl6.LEVEL_NODE,
            lvl5.LEVEL_NODE,  lvl4.LEVEL_NODE,  lvl3.LEVEL_NODE,
            lvl2.LEVEL_NODE,  lvl1.LEVEL_NODE
        ) AS LEAF_NODE,
        CASE WHEN lvl2.LEVEL_NODE  IS NULL                                   THEN 1 ELSE 0 END AS IS_LEAF_AT_1,
        CASE WHEN lvl2.LEVEL_NODE  IS NOT NULL AND lvl3.LEVEL_NODE  IS NULL  THEN 1 ELSE 0 END AS IS_LEAF_AT_2,
        CASE WHEN lvl3.LEVEL_NODE  IS NOT NULL AND lvl4.LEVEL_NODE  IS NULL  THEN 1 ELSE 0 END AS IS_LEAF_AT_3,
        CASE WHEN lvl4.LEVEL_NODE  IS NOT NULL AND lvl5.LEVEL_NODE  IS NULL  THEN 1 ELSE 0 END AS IS_LEAF_AT_4,
        CASE WHEN lvl5.LEVEL_NODE  IS NOT NULL AND lvl6.LEVEL_NODE  IS NULL  THEN 1 ELSE 0 END AS IS_LEAF_AT_5,
        CASE WHEN lvl6.LEVEL_NODE  IS NOT NULL AND lvl7.LEVEL_NODE  IS NULL  THEN 1 ELSE 0 END AS IS_LEAF_AT_6,
        CASE WHEN lvl7.LEVEL_NODE  IS NOT NULL AND lvl8.LEVEL_NODE  IS NULL  THEN 1 ELSE 0 END AS IS_LEAF_AT_7,
        CASE WHEN lvl8.LEVEL_NODE  IS NOT NULL AND lvl9.LEVEL_NODE  IS NULL  THEN 1 ELSE 0 END AS IS_LEAF_AT_8,
        CASE WHEN lvl9.LEVEL_NODE  IS NOT NULL AND lvl10.LEVEL_NODE IS NULL  THEN 1 ELSE 0 END AS IS_LEAF_AT_9,
        CASE WHEN lvl10.LEVEL_NODE IS NOT NULL AND lvl11.LEVEL_NODE IS NULL  THEN 1 ELSE 0 END AS IS_LEAF_AT_10,
        CASE WHEN lvl11.LEVEL_NODE IS NOT NULL                                THEN 1 ELSE 0 END AS IS_LEAF_AT_11
    INTO #JOINED
    FROM      (SELECT * FROM #CE_ENRICHED WHERE [LEVEL] = 1)  lvl1
    LEFT JOIN (SELECT * FROM #CE_ENRICHED WHERE [LEVEL] = 2)  lvl2  ON lvl1.MANDT  = lvl2.MANDT  AND lvl1.LEVEL_NODE = lvl2.PARENT
    LEFT JOIN (SELECT * FROM #CE_ENRICHED WHERE [LEVEL] = 3)  lvl3  ON lvl2.MANDT  = lvl3.MANDT  AND lvl2.LEVEL_NODE = lvl3.PARENT
    LEFT JOIN (SELECT * FROM #CE_ENRICHED WHERE [LEVEL] = 4)  lvl4  ON lvl3.MANDT  = lvl4.MANDT  AND lvl3.LEVEL_NODE = lvl4.PARENT
    LEFT JOIN (SELECT * FROM #CE_ENRICHED WHERE [LEVEL] = 5)  lvl5  ON lvl4.MANDT  = lvl5.MANDT  AND lvl4.LEVEL_NODE = lvl5.PARENT
    LEFT JOIN (SELECT * FROM #CE_ENRICHED WHERE [LEVEL] = 6)  lvl6  ON lvl5.MANDT  = lvl6.MANDT  AND lvl5.LEVEL_NODE = lvl6.PARENT
    LEFT JOIN (SELECT * FROM #CE_ENRICHED WHERE [LEVEL] = 7)  lvl7  ON lvl6.MANDT  = lvl7.MANDT  AND lvl6.LEVEL_NODE = lvl7.PARENT
    LEFT JOIN (SELECT * FROM #CE_ENRICHED WHERE [LEVEL] = 8)  lvl8  ON lvl7.MANDT  = lvl8.MANDT  AND lvl7.LEVEL_NODE = lvl8.PARENT
    LEFT JOIN (SELECT * FROM #CE_ENRICHED WHERE [LEVEL] = 9)  lvl9  ON lvl8.MANDT  = lvl9.MANDT  AND lvl8.LEVEL_NODE = lvl9.PARENT
    LEFT JOIN (SELECT * FROM #CE_ENRICHED WHERE [LEVEL] = 10) lvl10 ON lvl9.MANDT  = lvl10.MANDT AND lvl9.LEVEL_NODE = lvl10.PARENT
    LEFT JOIN (SELECT * FROM #CE_ENRICHED WHERE [LEVEL] = 11) lvl11 ON lvl10.MANDT = lvl11.MANDT AND lvl10.LEVEL_NODE= lvl11.PARENT;

    -- ================================================================
    -- STEP 6: Flatten + deduplicate into staging
    -- ================================================================
    IF OBJECT_ID(N'tempdb..#FLAT_STAGE') IS NOT NULL DROP TABLE #FLAT_STAGE;

    ;WITH FLAT_RAW AS
    (
        SELECT
            MANDT, CONTROLLING_AREA, ROOT_SETNAME,
            CASE
                WHEN IS_LEAF_AT_11 = 1 THEN LEVEL11
                WHEN IS_LEAF_AT_10 = 1 THEN LEVEL10
                WHEN IS_LEAF_AT_9  = 1 THEN LEVEL9
                WHEN IS_LEAF_AT_8  = 1 THEN LEVEL8
                WHEN IS_LEAF_AT_7  = 1 THEN LEVEL7
                WHEN IS_LEAF_AT_6  = 1 THEN LEVEL6
                WHEN IS_LEAF_AT_5  = 1 THEN LEVEL5
                WHEN IS_LEAF_AT_4  = 1 THEN LEVEL4
                WHEN IS_LEAF_AT_3  = 1 THEN LEVEL3
                WHEN IS_LEAF_AT_2  = 1 THEN LEVEL2
                ELSE LEVEL1
            END AS LEVEL_NODE,
            LEVEL1,  LEVEL1_DESCRIPTION,
            LEVEL2,  LEVEL2_DESCRIPTION,
            LEVEL3,  LEVEL3_DESCRIPTION,
            LEVEL4,  LEVEL4_DESCRIPTION,
            LEVEL5,  LEVEL5_DESCRIPTION,
            LEVEL6,  LEVEL6_DESCRIPTION,
            LEVEL7,  LEVEL7_DESCRIPTION,
            LEVEL8,  LEVEL8_DESCRIPTION,
            LEVEL9,  LEVEL9_DESCRIPTION,
            LEVEL10, LEVEL10_DESCRIPTION,
            LEVEL11, LEVEL11_DESCRIPTION,
            LEAF_NODE,
            ROW_NUMBER() OVER (
                PARTITION BY
                    MANDT, CONTROLLING_AREA, ROOT_SETNAME,
                    CASE
                        WHEN IS_LEAF_AT_11 = 1 THEN LEVEL11
                        WHEN IS_LEAF_AT_10 = 1 THEN LEVEL10
                        WHEN IS_LEAF_AT_9  = 1 THEN LEVEL9
                        WHEN IS_LEAF_AT_8  = 1 THEN LEVEL8
                        WHEN IS_LEAF_AT_7  = 1 THEN LEVEL7
                        WHEN IS_LEAF_AT_6  = 1 THEN LEVEL6
                        WHEN IS_LEAF_AT_5  = 1 THEN LEVEL5
                        WHEN IS_LEAF_AT_4  = 1 THEN LEVEL4
                        WHEN IS_LEAF_AT_3  = 1 THEN LEVEL3
                        WHEN IS_LEAF_AT_2  = 1 THEN LEVEL2
                        ELSE LEVEL1
                    END
                ORDER BY
                    (CASE WHEN LEVEL2  IS NULL THEN 0 ELSE 1 END +
                     CASE WHEN LEVEL3  IS NULL THEN 0 ELSE 1 END +
                     CASE WHEN LEVEL4  IS NULL THEN 0 ELSE 1 END +
                     CASE WHEN LEVEL5  IS NULL THEN 0 ELSE 1 END +
                     CASE WHEN LEVEL6  IS NULL THEN 0 ELSE 1 END +
                     CASE WHEN LEVEL7  IS NULL THEN 0 ELSE 1 END +
                     CASE WHEN LEVEL8  IS NULL THEN 0 ELSE 1 END +
                     CASE WHEN LEVEL9  IS NULL THEN 0 ELSE 1 END +
                     CASE WHEN LEVEL10 IS NULL THEN 0 ELSE 1 END +
                     CASE WHEN LEVEL11 IS NULL THEN 0 ELSE 1 END) DESC,
                    ISNULL(LEVEL2,'') + ISNULL(LEVEL3,'') + ISNULL(LEVEL4,'') ASC
            ) AS RN
        FROM #JOINED
        WHERE IS_LEAF_AT_1  = 1 OR IS_LEAF_AT_2  = 1 OR IS_LEAF_AT_3  = 1
           OR IS_LEAF_AT_4  = 1 OR IS_LEAF_AT_5  = 1 OR IS_LEAF_AT_6  = 1
           OR IS_LEAF_AT_7  = 1 OR IS_LEAF_AT_8  = 1 OR IS_LEAF_AT_9  = 1
           OR IS_LEAF_AT_10 = 1 OR IS_LEAF_AT_11 = 1
    )
    SELECT
        MANDT, CONTROLLING_AREA, ROOT_SETNAME, LEVEL_NODE,
        LEVEL1,  LEVEL1_DESCRIPTION,  LEVEL2,  LEVEL2_DESCRIPTION,
        LEVEL3,  LEVEL3_DESCRIPTION,  LEVEL4,  LEVEL4_DESCRIPTION,
        LEVEL5,  LEVEL5_DESCRIPTION,  LEVEL6,  LEVEL6_DESCRIPTION,
        LEVEL7,  LEVEL7_DESCRIPTION,  LEVEL8,  LEVEL8_DESCRIPTION,
        LEVEL9,  LEVEL9_DESCRIPTION,  LEVEL10, LEVEL10_DESCRIPTION,
        LEVEL11, LEVEL11_DESCRIPTION, LEAF_NODE,
        GETDATE() AS LOAD_DATETIME
    INTO #FLAT_STAGE
    FROM FLAT_RAW
    WHERE RN = 1;

    -- Safety check before touching the target
    IF EXISTS (
        SELECT MANDT, CONTROLLING_AREA, ROOT_SETNAME, LEVEL_NODE
        FROM #FLAT_STAGE
        GROUP BY MANDT, CONTROLLING_AREA, ROOT_SETNAME, LEVEL_NODE
        HAVING COUNT(*) > 1
    )
    BEGIN
        RAISERROR(
            'Duplicate LEVEL_NODE keys found in staging after deduplication. Check ISCO source data for shared nodes.',
            16, 1
        );
        RETURN;
    END;

    -- ================================================================
    -- STEP 7: Create target table if it does not yet exist
    -- ================================================================
    IF OBJECT_ID('dbo.CE_HIERARCHY_FLAT_LEVEL', 'U') IS NULL
    BEGIN
        CREATE TABLE dbo.CE_HIERARCHY_FLAT_LEVEL (
            MANDT                VARCHAR(256)  NOT NULL,
            CONTROLLING_AREA     VARCHAR(256)  NOT NULL,
            ROOT_SETNAME         VARCHAR(256)  NOT NULL,
            LEVEL_NODE           VARCHAR(256)  NOT NULL,
            LEVEL1               VARCHAR(256)  NULL,  LEVEL1_DESCRIPTION  VARCHAR(512) NULL,
            LEVEL2               VARCHAR(256)  NULL,  LEVEL2_DESCRIPTION  VARCHAR(512) NULL,
            LEVEL3               VARCHAR(256)  NULL,  LEVEL3_DESCRIPTION  VARCHAR(512) NULL,
            LEVEL4               VARCHAR(256)  NULL,  LEVEL4_DESCRIPTION  VARCHAR(512) NULL,
            LEVEL5               VARCHAR(256)  NULL,  LEVEL5_DESCRIPTION  VARCHAR(512) NULL,
            LEVEL6               VARCHAR(256)  NULL,  LEVEL6_DESCRIPTION  VARCHAR(512) NULL,
            LEVEL7               VARCHAR(256)  NULL,  LEVEL7_DESCRIPTION  VARCHAR(512) NULL,
            LEVEL8               VARCHAR(256)  NULL,  LEVEL8_DESCRIPTION  VARCHAR(512) NULL,
            LEVEL9               VARCHAR(256)  NULL,  LEVEL9_DESCRIPTION  VARCHAR(512) NULL,
            LEVEL10              VARCHAR(256)  NULL,  LEVEL10_DESCRIPTION VARCHAR(512) NULL,
            LEVEL11              VARCHAR(256)  NULL,  LEVEL11_DESCRIPTION VARCHAR(512) NULL,
            LEAF_NODE            VARCHAR(256)  NULL,
            LOAD_DATETIME        DATETIME      NOT NULL DEFAULT GETDATE(),
            CONSTRAINT PK_CEFlat PRIMARY KEY
                (MANDT, CONTROLLING_AREA, ROOT_SETNAME, LEVEL_NODE)
        );

        CREATE INDEX IX_CEFlat_RootSet  ON dbo.CE_HIERARCHY_FLAT_LEVEL (ROOT_SETNAME);
        CREATE INDEX IX_CEFlat_LeafNode ON dbo.CE_HIERARCHY_FLAT_LEVEL (LEAF_NODE);
        CREATE INDEX IX_CEFlat_Level1   ON dbo.CE_HIERARCHY_FLAT_LEVEL (LEVEL1);
    END;

    -- ================================================================
    -- STEP 8: Smart MERGE — inserts new, updates changed, deletes removed
    -- No parameter needed. The MERGE always makes the table match source.
    -- ================================================================
    BEGIN TRY
        BEGIN TRANSACTION;

        MERGE dbo.CE_HIERARCHY_FLAT_LEVEL AS TGT
        USING #FLAT_STAGE AS SRC
            ON  TGT.MANDT            = SRC.MANDT
            AND TGT.CONTROLLING_AREA = SRC.CONTROLLING_AREA
            AND TGT.ROOT_SETNAME     = SRC.ROOT_SETNAME
            AND TGT.LEVEL_NODE       = SRC.LEVEL_NODE

        -- Only update rows where something actually changed
        -- Avoids unnecessary I/O on rows that haven't moved
        WHEN MATCHED AND (
            ISNULL(TGT.LEVEL1,  '') <> ISNULL(SRC.LEVEL1,  '') OR ISNULL(TGT.LEVEL1_DESCRIPTION,  '') <> ISNULL(SRC.LEVEL1_DESCRIPTION,  '') OR
            ISNULL(TGT.LEVEL2,  '') <> ISNULL(SRC.LEVEL2,  '') OR ISNULL(TGT.LEVEL2_DESCRIPTION,  '') <> ISNULL(SRC.LEVEL2_DESCRIPTION,  '') OR
            ISNULL(TGT.LEVEL3,  '') <> ISNULL(SRC.LEVEL3,  '') OR ISNULL(TGT.LEVEL3_DESCRIPTION,  '') <> ISNULL(SRC.LEVEL3_DESCRIPTION,  '') OR
            ISNULL(TGT.LEVEL4,  '') <> ISNULL(SRC.LEVEL4,  '') OR ISNULL(TGT.LEVEL4_DESCRIPTION,  '') <> ISNULL(SRC.LEVEL4_DESCRIPTION,  '') OR
            ISNULL(TGT.LEVEL5,  '') <> ISNULL(SRC.LEVEL5,  '') OR ISNULL(TGT.LEVEL5_DESCRIPTION,  '') <> ISNULL(SRC.LEVEL5_DESCRIPTION,  '') OR
            ISNULL(TGT.LEVEL6,  '') <> ISNULL(SRC.LEVEL6,  '') OR ISNULL(TGT.LEVEL6_DESCRIPTION,  '') <> ISNULL(SRC.LEVEL6_DESCRIPTION,  '') OR
            ISNULL(TGT.LEVEL7,  '') <> ISNULL(SRC.LEVEL7,  '') OR ISNULL(TGT.LEVEL7_DESCRIPTION,  '') <> ISNULL(SRC.LEVEL7_DESCRIPTION,  '') OR
            ISNULL(TGT.LEVEL8,  '') <> ISNULL(SRC.LEVEL8,  '') OR ISNULL(TGT.LEVEL8_DESCRIPTION,  '') <> ISNULL(SRC.LEVEL8_DESCRIPTION,  '') OR
            ISNULL(TGT.LEVEL9,  '') <> ISNULL(SRC.LEVEL9,  '') OR ISNULL(TGT.LEVEL9_DESCRIPTION,  '') <> ISNULL(SRC.LEVEL9_DESCRIPTION,  '') OR
            ISNULL(TGT.LEVEL10, '') <> ISNULL(SRC.LEVEL10, '') OR ISNULL(TGT.LEVEL10_DESCRIPTION, '') <> ISNULL(SRC.LEVEL10_DESCRIPTION, '') OR
            ISNULL(TGT.LEVEL11, '') <> ISNULL(SRC.LEVEL11, '') OR ISNULL(TGT.LEVEL11_DESCRIPTION, '') <> ISNULL(SRC.LEVEL11_DESCRIPTION, '') OR
            ISNULL(TGT.LEAF_NODE,'') <> ISNULL(SRC.LEAF_NODE,'')
        )
        THEN UPDATE SET
            TGT.LEVEL1               = SRC.LEVEL1,
            TGT.LEVEL1_DESCRIPTION   = SRC.LEVEL1_DESCRIPTION,
            TGT.LEVEL2               = SRC.LEVEL2,
            TGT.LEVEL2_DESCRIPTION   = SRC.LEVEL2_DESCRIPTION,
            TGT.LEVEL3               = SRC.LEVEL3,
            TGT.LEVEL3_DESCRIPTION   = SRC.LEVEL3_DESCRIPTION,
            TGT.LEVEL4               = SRC.LEVEL4,
            TGT.LEVEL4_DESCRIPTION   = SRC.LEVEL4_DESCRIPTION,
            TGT.LEVEL5               = SRC.LEVEL5,
            TGT.LEVEL5_DESCRIPTION   = SRC.LEVEL5_DESCRIPTION,
            TGT.LEVEL6               = SRC.LEVEL6,
            TGT.LEVEL6_DESCRIPTION   = SRC.LEVEL6_DESCRIPTION,
            TGT.LEVEL7               = SRC.LEVEL7,
            TGT.LEVEL7_DESCRIPTION   = SRC.LEVEL7_DESCRIPTION,
            TGT.LEVEL8               = SRC.LEVEL8,
            TGT.LEVEL8_DESCRIPTION   = SRC.LEVEL8_DESCRIPTION,
            TGT.LEVEL9               = SRC.LEVEL9,
            TGT.LEVEL9_DESCRIPTION   = SRC.LEVEL9_DESCRIPTION,
            TGT.LEVEL10              = SRC.LEVEL10,
            TGT.LEVEL10_DESCRIPTION  = SRC.LEVEL10_DESCRIPTION,
            TGT.LEVEL11              = SRC.LEVEL11,
            TGT.LEVEL11_DESCRIPTION  = SRC.LEVEL11_DESCRIPTION,
            TGT.LEAF_NODE            = SRC.LEAF_NODE,
            TGT.LOAD_DATETIME        = SRC.LOAD_DATETIME

        -- Net-new nodes that appeared in source
        WHEN NOT MATCHED BY TARGET THEN
            INSERT (
                MANDT, CONTROLLING_AREA, ROOT_SETNAME, LEVEL_NODE,
                LEVEL1,  LEVEL1_DESCRIPTION,  LEVEL2,  LEVEL2_DESCRIPTION,
                LEVEL3,  LEVEL3_DESCRIPTION,  LEVEL4,  LEVEL4_DESCRIPTION,
                LEVEL5,  LEVEL5_DESCRIPTION,  LEVEL6,  LEVEL6_DESCRIPTION,
                LEVEL7,  LEVEL7_DESCRIPTION,  LEVEL8,  LEVEL8_DESCRIPTION,
                LEVEL9,  LEVEL9_DESCRIPTION,  LEVEL10, LEVEL10_DESCRIPTION,
                LEVEL11, LEVEL11_DESCRIPTION, LEAF_NODE, LOAD_DATETIME
            )
            VALUES (
                SRC.MANDT, SRC.CONTROLLING_AREA, SRC.ROOT_SETNAME, SRC.LEVEL_NODE,
                SRC.LEVEL1,  SRC.LEVEL1_DESCRIPTION,  SRC.LEVEL2,  SRC.LEVEL2_DESCRIPTION,
                SRC.LEVEL3,  SRC.LEVEL3_DESCRIPTION,  SRC.LEVEL4,  SRC.LEVEL4_DESCRIPTION,
                SRC.LEVEL5,  SRC.LEVEL5_DESCRIPTION,  SRC.LEVEL6,  SRC.LEVEL6_DESCRIPTION,
                SRC.LEVEL7,  SRC.LEVEL7_DESCRIPTION,  SRC.LEVEL8,  SRC.LEVEL8_DESCRIPTION,
                SRC.LEVEL9,  SRC.LEVEL9_DESCRIPTION,  SRC.LEVEL10, SRC.LEVEL10_DESCRIPTION,
                SRC.LEVEL11, SRC.LEVEL11_DESCRIPTION, SRC.LEAF_NODE, SRC.LOAD_DATETIME
            )

        -- Nodes removed from source get cleaned out of the target
        WHEN NOT MATCHED BY SOURCE THEN DELETE;

        PRINT 'Merge complete. Rows affected: ' + CAST(@@ROWCOUNT AS VARCHAR(20));

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
        THROW;
    END CATCH;

END;
GO


