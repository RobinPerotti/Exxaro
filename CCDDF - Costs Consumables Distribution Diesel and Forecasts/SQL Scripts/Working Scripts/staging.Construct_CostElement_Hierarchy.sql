set ansi_nulls on
go
set quoted_identifier on
go
--exec [staging].[Construct_CostElement_Hierarchy]
create procedure [staging].[Construct_CostElement_Hierarchy]
as
begin
    set nocount on;

    -- ================================================================
    -- STEP 1: Recursive hierarchy traversal
    -- ================================================================
      if object_id(N'tempdb..#LT_HIERARCHY') is not null drop table #LT_HIERARCHY;

      ;with HIERARCHY_CTE as
      (
        -- Anchor: roots that have child groups in SETNODE
            select distinct   MANDT Client,
                              cast(null    as nvarchar(256))   as Parent,
                              cast(SETNAME as nvarchar(256))   as GroupNode,
                              cast(null    as nvarchar(256))   as CostElement,
                              1                                as [Sequence],
                              cast('ISCO'  as nvarchar(10))    as ControllingArea,
                              cast(SETNAME as nvarchar(256))   as RootSetname,
                              cast(SETNAME as nvarchar(4000))  as FullPath
            from              [staging].[SETNODE] (nolock)
            where             SETCLASS    = '0102'
              and             SUBCLASS    = 'ISCO'
        union
        -- Anchor: roots that only appear in SETLEAF
            select distinct   MANDT Client,
                              cast(null    as nvarchar(256)),
                              cast(SETNAME as nvarchar(256)),
                              cast(null    as nvarchar(256)),
                              1,
                              cast('ISCO'  as nvarchar(10)),
                              cast(SETNAME as nvarchar(256)),
                              cast(SETNAME as nvarchar(4000))
            from              [staging].[SETLEAF] (nolock)
            where             SETCLASS    = '0102'
              and             SUBCLASS    = 'ISCO'
            union all
        -- Recursive: walk down through child nodes
            select            child.MANDT Client,
                              cast(child.SETNAME    as nvarchar(256)),
                              cast(child.SUBSETNAME as nvarchar(256)),
                              cast(null             as nvarchar(256)),
                              parent_row.[Sequence] + 1,
                              cast('ISCO'           as nvarchar(10)),
                              parent_row.RootSetname,
                              cast(parent_row.FullPath + '>' + child.SUBSETNAME as nvarchar(4000))
            from              HIERARCHY_CTE as parent_row
            inner join        [staging].[SETNODE] as child
               on             child.MANDT     =    parent_row.Client
              and             child.SETNAME   =    parent_row.GroupNode
            where             child.SETCLASS  =    '0102'
              and             child.SUBCLASS  =    'ISCO'
              and             parent_row.FullPath not like '%>' + child.SUBSETNAME + '%'
      )
      select distinct   Client, Parent, GroupNode, CostElement, [Sequence], ControllingArea, RootSetname
      into              #LT_HIERARCHY
      from              HIERARCHY_CTE
      option            (MAXRECURSION 50);

    -- ================================================================
    -- STEP 2: Resolve cost elements via CSKA
    -- ================================================================
      if object_id(N'tempdb..#LT_CE') is not null drop table #LT_CE;

         select distinct      h.Client,
                              cast(sl.SETNAME as nvarchar(256)) as Parent,
                              cast(null       as nvarchar(256)) as GroupNode,
                              cast(ca.KSTAR   as nvarchar(256)) as CostElement,
                              h.[Sequence] + 1                  as [Sequence],
                              cast('ISCO'     as nvarchar(10))  as ControllingArea,
                              h.RootSetname
         into                 #LT_CE
         from                 #LT_HIERARCHY as h
         inner join           [staging].[SETLEAF] (nolock) as sl
            on                sl.MANDT    =     h.Client
           and                sl.SETNAME  =     h.GroupNode
           and                sl.SETCLASS =     '0102'
           and                sl.SUBCLASS =     'ISCO'
         inner join           [staging].[CSKA] (nolock) ca
            on                ca.MANDT    =     sl.MANDT
           and                ca.KSTAR    >=    sl.VALFROM
           and                ca.KSTAR    <=    sl.VALTO
           and                ca.KTOPL    =     'ISCO';

    -- ================================================================
    -- STEP 3: Combine hierarchy nodes + resolved cost elements
    -- ================================================================
      if object_id(N'tempdb..#CE_ALL') is not null drop table #CE_ALL;

         select               Client, Parent, GroupNode, CostElement, [Sequence], ControllingArea, RootSetname
         into                 #CE_ALL
         from                 #LT_HIERARCHY
         union
         select               Client, Parent, GroupNode, CostElement, [Sequence], ControllingArea, RootSetname
         from                 #LT_CE;

         create clustered index IX_CEALL_Level
             on #CE_ALL ([Sequence], Client, Parent, GroupNode);

    -- ================================================================
    -- STEP 4: Enrich with descriptions
    -- Group nodes  → SETHEADERT
    -- Cost elements → CSKU (English only)
    -- ================================================================
      if object_id(N'tempdb..#CE_ENRICHED') is not null drop table #CE_ENRICHED;

         select               ca.Client,
                              ca.PARENT,
                              ca.[Sequence],
                              ca.ControllingArea,
                              ca.RootSetname,
                              isnull(ca.GroupNode, ca.CostElement)  as LevelNode,
                              isnull(sh.DESCRIPT, ck.LTEXT)         as LevelNode_DESCRIPTION
         into                 #CE_ENRICHED
         from                 #CE_ALL as ca
         left join            [staging].[SETHEADERT] (nolock) sh
            on                sh.MANDT       =  ca.Client
           and                sh.SETNAME     =  isnull(ca.GroupNode, ca.CostElement)
           and                sh.SETCLASS    =  '0102'
           and                sh.SUBCLASS    =  'ISCO'
         left join            [staging].[CSKU] (nolock) ck
            on                ck.MANDT       =  ca.Client
           and                ck.KSTAR       =  ISnull(ca.GroupNode, ca.CostElement)
           and                ck.KTOPL       =  ca.ControllingArea
           and                ck.SPRAS       =  'E';

         create clustered index IX_CEENR_Level
            on #CE_ENRICHED ([Sequence], Client, Parent, LevelNode);

    -- ================================================================
    -- STEP 5: Materialize the full 11-level join once
    -- ================================================================
    IF OBJECT_ID(N'tempdb..#JOINED') IS NOT null DROP TABLE #JOINED;

    SELECT
        lvl1.Client,
        lvl1.ControllingArea,
        lvl1.RootSetname,
        lvl1.LevelNode  [CE_L1],  lvl1.LevelNode_DESCRIPTION [CE_L1_Name],
        lvl2.LevelNode  [CE_L2],  lvl2.LevelNode_DESCRIPTION [CE_L2_Name],
        lvl3.LevelNode  [CE_L3],  lvl3.LevelNode_DESCRIPTION [CE_L3_Name],
        lvl4.LevelNode  [CE_L4],  lvl4.LevelNode_DESCRIPTION [CE_L4_Name],
        lvl5.LevelNode  [CE_L5],  lvl5.LevelNode_DESCRIPTION [CE_L5_Name],
        lvl6.LevelNode  [CE_L6],  lvl6.LevelNode_DESCRIPTION [CE_L6_Name],
        lvl7.LevelNode  [CE_L7],  lvl7.LevelNode_DESCRIPTION [CE_L7_Name],
        lvl8.LevelNode  [CE_L8],  lvl8.LevelNode_DESCRIPTION [CE_L8_Name],
        lvl9.LevelNode  [CE_L9],  lvl9.LevelNode_DESCRIPTION [CE_L9_Name],
        lvl10.LevelNode [CE_L10], lvl10.LevelNode_DESCRIPTION [CE_L10_Name],
        lvl11.LevelNode [CE_L11], lvl11.LevelNode_DESCRIPTION [CE_L11_Name],
        coalesce( lvl11.LevelNode, lvl10.LevelNode, lvl9.LevelNode,
                  lvl8.LevelNode,  lvl7.LevelNode,  lvl6.LevelNode,
                  lvl5.LevelNode,  lvl4.LevelNode,  lvl3.LevelNode,
                  lvl2.LevelNode,  lvl1.LevelNode) as LeafNode,
        case when lvl2.LevelNode  is null                                  then 1 else 0 end as IS_LEAF_AT_1,
        case when lvl2.LevelNode  is not null and lvl3.LevelNode  is null  then 1 else 0 end as IS_LEAF_AT_2,
        case when lvl3.LevelNode  is not null and lvl4.LevelNode  is null  then 1 else 0 end as IS_LEAF_AT_3,
        case when lvl4.LevelNode  is not null and lvl5.LevelNode  is null  then 1 else 0 end as IS_LEAF_AT_4,
        case when lvl5.LevelNode  is not null and lvl6.LevelNode  is null  then 1 else 0 end as IS_LEAF_AT_5,
        case when lvl6.LevelNode  is not null and lvl7.LevelNode  is null  then 1 else 0 end as IS_LEAF_AT_6,
        case when lvl7.LevelNode  is not null and lvl8.LevelNode  is null  then 1 else 0 end as IS_LEAF_AT_7,
        case when lvl8.LevelNode  is not null and lvl9.LevelNode  is null  then 1 else 0 end as IS_LEAF_AT_8,
        case when lvl9.LevelNode  is not null and lvl10.LevelNode is null  then 1 else 0 end as IS_LEAF_AT_9,
        case when lvl10.LevelNode is not null and lvl11.LevelNode is null  then 1 else 0 end as IS_LEAF_AT_10,
        case when lvl11.LevelNode is not null                              then 1 else 0 end as IS_LEAF_AT_11
      into #JOINED
      from      (select * from #CE_ENRICHED where [Sequence] = 1)  lvl1
      left join (select * from #CE_ENRICHED where [Sequence] = 2)  lvl2  on lvl1.Client  = lvl2.Client  and lvl1.LevelNode = lvl2.Parent
      left join (select * from #CE_ENRICHED where [Sequence] = 3)  lvl3  on lvl2.Client  = lvl3.Client  and lvl2.LevelNode = lvl3.Parent
      left join (select * from #CE_ENRICHED where [Sequence] = 4)  lvl4  on lvl3.Client  = lvl4.Client  and lvl3.LevelNode = lvl4.Parent
      left join (select * from #CE_ENRICHED where [Sequence] = 5)  lvl5  on lvl4.Client  = lvl5.Client  and lvl4.LevelNode = lvl5.Parent
      left join (select * from #CE_ENRICHED where [Sequence] = 6)  lvl6  on lvl5.Client  = lvl6.Client  and lvl5.LevelNode = lvl6.Parent
      left join (select * from #CE_ENRICHED where [Sequence] = 7)  lvl7  on lvl6.Client  = lvl7.Client  and lvl6.LevelNode = lvl7.Parent
      left join (select * from #CE_ENRICHED where [Sequence] = 8)  lvl8  on lvl7.Client  = lvl8.Client  and lvl7.LevelNode = lvl8.Parent
      left join (select * from #CE_ENRICHED where [Sequence] = 9)  lvl9  on lvl8.Client  = lvl9.Client  and lvl8.LevelNode = lvl9.Parent
      left join (select * from #CE_ENRICHED where [Sequence] = 10) lvl10 on lvl9.Client  = lvl10.Client and lvl9.LevelNode = lvl10.Parent
      left join (select * from #CE_ENRICHED where [Sequence] = 11) lvl11 on lvl10.Client = lvl11.Client and lvl10.LevelNode= lvl11.Parent;

    -- ================================================================
    -- STEP 6: Flatten + deduplicate into staging
    -- ================================================================
      if object_id(N'tempdb..#FLAT_STAGE') is not null drop table #FLAT_STAGE;

      ;with FLAT_RAW as
      (
        select Client, ControllingArea, RootSetname,
               case  when IS_LEAF_AT_11 = 1 then CE_L11
                     when IS_LEAF_AT_10 = 1 then CE_L10
                     when IS_LEAF_AT_9  = 1 then CE_L9
                     when IS_LEAF_AT_8  = 1 then CE_L8
                     when IS_LEAF_AT_7  = 1 then CE_L7
                     when IS_LEAF_AT_6  = 1 then CE_L6
                     when IS_LEAF_AT_5  = 1 then CE_L5
                     when IS_LEAF_AT_4  = 1 then CE_L4
                     when IS_LEAF_AT_3  = 1 then CE_L3
                     when IS_LEAF_AT_2  = 1 then CE_L2
                     else CE_L1
               end as LevelNode,
            CE_L1,  CE_L1_Name,
            CE_L2,  CE_L2_Name,
            CE_L3,  CE_L3_Name,
            CE_L4,  CE_L4_Name,
            CE_L5,  CE_L5_Name,
            CE_L6,  CE_L6_Name,
            CE_L7,  CE_L7_Name,
            CE_L8,  CE_L8_Name,
            CE_L9,  CE_L9_Name,
            CE_L10, CE_L10_Name,
            CE_L11, CE_L11_Name,
            LeafNode,
            row_number() over (  partition by Client, ControllingArea, RootSetname,
                    case   when IS_LEAF_AT_11 = 1 then CE_L11
                           when IS_LEAF_AT_10 = 1 then CE_L10
                           when IS_LEAF_AT_9  = 1 then CE_L9
                           when IS_LEAF_AT_8  = 1 then CE_L8
                           when IS_LEAF_AT_7  = 1 then CE_L7
                           when IS_LEAF_AT_6  = 1 then CE_L6
                           when IS_LEAF_AT_5  = 1 then CE_L5
                           when IS_LEAF_AT_4  = 1 then CE_L4
                           when IS_LEAF_AT_3  = 1 then CE_L3
                           when IS_LEAF_AT_2  = 1 then CE_L2
                           else CE_L1
                    end
                order by
                   (case when CE_L2  is null then 0 else 1 end +
                    case when CE_L3  is null then 0 else 1 end +
                    case when CE_L4  is null then 0 else 1 end +
                    case when CE_L5  is null then 0 else 1 end +
                    case when CE_L6  is null then 0 else 1 end +
                    case when CE_L7  is null then 0 else 1 end +
                    case when CE_L8  is null then 0 else 1 end +
                    case when CE_L9  is null then 0 else 1 end +
                    case when CE_L10 is null then 0 else 1 end +
                    case when CE_L11 is null then 0 else 1 end) DESC,
                   isnull(CE_L2,'') + isnull(CE_L3,'') + isnull(CE_L4,'') ASC
            ) as RN
         from  #JOINED
         where IS_LEAF_AT_1  = 1 or IS_LEAF_AT_2  = 1 or IS_LEAF_AT_3  = 1 or
               IS_LEAF_AT_4  = 1 or IS_LEAF_AT_5  = 1 or IS_LEAF_AT_6  = 1 or
               IS_LEAF_AT_7  = 1 or IS_LEAF_AT_8  = 1 or IS_LEAF_AT_9  = 1 or
               IS_LEAF_AT_10 = 1 or IS_LEAF_AT_11 = 1
         )
         select   Client, ControllingArea, RootSetname, LevelNode,
                  CE_L1,  CE_L1_Name,  CE_L2,  CE_L2_Name,
                  CE_L3,  CE_L3_Name,  CE_L4,  CE_L4_Name,
                  CE_L5,  CE_L5_Name,  CE_L6,  CE_L6_Name,
                  CE_L7,  CE_L7_Name,  CE_L8,  CE_L8_Name,
                  CE_L9,  CE_L9_Name,  CE_L10, CE_L10_Name,
                  CE_L11, CE_L11_Name, LeafNode,
                  getdate() as LoadDateTime
         into     #FLAT_STAGE
         from     FLAT_RAW
         where    RN = 1;

    -- Safety check before touching the target
      if exists   (
           select       Client, ControllingArea, RootSetname, LevelNode
           from         #FLAT_STAGE
           group by     Client, ControllingArea, RootSetname, LevelNode
           having       count(*) > 1
                  )
      begin
        raiserror(
            'Duplicate LevelNode keys found in staging after deduplication. Check ISCO source data for shared nodes.',
            16, 1
        );
        return;
      end;

    -- ================================================================
    -- STEP 7: Create target table if it does not yet exist
    -- ================================================================
      if object_id('staging.CostElement_Hierarchy', 'U') is null
      begin
            create table   staging.CostElement_Hierarchy    (
                  Client            nvarchar(10)    not null,
                  ControllingArea   nvarchar(10)    not null,
                  RootSetname       nvarchar(256)   not null,
                  LevelNode         nvarchar(256)   not null,
                  CE_L1             nvarchar(20)    null,  CE_L1_Name  nvarchar(255) null,
                  CE_L2             nvarchar(20)    null,  CE_L2_Name  nvarchar(255) null,
                  CE_L3             nvarchar(20)    null,  CE_L3_Name  nvarchar(255) null,
                  CE_L4             nvarchar(20)    null,  CE_L4_Name  nvarchar(255) null,
                  CE_L5             nvarchar(20)    null,  CE_L5_Name  nvarchar(255) null,
                  CE_L6             nvarchar(20)    null,  CE_L6_Name  nvarchar(255) null,
                  CE_L7             nvarchar(20)    null,  CE_L7_Name  nvarchar(255) null,
                  CE_L8             nvarchar(20)    null,  CE_L8_Name  nvarchar(255) null,
                  CE_L9             nvarchar(20)    null,  CE_L9_Name  nvarchar(255) null,
                  CE_L10            nvarchar(20)    null,  CE_L10_Name nvarchar(255) null,
                  CE_L11            nvarchar(20)    null,  CE_L11_Name nvarchar(255) null,
                  LeafNode          nvarchar(20)    null,
                  LoadDateTime     datetime        not null  default getdate(),
                  constraint PK_CEFlat primary key
                      (Client, ControllingArea, RootSetname, LevelNode)
                                                            );

            create index IX_CEFlat_RootSet  on staging.CostElement_Hierarchy (RootSetname);
            create index IX_CEFlat_LeafNode on staging.CostElement_Hierarchy (LeafNode);
            create index IX_CEFlat_CE_L1    on staging.CostElement_Hierarchy (CE_L1);
      end;

    -- ================================================================
    -- STEP 8: Smart MERGE — inserts new, updates changed, deletes removed
    -- No parameter needed. The MERGE always makes the table match source.
    -- ================================================================
      begin try
            begin transaction;

            merge    staging.CostElement_Hierarchy as TGT
            using    #FLAT_STAGE as SRC
               on    TGT.Client          = SRC.Client
              and    TGT.ControllingArea = SRC.ControllingArea
              and    TGT.RootSetname     = SRC.RootSetname
              and    TGT.LevelNode       = SRC.LevelNode

            -- Only update rows where something actually changed
            -- Avoids unnecessary I/O on rows that haven't moved
            when matched and (   isnull(TGT.CE_L1,  '') <> isnull(SRC.CE_L1,  '') or isnull(TGT.CE_L1_Name,  '') <> isnull(SRC.CE_L1_Name,  '') or
                                 isnull(TGT.CE_L2,  '') <> isnull(SRC.CE_L2,  '') or isnull(TGT.CE_L2_Name,  '') <> isnull(SRC.CE_L2_Name,  '') or
                                 isnull(TGT.CE_L3,  '') <> isnull(SRC.CE_L3,  '') or isnull(TGT.CE_L3_Name,  '') <> isnull(SRC.CE_L3_Name,  '') or
                                 isnull(TGT.CE_L4,  '') <> isnull(SRC.CE_L4,  '') or isnull(TGT.CE_L4_Name,  '') <> isnull(SRC.CE_L4_Name,  '') or
                                 isnull(TGT.CE_L5,  '') <> isnull(SRC.CE_L5,  '') or isnull(TGT.CE_L5_Name,  '') <> isnull(SRC.CE_L5_Name,  '') or
                                 isnull(TGT.CE_L6,  '') <> isnull(SRC.CE_L6,  '') or isnull(TGT.CE_L6_Name,  '') <> isnull(SRC.CE_L6_Name,  '') or
                                 isnull(TGT.CE_L7,  '') <> isnull(SRC.CE_L7,  '') or isnull(TGT.CE_L7_Name,  '') <> isnull(SRC.CE_L7_Name,  '') or
                                 isnull(TGT.CE_L8,  '') <> isnull(SRC.CE_L8,  '') or isnull(TGT.CE_L8_Name,  '') <> isnull(SRC.CE_L8_Name,  '') or
                                 isnull(TGT.CE_L9,  '') <> isnull(SRC.CE_L9,  '') or isnull(TGT.CE_L9_Name,  '') <> isnull(SRC.CE_L9_Name,  '') or
                                 isnull(TGT.CE_L10, '') <> isnull(SRC.CE_L10, '') or isnull(TGT.CE_L10_Name, '') <> isnull(SRC.CE_L10_Name, '') or
                                 isnull(TGT.CE_L11, '') <> isnull(SRC.CE_L11, '') or isnull(TGT.CE_L11_Name, '') <> isnull(SRC.CE_L11_Name, '') or
                                 isnull(TGT.LeafNode,'') <> isnull(SRC.LeafNode,'')
            )
            then update set      TGT.CE_L1               = SRC.CE_L1,
                                 TGT.CE_L1_Name          = SRC.CE_L1_Name,
                                 TGT.CE_L2               = SRC.CE_L2,
                                 TGT.CE_L2_Name          = SRC.CE_L2_Name,
                                 TGT.CE_L3               = SRC.CE_L3,
                                 TGT.CE_L3_Name          = SRC.CE_L3_Name,
                                 TGT.CE_L4               = SRC.CE_L4,
                                 TGT.CE_L4_Name          = SRC.CE_L4_Name,
                                 TGT.CE_L5               = SRC.CE_L5,
                                 TGT.CE_L5_Name          = SRC.CE_L5_Name,
                                 TGT.CE_L6               = SRC.CE_L6,
                                 TGT.CE_L6_Name          = SRC.CE_L6_Name,
                                 TGT.CE_L7               = SRC.CE_L7,
                                 TGT.CE_L7_Name          = SRC.CE_L7_Name,
                                 TGT.CE_L8               = SRC.CE_L8,
                                 TGT.CE_L8_Name          = SRC.CE_L8_Name,
                                 TGT.CE_L9               = SRC.CE_L9,
                                 TGT.CE_L9_Name          = SRC.CE_L9_Name,
                                 TGT.CE_L10              = SRC.CE_L10,
                                 TGT.CE_L10_Name         = SRC.CE_L10_Name,
                                 TGT.CE_L11              = SRC.CE_L11,
                                 TGT.CE_L11_Name         = SRC.CE_L11_Name,
                                 TGT.LeafNode            = SRC.LeafNode,
                                 TGT.LoadDateTime       = SRC.LoadDateTime

            -- Net-new nodes that appeared in source
            when not matched by target then
                insert (   Client, ControllingArea, RootSetname, LevelNode,
                           CE_L1,  CE_L1_Name,  CE_L2,  CE_L2_Name,
                           CE_L3,  CE_L3_Name,  CE_L4,  CE_L4_Name,
                           CE_L5,  CE_L5_Name,  CE_L6,  CE_L6_Name,
                           CE_L7,  CE_L7_Name,  CE_L8,  CE_L8_Name,
                           CE_L9,  CE_L9_Name,  CE_L10, CE_L10_Name,
                           CE_L11, CE_L11_Name, LeafNode, LoadDateTime)
                values (   SRC.Client, SRC.ControllingArea, SRC.RootSetname, SRC.LevelNode,
                           SRC.CE_L1,  SRC.CE_L1_Name,  SRC.CE_L2,  SRC.CE_L2_Name,
                           SRC.CE_L3,  SRC.CE_L3_Name,  SRC.CE_L4,  SRC.CE_L4_Name,
                           SRC.CE_L5,  SRC.CE_L5_Name,  SRC.CE_L6,  SRC.CE_L6_Name,
                           SRC.CE_L7,  SRC.CE_L7_Name,  SRC.CE_L8,  SRC.CE_L8_Name,
                           SRC.CE_L9,  SRC.CE_L9_Name,  SRC.CE_L10, SRC.CE_L10_Name,
                           SRC.CE_L11, SRC.CE_L11_Name, SRC.LeafNode, SRC.LoadDateTime)

            -- Nodes removed from source get cleaned out of the target
            when not matched by source then delete;

            print 'Merge complete. Rows affected: ' + cast(@@rowcount as nvarchar(20));

            commit transaction;
    end try
    begin catch
        if @@trancount > 0 rollback transaction;
        throw;
    end catch;

end;
