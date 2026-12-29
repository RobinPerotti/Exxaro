--Level 1
select distinct
               [H].[SETNAME]     [PARENTCODE],
               [H].[SETTYPE],
               [T].[DESCRIPT]    [PARENTNAME],
               [N].[SEQNR]       [PARENTSEQ],
               [N].[SUBSETNAME]  [CHILD1],
               [N].[SUBSETNAME]  [SETNAME], 
               [H].[SETCLASS]    [SETCLASS],
               [H].[SUBCLASS]    [SUBCLASS]
into           #L
  FROM         [staging].[SETHEADER] [H]
  inner join   [staging].[SETHEADERT] [T]
     on        [H].[SETNAME]  = [T].[SETNAME]
    and        [H].[SETCLASS] = [T].[SETCLASS]
    and        [H].[SUBCLASS] = [T].[SUBCLASS]
inner join     [staging].[SETNODE] [N]
     on        [H].[SETNAME]  = [N].[SETNAME]
    and        [H].[SETCLASS] = [N].[SETCLASS]
    and        [H].[SUBCLASS] = [N].[SUBCLASS]
  where        [H].[SETCLASS] = '0102'
    and        [H].[SUBCLASS] = 'ISCO'
    and        [T].[LANGU]    =  'E'
    --and        [N].[SEQNR]    =  1
order by       [H].[SETNAME]


select         [H].[PARENTCODE],
               [H].[PARENTNAME],
               [H].[PARENTSEQ],
               [H].[CHILD1],
               [N].[SEQNR] [CHILD1SEQ],
               [N].[SUBSETNAME] [CHILD2],
               [N].[SUBSETNAME] [SETNAME],          -- Child 2 Join
               [H].[SETCLASS],
               [H].[SUBCLASS]
into           #L1
from           #L [H]
left outer join     [staging].[SETNODE] [N]
     on        [H].[SETNAME]  = [N].[SETNAME]      -- Cild1 Join
    and        [H].[SETCLASS] = [N].[SETCLASS]
    and        [H].[SUBCLASS] = [N].[SUBCLASS]
where          [H].[SETCLASS] = '0102'
  and          [H].[SUBCLASS] = 'ISCO'
  --and          [N].[SEQNR]    = 2

select         [H].[PARENTCODE],
               [H].[PARENTNAME],
               [H].[PARENTSEQ],
               [H].[CHILD1],
               [H].[CHILD1SEQ],
               [H].[CHILD2],
               [N].[SEQNR] [CHILD2SEQ],
               [N].[SUBSETNAME] [CHILD3],
               [N].[SUBSETNAME] [SETNAME],          -- Child 3 Join
               [H].[SETCLASS],
               [H].[SUBCLASS]
into           #L2
from           #L1 [H]
left outer join     [staging].[SETNODE] [N]
     on        [H].[SETNAME]  = [N].[SETNAME]      -- Cild2 Join
    and        [H].[SETCLASS] = [N].[SETCLASS]
    and        [H].[SUBCLASS] = [N].[SUBCLASS]
where          [H].[SETCLASS] = '0102'
  and          [H].[SUBCLASS] = 'ISCO'
  --and          [N].[SEQNR]    = 2

select         [H].[PARENTCODE],
               [H].[PARENTNAME],
               [H].[PARENTSEQ],
               [H].[CHILD1],
               [H].[CHILD1SEQ],
               [H].[CHILD2],
               [H].[CHILD2SEQ],
               [H].[CHILD3],
               [N].[SEQNR] [CHILD3SEQ],
               [N].[SUBSETNAME] [CHILD4],
               [N].[SUBSETNAME] [SETNAME],          -- Child 4 Join
               [H].[SETCLASS],
               [H].[SUBCLASS]
into           #L3
from           #L2 [H]
left outer join     [staging].[SETNODE] [N]
     on        [H].[SETNAME]  = [N].[SETNAME]      -- Cild3 Join
    and        [H].[SETCLASS] = [N].[SETCLASS]
    and        [H].[SUBCLASS] = [N].[SUBCLASS]
where          [H].[SETCLASS] = '0102'
  and          [H].[SUBCLASS] = 'ISCO'
  --and          [N].[SEQNR]    = 2


  
