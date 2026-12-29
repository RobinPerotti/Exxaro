set ansi_nulls on
go

set quoted_identifier on
go

create view [staging].[CostElemengtHeirarchyDescription]
as
with CTE 
as 
        (
        select              [B].[Client], [B].[ControllingArea], [B].[Parent], [B].[GroupNode], [B].[CostElement], [B].[HeirarchyLevel], [A].[DESCRIPT]
        from                (
                            select  [MANDT] [Client], [SETNAME], [DESCRIPT]
                            from    [staging].[SETHEADERT]
                            where   SETCLASS    =   '0102'
                              and   SUBCLASS    =   'ISCO'
                            ) [A]
        right outer join    [staging].[CostElementHierarchy] [B] 
           on               A.[Client]          =   B.[Client] 
          and               A.[SETNAME]         =   isnull([B].[GroupNode], [B].[CostElement])
        )

        select              [A].[Client], [A].[ControllingArea], [A].[Parent], [A].[GroupNode], [A].[CostElement], [A].[HeirarchyLevel], 
                            [A].[DESCRIPT], [B].[LTEXT], isnull([A].[GroupNode], [A].[CostElement]) LEVEL_NODE, isnull([A].[DESCRIPT], [B].[LTEXT])  LEVEL_NODE_DESCRIPTION
        from                CTE as A 
        left outer join     (
                            select      *
                            from        [staging].[CSKU] [B]
                            where       SPRAS = 'E' 
                              and       KTOPL = 'ISCO'
                            ) [B] 
           on               isnull([A].[GroupNode], [A].[CostElement])  =   [B].[KSTAR] 
          and               [A].[ControllingArea]                       =   [B].[KTOPL] 
          and               [A].[Client]                                =   [B].[MANDT]

go
