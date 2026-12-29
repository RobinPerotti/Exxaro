SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

create procedure [staging].[Construct_CostCentre_Hierarchy]
as
begin
    set nocount on;
    -- exec [staging].[Construct_CostCentre_Hierarchy]
    -- ================================================================
    -- STEP 1: Recursive hierarchy traversal
    -- Fixed to BC01, GG01, EMC1, LP01 under SETCLASS 0101 / IM01
    -- ================================================================
      if object_id(N'tempdb..#LT_HIERARCHY') is not null drop table #LT_HIERARCHY;

      ;with HIERARCHY_CTE as
      (
         -- Anchor: roots that have child groups in SETNODE
         select distinct    MANDT Client,
                            cast(null    as nvarchar(256))   as Parent,
                            cast(SETNAME as nvarchar(256))   as GroupNode,
                            cast(null    as nvarchar(256))   as CostCentre,
                            1                                as [Sequence],
                            cast('IM01'  as nvarchar(10))    as ControllingArea,
                            cast(SETNAME as nvarchar(10))    as RootSetname,
                            cast(SETNAME as nvarchar(4000))  as FullPath
         from               [staging].[SETNODE] (nolock)
         where              SETCLASS    = '0101'
           and              SUBCLASS    = 'IM01'
           and              SETNAME     IN ('BC01','GG01','EMC1','LP01')
         union
         -- Anchor: roots that only appear in SETLEAF (no child groups)
         select distinct    MANDT Client,
                            cast(null    as nvarchar(256)),
                            cast(SETNAME as nvarchar(256)),
                            cast(null    as nvarchar(256)),
                            1,
                            cast('IM01'  as nvarchar(10)),
                            cast(SETNAME as nvarchar(10)),
                            cast(SETNAME as nvarchar(4000))
         from               [staging].[SETLEAF] (nolock)
         where              SETCLASS    =  '0101'
           and              SUBCLASS    =  'IM01'
           and              SETNAME     in ('BC01','GG01','EMC1','LP01')
         union all
         -- Recursive: walk down through child nodes
         select            child.MANDT Client,
                           cast(child.SETNAME    as nvarchar(256)),
                           cast(child.SUBSETNAME as nvarchar(256)),
                           cast(null             as nvarchar(256)),
                           parent_row.[Sequence] + 1,
                           cast('IM01'           as nvarchar(10)),
                           parent_row.RootSetname,
                           cast(parent_row.[FullPath] + '>' + child.SUBSETNAME as nvarchar(4000))
         from              HIERARCHY_CTE as parent_row
         inner join        [staging].[SETNODE] (nolock) child
            on             child.MANDT       =     parent_row.Client
           and             child.SETNAME     =     parent_row.GroupNode
         where             child.SETCLASS    =     '0101'
           and             child.SUBCLASS    =     'IM01'
           and             parent_row.[FullPath] not like '%>' + child.SUBSETNAME + '%'
    )
    select distinct        Client, Parent, GroupNode, CostCentre,
                           [Sequence], ControllingArea, RootSetname
    into                   #LT_HIERARCHY
    from                   HIERARCHY_CTE
    option                 (MAXRECURSION 50);

    -- ================================================================
    -- STEP 2: Resolve cost centers via CSKS
    -- Single join covers both point values and ranges
    -- ================================================================
         if object_id(N'tempdb..#LT_CC') is not null drop table #LT_CC;

         select distinct   h.Client,
                           cast(sl.SETNAME as nvarchar(256)) Parent,
                           cast(null       as nvarchar(256)) GroupNode,
                           cast(cs.KOSTL   as nvarchar(256)) CostCentre,
                           h.[Sequence] + 1                  [Sequence],
                           cast('IM01'     as nvarchar(10))  ControllingArea,
                           h.RootSetname
         into              #LT_CC
         from              #LT_HIERARCHY as h
         inner join        [staging].[SETLEAF] (nolock) sl
            on             sl.MANDT       =     h.Client
           and             sl.SETNAME     =     h.GroupNode
           and             sl.SETCLASS    =     '0101'
           and             sl.SUBCLASS    =     'IM01'
         inner join        [staging].[CSKS] (nolock) cs
            on             cs.MANDT       =     sl.MANDT
           and             cs.KOSTL       >=    sl.VALFROM
           and             cs.KOSTL       <=    sl.VALTO
           and             cs.KOKRS       =     'IM01';

    -- ================================================================
    -- STEP 3: Combine hierarchy nodes + resolved cost centers
    -- ================================================================
      if object_id(N'tempdb..#CC_ALL') is not null drop table #CC_ALL;

      select               Client, Parent, GroupNode, CostCentre,
                           [Sequence], ControllingArea, RootSetname
      into                 #CC_ALL
      from                 #LT_HIERARCHY
      union
      select               Client, Parent, GroupNode, CostCentre,
                           [Sequence], ControllingArea, RootSetname
      from                 #LT_CC;

      create clustered index IX_CCALL_Level
         on                #CC_ALL ([Sequence], Client, Parent, GroupNode);

    -- ================================================================
    -- STEP 4: Enrich with descriptions
    -- Group nodes  → SETHEADERT
    -- Cost centers → CSKT
    -- ================================================================
      if object_id(N'tempdb..#CC_ENRICHED') is not null drop table #CC_ENRICHED;

      select               ca.Client,
                           ca.Parent,
                           ca.[Sequence],
                           ca.ControllingArea,
                           ca.RootSetname,
                           isnull(ca.GroupNode, ca.CostCentre) as LevelNode,
                           isnull(sh.DESCRIPT, ck.LTEXT)         as LevelNode_Name
      into                 #CC_ENRICHED
      from                 #CC_ALL as ca
      left join            [staging].[SETHEADERT] (nolock) sh
         on                sh.MANDT       =     ca.Client
        and                sh.SETNAME     =     isnull(ca.GroupNode, ca.CostCentre)
        and                (ca.[Sequence] !=    1 or sh.SETCLASS = '0101')
      left join            [staging].[CSKT] (nolock) ck
         on                ck.KOSTL       =     isnull(ca.GroupNode, ca.CostCentre)
        and                ck.KOKRS       =     ca.ControllingArea
        and                ck.MANDT       =     ca.Client;

      create clustered index IX_CCENR_Level
         on                #CC_ENRICHED ([Sequence], Client, PARENT, LevelNode);

    -- ================================================================
    -- STEP 5: Materialize the full 11-level join once
    -- ================================================================
      if object_id(N'tempdb..#JOINED') is not null drop table #JOINED;

      select               lvl1.Client,
                           lvl1.ControllingArea,
                           lvl1.RootSetname,
                           lvl1.LevelNode  [CC_L1],   lvl1.LevelNode_Name [CC_L1_Name],
                           lvl2.LevelNode  [CC_L2],   lvl2.LevelNode_Name [CC_L2_Name],
                           lvl3.LevelNode  [CC_L3],   lvl3.LevelNode_Name [CC_L3_Name],
                           lvl4.LevelNode  [CC_L4],   lvl4.LevelNode_Name [CC_L4_Name],
                           lvl5.LevelNode  [CC_L5],   lvl5.LevelNode_Name [CC_L5_Name],
                           lvl6.LevelNode  [CC_L6],   lvl6.LevelNode_Name [CC_L6_Name],
                           lvl7.LevelNode  [CC_L7],   lvl7.LevelNode_Name [CC_L7_Name],
                           lvl8.LevelNode  [CC_L8],   lvl8.LevelNode_Name [CC_L8_Name],
                           lvl9.LevelNode  [CC_L9],   lvl9.LevelNode_Name [CC_L9_Name],
                           lvl10.LevelNode [CC_L10], lvl10.LevelNode_Name [CC_L10_Name],
                           lvl11.LevelNode [CC_L11], lvl11.LevelNode_Name [CC_L11_Name],
                           coalesce(   lvl11.LevelNode, lvl10.LevelNode, lvl9.LevelNode,
                                       lvl8.LevelNode,  lvl7.LevelNode,  lvl6.LevelNode,
                                       lvl5.LevelNode,  lvl4.LevelNode,  lvl3.LevelNode,
                                       lvl2.LevelNode,  lvl1.LevelNode) as LeafNode,
                           case when lvl2.LevelNode  is null                                 then 1 else 0 end as IS_LEAF_AT_1,
                           case when lvl2.LevelNode  is not null and lvl3.LevelNode  is null then 1 else 0 end as IS_LEAF_AT_2,
                           case when lvl3.LevelNode  is not null and lvl4.LevelNode  is null then 1 else 0 end as IS_LEAF_AT_3,
                           case when lvl4.LevelNode  is not null and lvl5.LevelNode  is null then 1 else 0 end as IS_LEAF_AT_4,
                           case when lvl5.LevelNode  is not null and lvl6.LevelNode  is null then 1 else 0 end as IS_LEAF_AT_5,
                           case when lvl6.LevelNode  is not null and lvl7.LevelNode  is null then 1 else 0 end as IS_LEAF_AT_6,
                           case when lvl7.LevelNode  is not null and lvl8.LevelNode  is null then 1 else 0 end as IS_LEAF_AT_7,
                           case when lvl8.LevelNode  is not null and lvl9.LevelNode  is null then 1 else 0 end as IS_LEAF_AT_8,
                           case when lvl9.LevelNode  is not null and lvl10.LevelNode is null then 1 else 0 end as IS_LEAF_AT_9,
                           case when lvl10.LevelNode is not null and lvl11.LevelNode is null then 1 else 0 end as IS_LEAF_AT_10,
                           case when lvl11.LevelNode is not null                             then 1 else 0 end as IS_LEAF_AT_11
      into                 #JOINED
      from                 (select * from #CC_ENRICHED where [Sequence] = 1)  lvl1
      left join            (select * from #CC_ENRICHED where [Sequence] = 2)  lvl2  on lvl1.Client  = lvl2.Client  and lvl1.LevelNode = lvl2.Parent
      left join            (select * from #CC_ENRICHED where [Sequence] = 3)  lvl3  on lvl2.Client  = lvl3.Client  and lvl2.LevelNode = lvl3.Parent
      left join            (select * from #CC_ENRICHED where [Sequence] = 4)  lvl4  on lvl3.Client  = lvl4.Client  and lvl3.LevelNode = lvl4.Parent
      left join            (select * from #CC_ENRICHED where [Sequence] = 5)  lvl5  on lvl4.Client  = lvl5.Client  and lvl4.LevelNode = lvl5.Parent
      left join            (select * from #CC_ENRICHED where [Sequence] = 6)  lvl6  on lvl5.Client  = lvl6.Client  and lvl5.LevelNode = lvl6.Parent
      left join            (select * from #CC_ENRICHED where [Sequence] = 7)  lvl7  on lvl6.Client  = lvl7.Client  and lvl6.LevelNode = lvl7.Parent
      left join            (select * from #CC_ENRICHED where [Sequence] = 8)  lvl8  on lvl7.Client  = lvl8.Client  and lvl7.LevelNode = lvl8.Parent
      left join            (select * from #CC_ENRICHED where [Sequence] = 9)  lvl9  on lvl8.Client  = lvl9.Client  and lvl8.LevelNode = lvl9.Parent
      left join            (select * from #CC_ENRICHED where [Sequence] = 10) lvl10 on lvl9.Client  = lvl10.Client and lvl9.LevelNode = lvl10.Parent
      left join            (select * from #CC_ENRICHED where [Sequence] = 11) lvl11 on lvl10.Client = lvl11.Client and lvl10.LevelNode= lvl11.Parent;

    -- ================================================================
    -- STEP 6: Flatten + deduplicate into staging
    -- ================================================================
      if object_id(N'tempdb..#FLAT_STAGE') is not null drop table #FLAT_STAGE;

      ;with FLAT_RAW as
      (
      select               Client, ControllingArea, RootSetname,
                           case  when IS_LEAF_AT_11 = 1 then CC_L11
                                 when IS_LEAF_AT_10 = 1 then CC_L10
                                 when IS_LEAF_AT_9  = 1 then CC_L9
                                 when IS_LEAF_AT_8  = 1 then CC_L8
                                 when IS_LEAF_AT_7  = 1 then CC_L7
                                 when IS_LEAF_AT_6  = 1 then CC_L6
                                 when IS_LEAF_AT_5  = 1 then CC_L5
                                 when IS_LEAF_AT_4  = 1 then CC_L4
                                 when IS_LEAF_AT_3  = 1 then CC_L3
                                 when IS_LEAF_AT_2  = 1 then CC_L2
                                 else CC_L1
                           end as LevelNode,
                           CC_L1,  CC_L1_Name,
                           CC_L2,  CC_L2_Name,
                           CC_L3,  CC_L3_Name,
                           CC_L4,  CC_L4_Name,
                           CC_L5,  CC_L5_Name,
                           CC_L6,  CC_L6_Name,
                           CC_L7,  CC_L7_Name,
                           CC_L8,  CC_L8_Name,
                           CC_L9,  CC_L9_Name,
                           CC_L10, CC_L10_Name,
                           CC_L11, CC_L11_Name,
                           LeafNode,
                           row_number() over (  partition by Client, ControllingArea, RootSetname,
                                                               case  when IS_LEAF_AT_11 = 1 then CC_L11
                                                                     when IS_LEAF_AT_10 = 1 then CC_L10
                                                                     when IS_LEAF_AT_9  = 1 then CC_L9
                                                                     when IS_LEAF_AT_8  = 1 then CC_L8
                                                                     when IS_LEAF_AT_7  = 1 then CC_L7
                                                                     when IS_LEAF_AT_6  = 1 then CC_L6
                                                                     when IS_LEAF_AT_5  = 1 then CC_L5
                                                                     when IS_LEAF_AT_4  = 1 then CC_L4
                                                                     when IS_LEAF_AT_3  = 1 then CC_L3
                                                                     when IS_LEAF_AT_2  = 1 then CC_L2
                                                                     else CC_L1
                                                               end
      order by          (case when CC_L2  is null then 0 else 1 end +
                         case when CC_L3  is null then 0 else 1 end +
                         case when CC_L4  is null then 0 else 1 end +
                         case when CC_L5  is null then 0 else 1 end +
                         case when CC_L6  is null then 0 else 1 end +
                         case when CC_L7  is null then 0 else 1 end +
                         case when CC_L8  is null then 0 else 1 end +
                         case when CC_L9  is null then 0 else 1 end +
                         case when CC_L10 is null then 0 else 1 end +
                         case when CC_L11 is null then 0 else 1 end) DESC,
                         isnull(CC_L2,'') + isnull(CC_L3,'') + isnull(CC_L4,'') ASC
                        ) as RN
      from              #JOINED
      where             IS_LEAF_AT_1  = 1 or IS_LEAF_AT_2  = 1 or IS_LEAF_AT_3  = 1 or
                        IS_LEAF_AT_4  = 1 or IS_LEAF_AT_5  = 1 or IS_LEAF_AT_6  = 1 or
                        IS_LEAF_AT_7  = 1 or IS_LEAF_AT_8  = 1 or IS_LEAF_AT_9  = 1 or
                        IS_LEAF_AT_10 = 1 or IS_LEAF_AT_11 = 1
    )
    select              Client, ControllingArea, RootSetname, LevelNode,
                        CC_L1,  CC_L1_Name,  CC_L2,  CC_L2_Name,
                        CC_L3,  CC_L3_Name,  CC_L4,  CC_L4_Name,
                        CC_L5,  CC_L5_Name,  CC_L6,  CC_L6_Name,
                        CC_L7,  CC_L7_Name,  CC_L8,  CC_L8_Name,
                        CC_L9,  CC_L9_Name,  CC_L10, CC_L10_Name,
                        CC_L11, CC_L11_Name, LeafNode,
                        getdate() as LoadDateTime
    into                #FLAT_STAGE
    from                FLAT_RAW
    where               RN = 1;

    -- Safety check before touching the target
    if exists (   select      Client, ControllingArea, RootSetname, LevelNode
                  from        #FLAT_STAGE
                  group by    Client, ControllingArea, RootSetname, LevelNode
                  having      count(*) > 1)
    begin
        raiserror(
            'Duplicate LevelNode keys found in staging after deduplication. Check IM01 source data for shared nodes.',
            16, 1
        );
        return;
    end;

    -- ================================================================
    -- STEP 7: Create target table if it does not yet exist
    -- ================================================================
    if object_id('staging.CostCentre_Hierarchy', 'U') is null
    begin
        create table staging.CostCentre_Hierarchy (
            Client          nvarchar(10)   not null,
            ControllingArea nvarchar(10)   not null,
            RootSetname     nvarchar(10)   not null,
            LevelNode       nvarchar(256)  not null,
            CC_L1           nvarchar(20)   null,  CC_L1_Name  nvarchar(255) null,
            CC_L2           nvarchar(20)   null,  CC_L2_Name  nvarchar(255) null,
            CC_L3           nvarchar(20)   null,  CC_L3_Name  nvarchar(255) null,
            CC_L4           nvarchar(20)   null,  CC_L4_Name  nvarchar(255) null,
            CC_L5           nvarchar(20)   null,  CC_L5_Name  nvarchar(255) null,
            CC_L6           nvarchar(20)   null,  CC_L6_Name  nvarchar(255) null,
            CC_L7           nvarchar(20)   null,  CC_L7_Name  nvarchar(255) null,
            CC_L8           nvarchar(20)   null,  CC_L8_Name  nvarchar(255) null,
            CC_L9           nvarchar(20)   null,  CC_L9_Name  nvarchar(255) null,
            CC_L10          nvarchar(20)   null,  CC_L10_Name nvarchar(255) null,
            CC_L11          nvarchar(20)   null,  CC_L11_Name nvarchar(255) null,
            LeafNode        nvarchar(256)  null,
            LoadDateTime    datetime       not null default getdate(),
            constraint PK_CCFlat primary key
                (Client, ControllingArea, RootSetname, LevelNode)
        );

        create index IX_CCFlat_RootSet  on staging.CostCentre_Hierarchy (RootSetname);
        create index IX_CCFlat_LeafNode on staging.CostCentre_Hierarchy (LeafNode);
        create index IX_CCFlat_Level1   on staging.CostCentre_Hierarchy (CC_L1);
    end;

    -- ================================================================
    -- STEP 8: Smart MERGE — inserts new, updates changed, deletes removed
    -- No parameter needed. Runs the same way every time.
    -- ================================================================
    begin try
        begin transaction;

        merge     staging.CostCentre_Hierarchy as TGT
        using     #FLAT_STAGE as SRC
           on     TGT.Client          = SRC.Client
          and     TGT.ControllingArea = SRC.ControllingArea
          and     TGT.RootSetname     = SRC.RootSetname
          and     TGT.LevelNode       = SRC.LevelNode

        -- Only write rows where something actually changed
        when matched and ( isnull(TGT.CC_L1,  '') <> isnull(SRC.CC_L1,  '') or isnull(TGT.CC_L1_Name,  '') <> isnull(SRC.CC_L1_Name,  '') or
                           isnull(TGT.CC_L2,  '') <> isnull(SRC.CC_L2,  '') or isnull(TGT.CC_L2_Name,  '') <> isnull(SRC.CC_L2_Name,  '') or
                           isnull(TGT.CC_L3,  '') <> isnull(SRC.CC_L3,  '') or isnull(TGT.CC_L3_Name,  '') <> isnull(SRC.CC_L3_Name,  '') or
                           isnull(TGT.CC_L4,  '') <> isnull(SRC.CC_L4,  '') or isnull(TGT.CC_L4_Name,  '') <> isnull(SRC.CC_L4_Name,  '') or
                           isnull(TGT.CC_L5,  '') <> isnull(SRC.CC_L5,  '') or isnull(TGT.CC_L5_Name,  '') <> isnull(SRC.CC_L5_Name,  '') or
                           isnull(TGT.CC_L6,  '') <> isnull(SRC.CC_L6,  '') or isnull(TGT.CC_L6_Name,  '') <> isnull(SRC.CC_L6_Name,  '') or
                           isnull(TGT.CC_L7,  '') <> isnull(SRC.CC_L7,  '') or isnull(TGT.CC_L7_Name,  '') <> isnull(SRC.CC_L7_Name,  '') or
                           isnull(TGT.CC_L8,  '') <> isnull(SRC.CC_L8,  '') or isnull(TGT.CC_L8_Name,  '') <> isnull(SRC.CC_L8_Name,  '') or
                           isnull(TGT.CC_L9,  '') <> isnull(SRC.CC_L9,  '') or isnull(TGT.CC_L9_Name,  '') <> isnull(SRC.CC_L9_Name,  '') or
                           isnull(TGT.CC_L10, '') <> isnull(SRC.CC_L10, '') or isnull(TGT.CC_L10_Name, '') <> isnull(SRC.CC_L10_Name, '') or
                           isnull(TGT.CC_L11, '') <> isnull(SRC.CC_L11, '') or isnull(TGT.CC_L11_Name, '') <> isnull(SRC.CC_L11_Name, '') or
                           isnull(TGT.LeafNode,'') <> isnull(SRC.LeafNode,'')
        )
        then update set    TGT.CC_L1              = SRC.CC_L1,
                           TGT.CC_L1_Name  = SRC.CC_L1_Name,
                           TGT.CC_L2       = SRC.CC_L2,    
                           TGT.CC_L2_Name  = SRC.CC_L2_Name,
                           TGT.CC_L3       = SRC.CC_L3,    
                           TGT.CC_L3_Name  = SRC.CC_L3_Name,
                           TGT.CC_L4       = SRC.CC_L4,    
                           TGT.CC_L4_Name  = SRC.CC_L4_Name,
                           TGT.CC_L5       = SRC.CC_L5,    
                           TGT.CC_L5_Name  = SRC.CC_L5_Name,
                           TGT.CC_L6       = SRC.CC_L6,    
                           TGT.CC_L6_Name  = SRC.CC_L6_Name,
                           TGT.CC_L7       = SRC.CC_L7,    
                           TGT.CC_L7_Name  = SRC.CC_L7_Name,
                           TGT.CC_L8       = SRC.CC_L8,    
                           TGT.CC_L8_Name  = SRC.CC_L8_Name,
                           TGT.CC_L9       = SRC.CC_L9,    
                           TGT.CC_L9_Name  = SRC.CC_L9_Name,
                           TGT.CC_L10      = SRC.CC_L10,    
                           TGT.CC_L10_Name = SRC.CC_L10_Name,
                           TGT.CC_L11      = SRC.CC_L11,    
                           TGT.CC_L11_Name = SRC.CC_L11_Name,
                           TGT.LeafNode           = SRC.LeafNode,
                           TGT.LoadDateTime       = SRC.LoadDateTime

        -- Net-new cost centers or groups
        when not matched by target then
            insert   (  Client, ControllingArea, RootSetname, LevelNode,
                        CC_L1,  CC_L1_Name,  CC_L2,  CC_L2_Name,
                        CC_L3,  CC_L3_Name,  CC_L4,  CC_L4_Name,
                        CC_L5,  CC_L5_Name,  CC_L6,  CC_L6_Name,
                        CC_L7,  CC_L7_Name,  CC_L8,  CC_L8_Name,
                        CC_L9,  CC_L9_Name,  CC_L10, CC_L10_Name,
                        CC_L11, CC_L11_Name, LeafNode, LoadDateTime
                     )
            values   (  SRC.Client, SRC.ControllingArea, SRC.RootSetname, SRC.LevelNode,
                        SRC.CC_L1,  SRC.CC_L1_Name,  SRC.CC_L2,  SRC.CC_L2_Name,
                        SRC.CC_L3,  SRC.CC_L3_Name,  SRC.CC_L4,  SRC.CC_L4_Name,
                        SRC.CC_L5,  SRC.CC_L5_Name,  SRC.CC_L6,  SRC.CC_L6_Name,
                        SRC.CC_L7,  SRC.CC_L7_Name,  SRC.CC_L8,  SRC.CC_L8_Name,
                        SRC.CC_L9,  SRC.CC_L9_Name,  SRC.CC_L10, SRC.CC_L10_Name,
                        SRC.CC_L11, SRC.CC_L11_Name, SRC.LeafNode, SRC.LoadDateTime
                     )

        -- Cost centers or groups removed from source
         when not matched by source then delete;

         print 'Merge complete. Rows affected: ' + cast(@@rowcount as nvarchar(20));

        commit transaction;
    end try
    begin catch
        if @@trancount > 0 rollback transaction;
        throw;
    end catch;

end;
GO