select         [H].[PARENTCODE],
               [H].[PARENTNAME],
               [H].[PARENTSEQ],
               [H].[CHILD1],
               [H].[CHILD1SEQ],
               [H].[CHILD2],
               [H].[CHILD2SEQ],
               [H].[CHILD3],
               [H].[CHILD3SEQ],
               [H].[CHILD4],
               [N].[SEQNR] [CHILD4SEQ],
               [N].[SUBSETNAME] [CHILD5],
               [N].[SUBSETNAME] [SETNAME],          -- Child 5 Join
               [H].[SETCLASS],
               [H].[SUBCLASS]
into           #L4
from           #L3 [H]
left outer join     [staging].[SETNODE] [N]
     on        [H].[SETNAME]  = [N].[SETNAME]      -- Cild4 Join
    and        [H].[SETCLASS] = [N].[SETCLASS]
    and        [H].[SUBCLASS] = [N].[SUBCLASS]
where          [H].[SETCLASS] = '0102'
  and          [H].[SUBCLASS] = 'ISCO'
  --and          [N].[SEQNR]    = 2


select         [H].[PARENTCODE],
               [H].[PARENTNAME],
               [H].[PARENTSEQ],
               [H].[CHILD1],
               [H].[CHILD1SEQ],
               [H].[CHILD2],
               [H].[CHILD2SEQ],
               [H].[CHILD3],
               [H].[CHILD3SEQ],
               [H].[CHILD4],
               [H].[CHILD4SEQ],
               [H].[CHILD5],
               [N].[SEQNR] [CHILD5SEQ],
               [N].[SUBSETNAME] [CHILD6],
               [N].[SUBSETNAME] [SETNAME],          -- Child 6 Join
               [H].[SETCLASS],
               [H].[SUBCLASS]
into           #L5
from           #L4 [H]
left outer join     [staging].[SETNODE] [N]
     on        [H].[SETNAME]  = [N].[SETNAME]      -- Cild5 Join
    and        [H].[SETCLASS] = [N].[SETCLASS]
    and        [H].[SUBCLASS] = [N].[SUBCLASS]
where          [H].[SETCLASS] = '0102'
  and          [H].[SUBCLASS] = 'ISCO'
  --and          [N].[SEQNR]    = 2


select         [H].[PARENTCODE],
               [H].[PARENTNAME],
               [H].[PARENTSEQ],
               [H].[CHILD1],
               [H].[CHILD1SEQ],
               [H].[CHILD2],
               [H].[CHILD2SEQ],
               [H].[CHILD3],
               [H].[CHILD3SEQ],
               [H].[CHILD4],
               [H].[CHILD4SEQ],
               [H].[CHILD5],
               [H].[CHILD5SEQ],
               [H].[CHILD6],
               [N].[SEQNR] [CHILD6SEQ],
               [N].[SUBSETNAME] [CHILD7],
               [N].[SUBSETNAME] [SETNAME],          -- Child 7 Join
               [H].[SETCLASS],
               [H].[SUBCLASS]
into           #L6
from           #L5 [H]
left outer join     [staging].[SETNODE] [N]
     on        [H].[SETNAME]  = [N].[SETNAME]      -- Cild6 Join
    and        [H].[SETCLASS] = [N].[SETCLASS]
    and        [H].[SUBCLASS] = [N].[SUBCLASS]
where          [H].[SETCLASS] = '0102'
  and          [H].[SUBCLASS] = 'ISCO'
  --and          [N].[SEQNR]    = 2

select         [H].[PARENTCODE],
               [H].[PARENTNAME],
               [H].[PARENTSEQ],
               [H].[CHILD1],
               [H].[CHILD1SEQ],
               [H].[CHILD2],
               [H].[CHILD2SEQ],
               [H].[CHILD3],
               [H].[CHILD3SEQ],
               [H].[CHILD4],
               [H].[CHILD4SEQ],
               [H].[CHILD5],
               [H].[CHILD5SEQ],
               [H].[CHILD6],
               [H].[CHILD6SEQ],
               [H].[CHILD7],
               [N].[SEQNR] [CHILD7SEQ],
               [N].[SUBSETNAME] [CHILD8],
               [N].[SUBSETNAME] [SETNAME],          -- Child 87 Join
               [H].[SETCLASS],
               [H].[SUBCLASS]
into           #L7
from           #L6 [H]
left outer join     [staging].[SETNODE] [N]
     on        [H].[SETNAME]  = [N].[SETNAME]      -- Cild7 Join
    and        [H].[SETCLASS] = [N].[SETCLASS]
    and        [H].[SUBCLASS] = [N].[SUBCLASS]
