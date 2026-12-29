/****** Object:  StoredProcedure [dbo].[usp_CostCenter_All]    Script Date: 2026/05/28 9:32:34 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

ALTER   PROCEDURE [dbo].[usp_CostCenter_All]
  @SetName         varchar(256) = NULL,   -- NULL = all roots; else one
  @SetClass        varchar(10)  = '0101',
  @SubClass        varchar(10)  = 'IM01',
  @ControllingArea varchar(10)  = 'IM01'
AS
BEGIN
  SET NOCOUNT ON;

  /* ---------- ROOTS (explicit schema + trimmed) ---------- */
  IF OBJECT_ID('tempdb..#roots') IS NOT NULL DROP TABLE #roots;
  CREATE TABLE #roots(
      MANDT       varchar(10)  NOT NULL,
      GROUP_NODE  varchar(256) NOT NULL
  );

  INSERT INTO #roots(MANDT, GROUP_NODE)
  SELECT DISTINCT
         CAST(n.MANDT AS varchar(10)),
         RTRIM(LTRIM(CAST(n.SETNAME AS varchar(256))))
  FROM SETNODE n
  WHERE n.SETCLASS = @SetClass AND n.SUBCLASS = @SubClass
    AND (@SetName IS NULL OR n.SETNAME = @SetName);

  INSERT INTO #roots(MANDT, GROUP_NODE)
  SELECT DISTINCT
         CAST(l.MANDT AS varchar(10)),
         RTRIM(LTRIM(CAST(l.SETNAME AS varchar(256))))
  FROM SETLEAF l
  WHERE l.SETCLASS = @SetClass AND l.SUBCLASS = @SubClass
    AND (@SetName IS NULL OR l.SETNAME = @SetName)
    AND NOT EXISTS (
      SELECT 1 FROM #roots r
      WHERE r.MANDT = CAST(l.MANDT AS varchar(10))
        AND r.GROUP_NODE = RTRIM(LTRIM(CAST(l.SETNAME AS varchar(256))))
    );

  --CREATE UNIQUE CLUSTERED INDEX CX_roots ON #roots (MANDT, GROUP_NODE);

  /* ---------- EDGES (explicit schema + trimmed) ---------- */
  IF OBJECT_ID('tempdb..#edges') IS NOT NULL DROP TABLE #edges;
  CREATE TABLE #edges(
      MANDT   varchar(10)  NOT NULL,
      PARENT  varchar(256) NOT NULL,
      CHILD   varchar(256) NOT NULL
  );

  INSERT INTO #edges(MANDT, PARENT, CHILD)
  SELECT DISTINCT
         CAST(e.MANDT AS varchar(10)),
         RTRIM(LTRIM(CAST(e.SETNAME    AS varchar(256)))),
         RTRIM(LTRIM(CAST(e.SUBSETNAME AS varchar(256))))
  FROM SETNODE e
  WHERE e.SETCLASS = @SetClass AND e.SUBCLASS = @SubClass;

  --CREATE UNIQUE CLUSTERED INDEX CX_edges ON #edges (MANDT, PARENT, CHILD);

  /* ---------- HIERARCHY via recursive CTE (types aligned) ---------- */
  ;WITH H AS (
    -- anchor
    SELECT
      r.MANDT,
      PARENT      = CAST(NULL AS varchar(256)),
      GROUP_NODE  = r.GROUP_NODE,
      [LEVEL]     = CAST(1 AS int)
    FROM #roots r
    UNION ALL
    -- recursive
    SELECT
      h.MANDT,
      PARENT      = CAST(e.PARENT AS varchar(256)),
      GROUP_NODE  = CAST(e.CHILD  AS varchar(256)),
      [LEVEL]     = h.[LEVEL] + 1
    FROM H
    JOIN #edges e
      ON e.MANDT = h.MANDT
     AND e.PARENT = h.GROUP_NODE
  )
  SELECT h.MANDT, h.PARENT, h.GROUP_NODE, h.[LEVEL]
  INTO #hier
  FROM H
  OPTION (MAXRECURSION 32767);

  --CREATE UNIQUE CLUSTERED INDEX CX_hier ON #hier (MANDT, GROUP_NODE, [LEVEL]);

  /* ---------- LEAF RULES (group -> CC specs) ---------- */
  IF OBJECT_ID('tempdb..#leaf_rules') IS NOT NULL DROP TABLE #leaf_rules;
  CREATE TABLE #leaf_rules(
      MANDT      varchar(10)  NOT NULL,
      GROUP_NODE varchar(256) NOT NULL,
      VALOPTION  varchar(10)  NULL,
      VALFROM    varchar(40)  NULL,
      VALTO      varchar(40)  NULL
  );

  INSERT INTO #leaf_rules(MANDT, GROUP_NODE, VALOPTION, VALFROM, VALTO)
  SELECT DISTINCT
         CAST(l.MANDT AS varchar(10)),
         RTRIM(LTRIM(CAST(l.SETNAME AS varchar(256)))),
         CAST(l.VALOPTION AS varchar(10)),
         CAST(l.VALFROM   AS varchar(40)),
         CAST(l.VALTO     AS varchar(40))
  FROM SETLEAF l
  JOIN #hier h
    ON h.MANDT = CAST(l.MANDT AS varchar(10))
   AND h.GROUP_NODE = RTRIM(LTRIM(CAST(l.SETNAME AS varchar(256))))
  WHERE l.SETCLASS = @SetClass AND l.SUBCLASS = @SubClass;

  --CREATE NONCLUSTERED INDEX IX_leaf_rules ON #leaf_rules (MANDT, GROUP_NODE) INCLUDE (VALOPTION, VALFROM, VALTO);

  /* ---------- CSKS PREFILTER (bring BUKRS) ---------- */
  IF OBJECT_ID('tempdb..#c') IS NOT NULL DROP TABLE #c;
  CREATE TABLE #c(
      MANDT varchar(10)  NOT NULL,
      KOKRS varchar(10)  NOT NULL,
      BUKRS varchar(10)  NOT NULL,
      KOSTL varchar(40)  NOT NULL
  );

  INSERT INTO #c(MANDT, KOKRS, BUKRS, KOSTL)
  SELECT CAST(c.MANDT AS varchar(10)),
         CAST(c.KOKRS AS varchar(10)),
         CAST(c.BUKRS AS varchar(10)),
         CAST(c.KOSTL AS varchar(40))
  FROM CSKS c
  WHERE c.KOKRS = @ControllingArea;

  --CREATE NONCLUSTERED INDEX IX_c ON #c (MANDT, KOSTL) INCLUDE (BUKRS);

  /* ---------- EXPAND LEAVES: EQ (single values) ---------- */
  IF OBJECT_ID('tempdb..#cc_eq') IS NOT NULL DROP TABLE #cc_eq;
  CREATE TABLE #cc_eq(
      MANDT       varchar(10)  NOT NULL,
      PARENT      varchar(256) NOT NULL,
      GROUP_NODE  varchar(256) NOT NULL,
      COST_CENTER varchar(40)  NOT NULL,
      BUKRS       varchar(10)  NULL
  );

  INSERT INTO #cc_eq(MANDT, PARENT, GROUP_NODE, COST_CENTER, BUKRS)
  SELECT lr.MANDT,
         lr.GROUP_NODE,
         lr.GROUP_NODE,
         CAST(lr.VALFROM AS varchar(40)),
         c.BUKRS
  FROM #leaf_rules lr
  LEFT JOIN #c c
    ON c.MANDT = lr.MANDT
   AND c.KOSTL = lr.VALFROM
  WHERE lr.VALOPTION = 'EQ' AND lr.VALFROM IS NOT NULL;

  /* ---------- EXPAND LEAVES: ranges (join to CSKS) ---------- */
  IF OBJECT_ID('tempdb..#cc_rg') IS NOT NULL DROP TABLE #cc_rg;
  CREATE TABLE #cc_rg(
      MANDT       varchar(10)  NOT NULL,
      PARENT      varchar(256) NOT NULL,
      GROUP_NODE  varchar(256) NOT NULL,
      COST_CENTER varchar(40)  NOT NULL,
      BUKRS       varchar(10)  NOT NULL
  );

  INSERT INTO #cc_rg(MANDT, PARENT, GROUP_NODE, COST_CENTER, BUKRS)
  SELECT lr.MANDT,
         lr.GROUP_NODE,
         lr.GROUP_NODE,
         c.KOSTL,
         c.BUKRS
  FROM #leaf_rules lr
  JOIN #c c
    ON c.MANDT = lr.MANDT
   AND c.KOSTL >= lr.VALFROM
   AND c.KOSTL <= lr.VALTO
  WHERE lr.VALOPTION IN ('BT','GE','LE','NB','NE','BTI','BTO')
     OR (lr.VALOPTION IS NULL AND lr.VALFROM IS NOT NULL AND lr.VALTO IS NOT NULL);

  --CREATE NONCLUSTERED INDEX IX_cc_rg ON #cc_rg (MANDT, GROUP_NODE, COST_CENTER) INCLUDE (BUKRS);

  /* ---------- FINAL UNION (groups + cost-center leaves with BUKRS) ---------- */
  IF OBJECT_ID('tempdb..#out') IS NOT NULL DROP TABLE #out;
  CREATE TABLE #out(
      MANDT            varchar(10),
      BUKRS            varchar(10) NULL,
      Parent           varchar(256),
      GROUP_NODE       varchar(256),
      COST_CENTER      varchar(40) NULL,
      [LEVEL]          int NULL,
      CONTROLLING_AREA varchar(10)
  );

  INSERT INTO #out(MANDT, BUKRS, Parent, GROUP_NODE, COST_CENTER, [LEVEL], CONTROLLING_AREA)
  SELECT
      h.MANDT,
      NULL       AS BUKRS,
      h.PARENT,
      h.GROUP_NODE,
      NULL       AS COST_CENTER,
      h.[LEVEL],
      @ControllingArea
  FROM #hier h;

  INSERT INTO #out(MANDT, BUKRS, Parent, GROUP_NODE, COST_CENTER, [LEVEL], CONTROLLING_AREA)
  SELECT
      e.MANDT,
      e.BUKRS,
      e.PARENT,
      e.GROUP_NODE,
      e.COST_CENTER,
      NULL        AS [LEVEL],
      @ControllingArea
  FROM #cc_eq e;

  INSERT INTO #out(MANDT, BUKRS, Parent, GROUP_NODE, COST_CENTER, [LEVEL], CONTROLLING_AREA)
  SELECT
      r.MANDT,
      r.BUKRS,
      r.PARENT,
      r.GROUP_NODE,
      r.COST_CENTER,
      NULL        AS [LEVEL],
      @ControllingArea
  FROM #cc_rg r;

  /* ---------- RESULT ---------- */
  SELECT distinct MANDT, BUKRS, Parent, GROUP_NODE, COST_CENTER, [LEVEL], CONTROLLING_AREA
  FROM #out
  WHERE GROUP_NODE IS NOT NULL OR COST_CENTER IS NOT NULL
  ORDER BY CONTROLLING_AREA, GROUP_NODE, [LEVEL] DESC, COST_CENTER;

END
