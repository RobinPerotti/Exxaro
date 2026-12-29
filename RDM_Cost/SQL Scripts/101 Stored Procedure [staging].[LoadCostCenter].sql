set ansi_nulls on
go

set quoted_identifier on
go

/********************************************************************************************/
/*	NAME:       staging.Load_Cost_Center													*/
/*	PURPOSE:	Return Current Cost Center Data.											*/
/********************************************************************************************/
/*	AUTHOR:          Robin Perotti															*/
/*	CREATED:         2026-05-27																*/
/********************************************************************************************/
/*	DEPENDENCIES:    LAKE_SAP_ECC.dbo.SETNODE												*/
/*					 LAKE_SAP_ECC.dbo.SETLEAF												*/
/********************************************************************************************/
/*	PARAMETERS:      No Input Parameters Required											*/
/********************************************************************************************/
/*	MODIFICATION HISTORY:																	*/
/*	Date		|	Developer			|	Description										*/
/* ------------ |----------------------	|---------------------------------------------------*/
/* 2026-05-27	|	Robin Perotti		|	Initial creation.								*/
/********************************************************************************************/

create procedure [staging].[LoadCostCenter]
  @SetName         varchar(256) = null,   -- NULL = all roots; else one
  @SetClass        varchar(10)  = '0101',
  @SubClass        varchar(10)  = 'IM01',
  @ControllingArea varchar(10)  = 'IM01'