where          [H].[SETCLASS] = '0102'
  and          [H].[SUBCLASS] = 'ISCO'
  --and          [N].[SEQNR]    = 2

select         [H].[PARENTCODE],
               [H].[PARENTNAME],
               [H].[PARENTSEQ],
               [H].[CHILD1],
               [H].[CHILD1SEQ],
               [H].[CHILD2],
               [H].[CHILD2SEQ],
               [H].[CHILD3],
               [H].[CHILD3SEQ],
               [H].[CHILD4],
               [H].[CHILD4SEQ],
               [H].[CHILD5],
               [H].[CHILD5SEQ],
               [H].[CHILD6],
               [H].[CHILD6SEQ],
               [H].[CHILD7],
               [H].[CHILD7SEQ],
               [H].[CHILD8],
               [N].[SEQNR] [CHILD8SEQ],
               [N].[SUBSETNAME] [CHILD9],
               [N].[SUBSETNAME] [SETNAME],          -- Child 9 Join
               [H].[SETCLASS],
               [H].[SUBCLASS]
into           #L8
from           #L7 [H]
left outer join     [staging].[SETNODE] [N]
     on        [H].[SETNAME]  = [N].[SETNAME]      -- Cild8 Join
    and        [H].[SETCLASS] = [N].[SETCLASS]
    and        [H].[SUBCLASS] = [N].[SUBCLASS]
where          [H].[SETCLASS] = '0102'
  and          [H].[SUBCLASS] = 'ISCO'
  --and          [N].[SEQNR]    = 2

select         [H].[PARENTCODE],
               [H].[PARENTNAME],
               [H].[PARENTSEQ],
               [H].[CHILD1],
               [H].[CHILD1SEQ],
               [H].[CHILD2],
               [H].[CHILD2SEQ],
               [H].[CHILD3],
               [H].[CHILD3SEQ],
               [H].[CHILD4],
               [H].[CHILD4SEQ],
               [H].[CHILD5],
               [H].[CHILD5SEQ],
               [H].[CHILD6],
               [H].[CHILD6SEQ],
               [H].[CHILD7],
               [H].[CHILD7SEQ],
               [H].[CHILD8],
               [H].[CHILD8SEQ],
               [H].[CHILD9],
               [N].[SEQNR] [CHILD9SEQ],
               [N].[SUBSETNAME] [CHILD10],
               [N].[SUBSETNAME] [SETNAME],          -- Child 9 Join
               [H].[SETCLASS],
               [H].[SUBCLASS]
into           #L9
from           #L8 [H]
left outer join     [staging].[SETNODE] [N]
     on        [H].[SETNAME]  = [N].[SETNAME]      -- Cild8 Join
    and        [H].[SETCLASS] = [N].[SETCLASS]
    and        [H].[SUBCLASS] = [N].[SUBCLASS]
where          [H].[SETCLASS] = '0102'
  and          [H].[SUBCLASS] = 'ISCO'
  --and          [N].[SEQNR]    = 2

select         [H].[PARENTCODE],
               [H].[PARENTNAME],
               [H].[PARENTSEQ],
               [H].[CHILD1],
               [H].[CHILD1SEQ],
               [H].[CHILD2],
               [H].[CHILD2SEQ],
               [H].[CHILD3],
               [H].[CHILD3SEQ],
               [H].[CHILD4],
               [H].[CHILD4SEQ],
               [H].[CHILD5],
               [H].[CHILD5SEQ],
               [H].[CHILD6],
               [H].[CHILD6SEQ],
               [H].[CHILD7],
               [H].[CHILD7SEQ],
               [H].[CHILD8],
               [H].[CHILD8SEQ],
               [H].[CHILD9],
               [H].[CHILD9SEQ],
               [H].[CHILD10],
               [N].[SEQNR] [CHILD10SEQ],
               [N].[SUBSETNAME] [CHILD11],
               [N].[SUBSETNAME] [SETNAME],          -- Child 9 Join
               [H].[SETCLASS],
               [H].[SUBCLASS]
into           #L10
from           #L9 [H]
left outer join     [staging].[SETNODE] [N]
     on        [H].[SETNAME]  = [N].[SETNAME]      -- Cild8 Join
    and        [H].[SETCLASS] = [N].[SETCLASS]
    and        [H].[SUBCLASS] = [N].[SUBCLASS]
