DECLARE   @SetName         nvarchar(256) = null,   -- NULL = all roots; else one
  @SetClass        nvarchar(10)  = '0101',
  @SubClass        nvarchar(10)  = 'IM01',
  @ControllingArea nvarchar(10)  = 'IM01'

            /* ---------- ROOTS (explicit schema + trimmed) ---------- */
           if object_id('tempdb..#roots') is not null drop table #roots;
           create table #roots   (
                  MANDT          nvarchar(10)  not null,
                  GROUPNODE      nvarchar(256) not null
                                 );

                                insert into #roots
                                (MANDT, GROUPNODE)
                                select distinct cast(n.MANDT as nvarchar(10)) collate Latin1_General_CI_AI,
                                                rtrim(ltrim(cast(n.SETNAME as nvarchar(256)))) collate Latin1_General_CI_AI
                                from            [staging].[SETNODE] n
                                where           n.SETCLASS     =  @SetClass 
                                  and           n.SUBCLASS     =  @SubClass
                                  and           (@SetName      is null 
                                                 or n.SETNAME  =  @SetName);

                                insert into #roots
                                (MANDT, GROUPNODE)
                                select distinct cast(l.MANDT as nvarchar(10)) collate Latin1_General_CI_AI,
                                                rtrim(ltrim(cast(l.SETNAME as nvarchar(256)))) collate Latin1_General_CI_AI
                                from            [staging].[SETLEAF] (nolock) l
                                where           l.SETCLASS     =  @SetClass 
                                  and           l.SUBCLASS     =  @SubClass
                                  and           (@SetName      is null 
                                                or l.SETNAME   = @SetName)
                                  and           not exists        (select  1 
                                                                  from     #roots r
                                                                  where    r.MANDT collate Latin1_General_CI_AI     =  cast(l.MANDT as nvarchar(10)) collate Latin1_General_CI_AI
                                                                  and      r.GROUPNODE collate Latin1_General_CI_AI =  rtrim(ltrim(cast(l.SETNAME as nvarchar(256)))) collate Latin1_General_CI_AI
                                                                  );

  --CREATE UNIQUE CLUSTERED INDEX CX_roots ON #roots (MANDT, GROUP_NODE);

        /* ---------- EDGES (explicit schema + trimmed) ---------- */
        if object_id('tempdb..#edges') is not null drop table #edges;
        create table #edges   (
               MANDT          nvarchar(10)  not null,
               PARENT         nvarchar(256) not null,
               CHILD          nvarchar(256) not null
                              );

                             insert into #edges
                             (MANDT, PARENT, CHILD)
                             select distinct cast(e.MANDT as nvarchar(10))  collate Latin1_General_CI_AI,
                                             rtrim(ltrim(cast(e.SETNAME    as nvarchar(256)))) collate Latin1_General_CI_AI,
                                             rtrim(ltrim(cast(e.SUBSETNAME as nvarchar(256)))) collate Latin1_General_CI_AI
                             from            [staging].[SETNODE] (nolock) e
                             where           e.SETCLASS  =  @SetClass 
                               and           e.SUBCLASS  =  @SubClass;

  --CREATE UNIQUE CLUSTERED INDEX CX_edges ON #edges (MANDT, PARENT, CHILD);

        /* ---------- HIERARCHY via recursive CTE (types aligned) ---------- */
        ;with H as (
          -- anchor
                      select  r.MANDT,
                              PARENT      =     cast(null as nvarchar(256)) collate Latin1_General_CI_AI,
                              GROUPNODE   =     r.GROUPNODE,
                              [LEVEL]     =     cast(1 as int)
                      from    #roots r
                      union all
                      -- recursive
                      select  h.MANDT,
                              PARENT      =     cast(e.PARENT as nvarchar(256)) collate Latin1_General_CI_AI,
                              GROUPNODE   =     cast(e.CHILD  as nvarchar(256)) collate Latin1_General_CI_AI,
                              [LEVEL]     =     h.[LEVEL] + 1
                      from    H
                      join    #edges e
                        on    e.MANDT collate Latin1_General_CI_AI     =     h.MANDT collate Latin1_General_CI_AI
                       and    e.PARENT collate Latin1_General_CI_AI    =     h.GROUPNODE collate Latin1_General_CI_AI
        )
                     select   h.MANDT, h.PARENT, h.GROUPNODE, h.[LEVEL]
                     into     #hier
                     from     H
                     option   (maxrecursion 32767);

  --CREATE UNIQUE CLUSTERED INDEX CX_hier ON #hier (MANDT, GROUP_NODE, [LEVEL]);

        /* ---------- LEAF RULES (group -> CC specs) ---------- */
        if object_id('tempdb..#leaf_rules') is not null drop table #leaf_rules;
        create table #leaf_rules (
                  MANDT          nvarchar(10)  not null,
                  GROUPNODE      nvarchar(256) not null,
                  VALOPTION      nvarchar(10)  null,
                  VALFROM        nvarchar(40)  null,
                  VALTO          nvarchar(40)  null
                                 );

                                insert into #leaf_rules
                                (MANDT, GROUPNODE, VALOPTION, VALFROM, VALTO)
                                select distinct    cast(l.MANDT as nvarchar(10)),
                                                   rtrim(ltrim(cast(l.SETNAME as nvarchar(256)))),
                                                   cast(l.VALOPTION as nvarchar(10)),
                                                   cast(l.VALFROM   as nvarchar(40)),
                                                   cast(l.VALTO     as nvarchar(40))
                                from               [staging].[SETLEAF] (nolock) l
                                join               #hier h
                                  on               h.MANDT     = cast(l.MANDT as nvarchar(10))
                                 and               h.GROUPNODE = rtrim(ltrim(cast(l.SETNAME as nvarchar(256))))
                                where              l.SETCLASS  = @SetClass 
                                  and              l.SUBCLASS = @SubClass;

  --CREATE NONCLUSTERED INDEX IX_leaf_rules ON #leaf_rules (MANDT, GROUP_NODE) INCLUDE (VALOPTION, VALFROM, VALTO);

        /* ---------- CSKS PREFILTER (bring BUKRS) ---------- */
        if object_id('tempdb..#c') is not null drop table #c;
        create table #c       (
               MANDT          nvarchar(10)  not null,
               KOKRS          nvarchar(10)  not null,
               BUKRS          nvarchar(10)  not null,
               KOSTL          nvarchar(40)  not null
                              );

                             insert into #c
                             (MANDT, KOKRS, BUKRS, KOSTL)
                             select          cast(c.MANDT as nvarchar(10)),
                                             cast(c.KOKRS as nvarchar(10)),
                                             cast(c.BUKRS as nvarchar(10)),
                                             cast(c.KOSTL as nvarchar(40))
                             from            [staging].[CSKS] (nolock) c
                             where           c.KOKRS = @ControllingArea;

  --CREATE NONCLUSTERED INDEX IX_c ON #c (MANDT, KOSTL) INCLUDE (BUKRS);

        /* ---------- EXPAND LEAVES: EQ (single values) ---------- */
        if object_id('tempdb..#cc_eq') is not null drop table #cc_eq;
        create table #cc_eq   (
               MANDT          nvarchar(10)  not null,
               PARENT         nvarchar(256) not null,
               GROUPNODE      nvarchar(256) not null,
               COSTCENTRE     nvarchar(40)  not null,
               BUKRS          nvarchar(10)  null
                              );

                             insert into #cc_eq
                             (MANDT, PARENT, GROUPNODE, COSTCENTRE, BUKRS)
                             select       lr.MANDT,
                                          lr.GROUPNODE,
                                          lr.GROUPNODE,
                                          cast(lr.VALFROM as nvarchar(40)),
                                          c.BUKRS
                             from         #leaf_rules lr
                             left join    #c c
                                on        c.MANDT        =     lr.MANDT
                               and        c.KOSTL        =     lr.VALFROM
                             where        lr.VALOPTION   =     'EQ' 
                               and        lr.VALFROM     is not null;

        /* ---------- EXPAND LEAVES: ranges (join to CSKS) ---------- */
        if object_id('tempdb..#cc_rg') is not null drop table #cc_rg;
        create table #cc_rg   (
               MANDT          nvarchar(10)  not null,
               PARENT         nvarchar(256) not null,
               GROUPNODE      nvarchar(256) not null,
               COSTCENTRE     nvarchar(40)  not null,
               BUKRS          nvarchar(10)  not null
                              );

                             insert into #cc_rg
                             (MANDT, PARENT, GROUPNODE, COSTCENTRE, BUKRS)
                             select       lr.MANDT,
                                          lr.GROUPNODE,
                                          lr.GROUPNODE,
                                          c.KOSTL,
                                          c.BUKRS
                             from         #leaf_rules lr
                             join         #c c
                                on        c.MANDT        =     lr.MANDT
                               and        c.KOSTL        >=    lr.VALFROM
                               and        c.KOSTL        <=    lr.VALTO
                             where        lr.VALOPTION   in    ('BT','GE','LE','NB','NE','BTI','BTO')
                                or        (lr.VALOPTION        is null 
                                          and lr.VALFROM       is not null 
                                          and lr.VALTO         is not null);

  --CREATE NONCLUSTERED INDEX IX_cc_rg ON #cc_rg (MANDT, GROUP_NODE, COST_CENTER) INCLUDE (BUKRS);

        /* ---------- FINAL UNION (groups + cost-center leaves with BUKRS) ---------- */
        if object_id('tempdb..#out') is not null drop table #out;
        create table #out        (
               MANDT             nvarchar(10),
               BUKRS             nvarchar(10)   null,
               Parent            nvarchar(256),
               GROUPNODE         nvarchar(256),
               COSTCENTRE        nvarchar(40)   null,
               [LEVEL]           int            null,
               CONTROLLINGAREA   nvarchar(10)
                                 );

                                insert into #out
                                (MANDT, BUKRS, Parent, GROUPNODE, COSTCENTRE, [LEVEL], CONTROLLINGAREA)
                                select    h.MANDT,
                                          null       as BUKRS,
                                          h.PARENT,
                                          h.GROUPNODE,
                                          null       as COSTCENTRE,
                                          h.[LEVEL],
                                          @ControllingArea
                                from      #hier h;

                                insert into #out(MANDT, BUKRS, Parent, GROUPNODE, COSTCENTRE, [LEVEL], CONTROLLINGAREA)
                                select    e.MANDT,
                                          e.BUKRS,
                                          e.PARENT,
                                          e.GROUPNODE,
                                          e.COSTCENTRE,
                                          null        as [LEVEL],
                                          @ControllingArea
                                from      #cc_eq e;

                                insert into #out
                                (MANDT, BUKRS, Parent, GROUPNODE, COSTCENTRE, [LEVEL], CONTROLLINGAREA)
                                select    r.MANDT,
                                          r.BUKRS,
                                          r.PARENT,
                                          r.GROUPNODE,
                                          r.COSTCENTRE,
                                          null        as [LEVEL],
                                          @ControllingArea
                                from      #cc_rg r;

        /* ---------- RESULT ---------- */
        insert into [staging].[CostCentre_Levels]
        (Mandt, CompanyCode, BusinessUnitCode, Parent, GroupNode, CostCentre, [Level], ControllingArea, LoadDate)
        select distinct MANDT, BUKRS, Parent, GROUPNODE, COSTCENTRE, [LEVEL], CONTROLLINGAREA
        from            #out
        where           GROUPNODE is not null or COSTCENTRE is not null
        order by        CONTROLLINGAREA, GROUPNODE, [LEVEL] desc, COSTCENTRE;