as
begin
  set nocount on

  /* ---------- ROOTS (explicit schema + trimmed) ---------- */
  if object_id('tempdb..#roots') is not null drop table #roots
  create table #roots   
                (
                MANDT       varchar(10)  not null,
                GROUP_NODE  varchar(256) not null
                )

  insert into #roots
                (MANDT, GROUP_NODE)
  select distinct
                cast(n.MANDT as varchar(10)),
                rtrim(ltrim(cast(n.SETNAME as varchar(256))))
  from          staging.SETNODE n
  where         n.SETCLASS = @SetClass 
    and         n.SUBCLASS = @SubClass
    and         (@SetName is null or n.SETNAME = @SetName)

  insert into #roots
                (MANDT, GROUP_NODE)
  select distinct
                cast(l.MANDT as varchar(10)),
                rtrim(ltrim(cast(l.SETNAME as varchar(256))))
  from          staging.SETLEAF l
  where         l.SETCLASS = @SetClass 
    and         l.SUBCLASS = @SubClass
    and         (@SetName is null or l.SETNAME = @SetName)
    and not exists  (
                    select  1 
                    from    #roots r
                    where   r.MANDT         = cast(l.MANDT as varchar(10))
                      and   r.GROUP_NODE    = rtrim(ltrim(cast(l.SETNAME as varchar(256))))
                    )

  /* ---------- EDGES (explicit schema + trimmed) ---------- */
  if object_id('tempdb..#edges') is not null drop table #edges
  create table #edges   
                (
                MANDT   varchar(10)  not null,
                PARENT  varchar(256) not null,
                CHILD   varchar(256) not null
                )

  insert into   #edges
                (MANDT, PARENT, CHILD)
  select distinct
                cast(e.MANDT as varchar(10)),
                rtrim(ltrim(cast(e.SETNAME    as varchar(256)))),
                rtrim(ltrim(cast(e.SUBSETNAME as varchar(256))))
  from          staging.SETNODE e
  where         e.SETCLASS = @SetClass 
    and         e.SUBCLASS = @SubClass


  /* ---------- HIERARCHY via recursive CTE (types aligned) ---------- */
  ;with H as    (
    -- anchor
    select      r.MANDT,
                PARENT      = cast(null as varchar(256)),
                GROUP_NODE  = r.GROUP_NODE,
                [LEVEL]     = cast(1 as int)
    from        #roots r
    union all
    -- recursive
    select      h.MANDT,
                PARENT      = CAST(e.PARENT AS varchar(256)),
                GROUP_NODE  = CAST(e.CHILD  AS varchar(256)),
                [LEVEL]     = h.[LEVEL] + 1
    from        H
    inner join  #edges e
       on       e.MANDT     = h.MANDT
      and       e.PARENT    = h.GROUP_NODE
                )
  
  select        h.MANDT, h.PARENT, h.GROUP_NODE, h.[LEVEL]
  into          #hier
  from          H
  option        (MAXRECURSION 32767)

  /* ---------- LEAF RULES (group -> CC specs) ---------- */
  if object_id('tempdb..#leaf_rules') is not null drop table #leaf_rules;
  create table #leaf_rules
                (
                MANDT      varchar(10)  not null,
                GROUP_NODE varchar(256) not null,
                VALOPTION  varchar(10)  null,
                VALFROM    varchar(40)  null,
                VALTO      varchar(40)  null
                )

  insert into #leaf_rules
                (MANDT, GROUP_NODE, VALOPTION, VALFROM, VALTO)
  select distinct
                cast(l.MANDT                as varchar(10)),
                rtrim(ltrim(cast(l.SETNAME  as varchar(256)))),
                cast(l.VALOPTION            as varchar(10)),
                cast(l.VALFROM              as varchar(40)),
                cast(l.VALTO                as varchar(40))
  from          staging.SETLEAF l
  inner join    #hier h
     on         h.MANDT         = cast(l.MANDT as varchar(10))
    and         h.GROUP_NODE    = rtrim(ltrim(cast(l.SETNAME as varchar(256))))
  where         l.SETCLASS      = @SetClass 
    and         l.SUBCLASS      = @SubClass

  /* ---------- CSKS PREFILTER (bring BUKRS) ---------- */
  if object_id('tempdb..#c') is not null drop table #c;
  create table  #c
                (
                MANDT varchar(10)  not null,
                KOKRS varchar(10)  not null,
                BUKRS varchar(10)  not null,
                KOSTL varchar(40)  not null
                )

  insert into   #c
                (MANDT, KOKRS, BUKRS, KOSTL)
  select        cast(c.MANDT as varchar(10)),
                cast(c.KOKRS as varchar(10)),
                cast(c.BUKRS as varchar(10)),
                cast(c.KOSTL as varchar(40))
  from          staging.CSKS c
  where         c.KOKRS = @ControllingArea

  /* ---------- EXPAND LEAVES: EQ (single values) ---------- */
  if object_id('tempdb..#cc_eq') is not null drop table #cc_eq;
  create table  #cc_eq
                (
                MANDT       varchar(10)  not null,
                PARENT      varchar(256) not null,
                GROUP_NODE  varchar(256) not null,
                COST_CENTER varchar(40)  not null,
                BUKRS       varchar(10)  null
                )

  insert into   #cc_eq
                (MANDT, PARENT, GROUP_NODE, COST_CENTER, BUKRS)
  select        lr.MANDT,
                lr.GROUP_NODE,
                lr.GROUP_NODE,
                cast(lr.VALFROM as varchar(40)),
                c.BUKRS
  from          #leaf_rules lr
  left join     #c c
     on         c.MANDT = lr.MANDT
    and         c.KOSTL = lr.VALFROM
  where         lr.VALOPTION = 'EQ' 
    and         lr.VALFROM is not null

  /* ---------- EXPAND LEAVES: ranges (join to CSKS) ---------- */
  if object_id('tempdb..#cc_rg') is not null drop table #cc_rg;
  create table  #cc_rg
                (
                MANDT       varchar(10)  not null,
                PARENT      varchar(256) not null,
                GROUP_NODE  varchar(256) not null,
                COST_CENTER varchar(40)  not null,
                BUKRS       varchar(10)  not null
                )

  insert into   #cc_rg
                (MANDT, PARENT, GROUP_NODE, COST_CENTER, BUKRS)
  select        lr.MANDT,
                lr.GROUP_NODE,
                lr.GROUP_NODE,
                c.KOSTL,
                c.BUKRS
  from          #leaf_rules lr
  inner join    #c c
     on         c.MANDT = lr.MANDT
    and         c.KOSTL >= lr.VALFROM
    and         c.KOSTL <= lr.VALTO
  where         lr.VALOPTION in ('BT','GE','LE','NB','NE','BTI','BTO')
     or         (lr.VALOPTION is null and lr.VALFROM is not null and lr.VALTO is not null)

  /* ---------- FINAL UNION (groups + cost-center leaves with BUKRS) ---------- */
  if object_id('tempdb..#out') is not null drop table #out;
  create table  #out
                (
                MANDT            varchar(10),
                BUKRS            varchar(10) null,
                Parent           varchar(256),
                GROUP_NODE       varchar(256),
                COST_CENTER      varchar(40) null,
                [LEVEL]          int null,
                CONTROLLING_AREA varchar(10)
                )

  insert into   #out
                (MANDT, BUKRS, Parent, GROUP_NODE, COST_CENTER, [LEVEL], CONTROLLING_AREA)
  select        h.MANDT,
                null       as BUKRS,
                h.PARENT,
                h.GROUP_NODE,
                null       as COST_CENTER,
                h.[LEVEL],
                @ControllingArea
  from          #hier h

  insert into   #out
                (MANDT, BUKRS, Parent, GROUP_NODE, COST_CENTER, [LEVEL], CONTROLLING_AREA)
  select        e.MANDT,
                e.BUKRS,
                e.PARENT,
                e.GROUP_NODE,
                e.COST_CENTER,
                null        as [LEVEL],
                @ControllingArea
  from          #cc_eq e

  insert into #out
                (MANDT, BUKRS, Parent, GROUP_NODE, COST_CENTER, [LEVEL], CONTROLLING_AREA)
  select        r.MANDT,
                r.BUKRS,
                r.PARENT,
                r.GROUP_NODE,
                r.COST_CENTER,
                null        as [LEVEL],
                @ControllingArea
  from          #cc_rg r

  /* ---------- RESULT ---------- */
  select distinct 
                MANDT, BUKRS, Parent, GROUP_NODE, COST_CENTER, [LEVEL], CONTROLLING_AREA
  from          #out
  where         (GROUP_NODE is not null or COST_CENTER is not null)
  order by      CONTROLLING_AREA, GROUP_NODE, [LEVEL] desc, COST_CENTER

end