where          [H].[SETCLASS] = '0102'
  and          [H].[SUBCLASS] = 'ISCO'
  --and          [N].[SEQNR]    = 2

select         [H].[PARENTCODE],
               [H].[PARENTNAME],
               [H].[PARENTSEQ],
               [H].[CHILD1],
               [H].[CHILD1SEQ],
               [H].[CHILD2],
               [H].[CHILD2SEQ],
               [H].[CHILD3],
               [H].[CHILD3SEQ],
               [H].[CHILD4],
               [H].[CHILD4SEQ],
               [H].[CHILD5],
               [H].[CHILD5SEQ],
               [H].[CHILD6],
               [H].[CHILD6SEQ],
               [H].[CHILD7],
               [H].[CHILD7SEQ],
               [H].[CHILD8],
               [H].[CHILD8SEQ],
               [H].[CHILD9],
               [H].[CHILD9SEQ],
               [H].[CHILD10],
               [H].[CHILD10SEQ],
               [H].[CHILD11],
               [N].[SEQNR] [CHILD11SEQ],
               [N].[SUBSETNAME] [CHILD12],
               [N].[SUBSETNAME] [SETNAME],          -- Child 9 Join
               [H].[SETCLASS],
               [H].[SUBCLASS]
into           #L11
from           #L10 [H]
left outer join     [staging].[SETNODE] [N]
     on        [H].[SETNAME]  = [N].[SETNAME]      -- Cild8 Join
    and        [H].[SETCLASS] = [N].[SETCLASS]
    and        [H].[SUBCLASS] = [N].[SUBCLASS]
where          [H].[SETCLASS] = '0102'
  and          [H].[SUBCLASS] = 'ISCO'
  --and          [N].[SEQNR]    = 2

select distinct [PARENTCODE],
                  [PARENTNAME],
                  [PARENTSEQ],
                  [CHILD1],
                  [CHILD1SEQ],
                  [CHILD2],
                  [CHILD2SEQ],
                  [CHILD3],
                  [CHILD3SEQ],
                  [CHILD4],
                  [CHILD4SEQ],
                  [CHILD5],
                  [CHILD5SEQ],
                  [CHILD6],
                  [CHILD6SEQ],
                  [CHILD7],
                  [CHILD7SEQ],
                  [CHILD8],
                  [CHILD8SEQ],
                  [CHILD9],
                  [CHILD9SEQ],
                  [CHILD10],
                  [CHILD10SEQ],
                  [CHILD11],
                  [CHILD11SEQ],
                  [CHILD12],
                  [L1].[VALFROM] [CostElementFrom],
                  [L1].[VALTO]   [CostElementTo]
--into              #F
from              #L11 [H]
inner join        [staging].[SETLEAF] [L1]
   on             [H].[CHILD1]   =  [L1].[SETNAME]
where             [L1].[SETCLASS] = '0102'
  and             [L1].[SUBCLASS] = 'ISCO'
  and             [CHILD2]       is null

  
select            [PARENTCODE],
                  [PARENTNAME],
                  [PARENTSEQ],
                  [CHILD1],
                  [CHILD1SEQ],
                  [CHILD2],
                  [CHILD2SEQ],
                  [CHILD3],
                  [CHILD3SEQ],
                  [CHILD4],
                  [CHILD4SEQ],
                  [CHILD5],
                  [CHILD5SEQ],
                  [CHILD6],
                  [CHILD6SEQ],
                  [CHILD7],
                  [CHILD7SEQ],
                  [CHILD8],
                  [CHILD8SEQ],
                  [CHILD9],
                  [CHILD9SEQ],
                  [CHILD10],
                  [CHILD10SEQ],
                  [CHILD11],
                  [CHILD11SEQ],
                  [CHILD12],
                  [CostElementFrom],
                  [CostElementTo],
                  [L1].[VALFROM],
                  [L1].[VALTO]  
from              #F [H]
left outer join   [staging].[SETLEAF] [L1]
   on             [H].[CHILD2]   =  [L1].[SETNAME]
where             [L1].[SETCLASS] = '0102'
  and             [L1].[SUBCLASS] = 'ISCO'


--drop table #L10
--drop table #L9
--drop table #L8
--drop table #L7
--drop table #L6
--drop table #L5
--drop table #L4
--drop table #L3
--drop table #L2
--drop table #L1
--drop table #L
