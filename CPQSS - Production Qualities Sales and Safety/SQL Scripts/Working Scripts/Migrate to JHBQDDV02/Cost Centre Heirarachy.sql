--L1 drop table #Grp1
select      H.SETNAME GroupCode,
H.DESCRIPT GroupDesc,
            N.SEQNR HeirLevel, 
            N.SUBSETNAME ChildCode,
            N.SETCLASS [SE],
            N.SUBCLASS [SU]
into #Grp1
from        staging.SETHEADERT H
inner join  staging.SETNODE N
   on       H.SETNAME   =   N.SETNAME
  and       H.SETCLASS  =   N.SETCLASS
  and       H.SUBCLASS  =   N.SUBCLASS
where       N.SETCLASS  =   '0101'
  and       N.SUBCLASS  =   'IM01'
  
select  GroupCode, GroupDesc, HeirLevel GroupLevel, 
        ChildCode GroupCode1, H.DESCRIPT GroupDesc1, N.SEQNR GroupLevel1, 
        N.SUBSETNAME ChildCode,
        G.[SE],
        G.[SU]
into    #G1_G2_C        
from    #Grp1 G
left outer join staging.SETNODE N
   on   G.ChildCode =   N.SETNAME
  and   G.[SE]  =   N.SETCLASS
  and   G.[SU]  =   N.SUBCLASS
left outer join staging.SETHEADERT H
    on N.SETNAME = H.SETNAME
   and N.SETCLASS = H.SETCLASS
   and N.SUBCLASS = H.SUBCLASS

   --drop table #G1_G2_G3_C
select  [G].GroupCode, [G].GroupDesc, [G].GroupLevel, 
        [G].GroupCode1, [G].GroupDesc1, [G].GroupLevel1, 
        ChildCode GroupCode2, H.DESCRIPT GroupDesc2, N.SEQNR GroupLevel2, 
        N.SUBSETNAME ChildCode,
        G.[SE],
        G.[SU]
into #G1_G2_G3_C       
from    #G1_G2_C G
left outer join staging.SETNODE N
   on   G.ChildCode =   N.SETNAME
  and   G.[SE]  =   N.SETCLASS
  and   G.[SU]  =   N.SUBCLASS
left outer join staging.SETHEADERT H
    on N.SETNAME = H.SETNAME
   and N.SETCLASS = H.SETCLASS
   and N.SUBCLASS = H.SUBCLASS

select  [G].GroupCode, [G].GroupDesc, [G].GroupLevel, 
        [G].GroupCode1, [G].GroupDesc1, [G].GroupLevel1, 
        [G].GroupCode2, [G].GroupDesc2, [G].GroupLevel2, 
        ChildCode GroupCode3, H.DESCRIPT GroupDesc3, N.SEQNR GroupLevel3, 
        N.SUBSETNAME ChildCode,
        G.[SE],
        G.[SU]
into #G1_G2_G3_G4_C
from    #G1_G2_G3_C G
left outer join staging.SETNODE N
   on   G.ChildCode =   N.SETNAME
  and   G.[SE]  =   N.SETCLASS
  and   G.[SU]  =   N.SUBCLASS
left outer join staging.SETHEADERT H
    on N.SETNAME = H.SETNAME
   and N.SETCLASS = H.SETCLASS
   and N.SUBCLASS = H.SUBCLASS
   --select * from #G1_G2_G3_C where ChildCode is not null
select  [G].GroupCode, [G].GroupDesc, [G].GroupLevel, 
        [G].GroupCode1, [G].GroupDesc1, [G].GroupLevel1, 
        [G].GroupCode2, [G].GroupDesc2, [G].GroupLevel2, 
        [G].GroupCode3, [G].GroupDesc3, [G].GroupLevel3, 
        ChildCode GroupCode4, H.DESCRIPT GroupDesc4, N.SEQNR GroupLevel4, 
        N.SUBSETNAME ChildCode,
        G.[SE],
        G.[SU]
into #G1_G2_G3_G4_G5_C
from    #G1_G2_G3_G4_C G
left outer join staging.SETNODE N
   on   G.ChildCode =   N.SETNAME
  and   G.[SE]  =   N.SETCLASS
  and   G.[SU]  =   N.SUBCLASS
left outer join staging.SETHEADERT H
    on N.SETNAME = H.SETNAME
   and N.SETCLASS = H.SETCLASS
   and N.SUBCLASS = H.SUBCLASS
--select * from #G1_G2_G3_G4_C where ChildCode is null

select  [G].GroupCode, [G].GroupDesc, [G].GroupLevel, 
        [G].GroupCode1, [G].GroupDesc1, [G].GroupLevel1, 
        [G].GroupCode2, [G].GroupDesc2, [G].GroupLevel2, 
        [G].GroupCode3, [G].GroupDesc3, [G].GroupLevel3, 
        [G].GroupCode4, [G].GroupDesc4, [G].GroupLevel4, 
        ChildCode GroupCode5, H.DESCRIPT GroupDesc5, N.SEQNR GroupLevel5, 
        N.SUBSETNAME ChildCode,
        G.[SE],
        G.[SU]
into #G1_G2_G3_G4_G5_G6_C
from    #G1_G2_G3_G4_G5_C G
left outer join staging.SETNODE N
   on   G.ChildCode =   N.SETNAME
  and   G.[SE]  =   N.SETCLASS
  and   G.[SU]  =   N.SUBCLASS
left outer join staging.SETHEADERT H
    on N.SETNAME = H.SETNAME
   and N.SETCLASS = H.SETCLASS
   and N.SUBCLASS = H.SUBCLASS

select  [G].GroupCode, [G].GroupDesc, [G].GroupLevel, 
        [G].GroupCode1, [G].GroupDesc1, [G].GroupLevel1, 
        [G].GroupCode2, [G].GroupDesc2, [G].GroupLevel2, 
        [G].GroupCode3, [G].GroupDesc3, [G].GroupLevel3, 
        [G].GroupCode4, [G].GroupDesc4, [G].GroupLevel4, 
        [G].GroupCode5, [G].GroupDesc5, [G].GroupLevel5,
        ChildCode GroupCode6, H.DESCRIPT GroupDesc6, N.SEQNR GroupLevel6,
        N.SUBSETNAME ChildCode,
        G.[SE],
        G.[SU]
into #G1_G2_G3_G4_G5_G6_G7_C
from    #G1_G2_G3_G4_G5_G6_C G
left outer join staging.SETNODE N
   on   G.ChildCode =   N.SETNAME
  and   G.[SE]  =   N.SETCLASS
  and   G.[SU]  =   N.SUBCLASS
left outer join staging.SETHEADERT H
    on N.SETNAME = H.SETNAME
   and N.SETCLASS = H.SETCLASS
   and N.SUBCLASS = H.SUBCLASS

select  [G].GroupCode, [G].GroupDesc, [G].GroupLevel, 
        [G].GroupCode1, [G].GroupDesc1, [G].GroupLevel1, 
        [G].GroupCode2, [G].GroupDesc2, [G].GroupLevel2, 
        [G].GroupCode3, [G].GroupDesc3, [G].GroupLevel3, 
        [G].GroupCode4, [G].GroupDesc4, [G].GroupLevel4, 
        [G].GroupCode5, [G].GroupDesc5, [G].GroupLevel5,
        [G].GroupCode6, [G].GroupDesc6, [G].GroupLevel6,
        ChildCode GroupCode7, H.DESCRIPT GroupDesc7, N.SEQNR GroupLevel7,
        N.SUBSETNAME ChildCode,
        G.[SE],
        G.[SU]
into #G1_G2_G3_G4_G5_G6_G7_G8_C
from    #G1_G2_G3_G4_G5_G6_G7_C G
left outer join staging.SETNODE N
   on   G.ChildCode =   N.SETNAME
  and   G.[SE]  =   N.SETCLASS
  and   G.[SU]  =   N.SUBCLASS
left outer join staging.SETHEADERT H
    on N.SETNAME = H.SETNAME
   and N.SETCLASS = H.SETCLASS
   and N.SUBCLASS = H.SUBCLASS

   select  [G].GroupCode, [G].GroupDesc, [G].GroupLevel, 
        [G].GroupCode1, [G].GroupDesc1, [G].GroupLevel1, 
        [G].GroupCode2, [G].GroupDesc2, [G].GroupLevel2, 
        [G].GroupCode3, [G].GroupDesc3, [G].GroupLevel3, 
        [G].GroupCode4, [G].GroupDesc4, [G].GroupLevel4, 
        [G].GroupCode5, [G].GroupDesc5, [G].GroupLevel5,
        [G].GroupCode6, [G].GroupDesc6, [G].GroupLevel6,
        [G].GroupCode7, [G].GroupDesc7, [G].GroupLevel7,
        ChildCode GroupCode8, H.DESCRIPT GroupDesc8, N.SEQNR GroupLevel8,
        N.SUBSETNAME ChildCode,
        G.[SE],
        G.[SU]
into #G1_G2_G3_G4_G5_G6_G7_G8_G9_C
from    #G1_G2_G3_G4_G5_G6_G7_G8_C G
left outer join staging.SETNODE N
   on   G.ChildCode =   N.SETNAME
  and   G.[SE]  =   N.SETCLASS
  and   G.[SU]  =   N.SUBCLASS
left outer join staging.SETHEADERT H
    on N.SETNAME = H.SETNAME
   and N.SETCLASS = H.SETCLASS
   and N.SUBCLASS = H.SUBCLASS

   select  [G].GroupCode, [G].GroupDesc, [G].GroupLevel, 
        [G].GroupCode1, [G].GroupDesc1, [G].GroupLevel1, 
        [G].GroupCode2, [G].GroupDesc2, [G].GroupLevel2, 
        [G].GroupCode3, [G].GroupDesc3, [G].GroupLevel3, 
        [G].GroupCode4, [G].GroupDesc4, [G].GroupLevel4, 
        [G].GroupCode5, [G].GroupDesc5, [G].GroupLevel5,
        [G].GroupCode6, [G].GroupDesc6, [G].GroupLevel6,
        [G].GroupCode7, [G].GroupDesc7, [G].GroupLevel7,
        [G].GroupCode8, [G].GroupDesc8, [G].GroupLevel8,
        ChildCode GroupCode9, H.DESCRIPT GroupDesc9, N.SEQNR GroupLevel9,
        N.SUBSETNAME ChildCode,
        G.[SE],
        G.[SU]
into #G1_G2_G3_G4_G5_G6_G7_G8_G9_G10_C
from    #G1_G2_G3_G4_G5_G6_G7_G8_G9_C G
left outer join staging.SETNODE N
   on   G.ChildCode =   N.SETNAME
  and   G.[SE]  =   N.SETCLASS
  and   G.[SU]  =   N.SUBCLASS
left outer join staging.SETHEADERT H
    on N.SETNAME = H.SETNAME
   and N.SETCLASS = H.SETCLASS
   and N.SUBCLASS = H.SUBCLASS

   select  [G].GroupCode, [G].GroupDesc, [G].GroupLevel, 
        [G].GroupCode1, [G].GroupDesc1, [G].GroupLevel1, 
        [G].GroupCode2, [G].GroupDesc2, [G].GroupLevel2, 
        [G].GroupCode3, [G].GroupDesc3, [G].GroupLevel3, 
        [G].GroupCode4, [G].GroupDesc4, [G].GroupLevel4, 
        [G].GroupCode5, [G].GroupDesc5, [G].GroupLevel5,
        [G].GroupCode6, [G].GroupDesc6, [G].GroupLevel6,
        [G].GroupCode7, [G].GroupDesc7, [G].GroupLevel7,
        [G].GroupCode8, [G].GroupDesc8, [G].GroupLevel8,
        [G].GroupCode9, [G].GroupDesc9, [G].GroupLevel9,
        ChildCode GroupCode10, H.DESCRIPT GroupDesc10, N.SEQNR GroupLevel10,
        N.SUBSETNAME ChildCode,
        G.[SE],
        G.[SU]
into #G1_G2_G3_G4_G5_G6_G7_G8_G9_G10_G11_C
from    #G1_G2_G3_G4_G5_G6_G7_G8_G9_G10_C G
left outer join staging.SETNODE N
   on   G.ChildCode =   N.SETNAME
  and   G.[SE]  =   N.SETCLASS
  and   G.[SU]  =   N.SUBCLASS
left outer join staging.SETHEADERT H
    on N.SETNAME = H.SETNAME
   and N.SETCLASS = H.SETCLASS
   and N.SUBCLASS = H.SUBCLASS
   DROP TABLE #G1

select G.*, L.SEQNR LeafSeq, VALFROM FromCostCentre, VALTO ToCostCentre, T.DESCRIPT GroupDescription
into #G1
from #G1_G2_G3_G4_G5_G6_G7_G8_G9_G10_G11_C G
left outer join staging.SETLEAF L
on GroupCode10 = L.SETNAME
inner join staging.SETHEADERT T
on L.SETNAME = T.SETNAME



insert into #G1
(GroupCode, GroupDesc, GroupLevel, GroupCode1, GroupDesc1, GroupLevel1, GroupCode2, GroupDesc2, GroupLevel2, 
GroupCode3, GroupDesc3, GroupLevel3, GroupCode4, GroupDesc4, GroupLevel4, GroupCode5, GroupDesc5, GroupLevel5, 
GroupCode6, GroupDesc6, GroupLevel6, GroupCode7, GroupDesc7, GroupLevel7, GroupCode8, GroupDesc8, GroupLevel8, 
GroupCode9, GroupDesc9, GroupLevel9, GroupCode10, GroupDesc10, GroupLevel10, ChildCode, SE, SU, 
LeafSeq, FromCostCentre, ToCostCentre, GroupDescription)
select G.*, L.SEQNR LeafSeq, VALFROM FromCostCentre, VALTO ToCostCentre, T.DESCRIPT GroupDescription
from #G1_G2_G3_G4_G5_G6_G7_G8_G9_G10_G11_C G
left outer join staging.SETLEAF L
on GroupCode9 = L.SETNAME
inner join staging.SETHEADERT T
on L.SETNAME = T.SETNAME

insert into #G1
(GroupCode, GroupDesc, GroupLevel, GroupCode1, GroupDesc1, GroupLevel1, GroupCode2, GroupDesc2, GroupLevel2, 
GroupCode3, GroupDesc3, GroupLevel3, GroupCode4, GroupDesc4, GroupLevel4, GroupCode5, GroupDesc5, GroupLevel5, 
GroupCode6, GroupDesc6, GroupLevel6, GroupCode7, GroupDesc7, GroupLevel7, GroupCode8, GroupDesc8, GroupLevel8, 
GroupCode9, GroupDesc9, GroupLevel9, GroupCode10, GroupDesc10, GroupLevel10, ChildCode, SE, SU, 
LeafSeq, FromCostCentre, ToCostCentre, GroupDescription)
select G.*, L.SEQNR LeafSeq, VALFROM FromCostCentre, VALTO ToCostCentre, T.DESCRIPT GroupDescription
from #G1_G2_G3_G4_G5_G6_G7_G8_G9_G10_G11_C G
left outer join staging.SETLEAF L
on GroupCode8 = L.SETNAME
inner join staging.SETHEADERT T
on L.SETNAME = T.SETNAME

insert into #G1
(GroupCode, GroupDesc, GroupLevel, GroupCode1, GroupDesc1, GroupLevel1, GroupCode2, GroupDesc2, GroupLevel2, 
GroupCode3, GroupDesc3, GroupLevel3, GroupCode4, GroupDesc4, GroupLevel4, GroupCode5, GroupDesc5, GroupLevel5, 
GroupCode6, GroupDesc6, GroupLevel6, GroupCode7, GroupDesc7, GroupLevel7, GroupCode8, GroupDesc8, GroupLevel8, 
GroupCode9, GroupDesc9, GroupLevel9, GroupCode10, GroupDesc10, GroupLevel10, ChildCode, SE, SU, 
LeafSeq, FromCostCentre, ToCostCentre, GroupDescription)
select G.*, L.SEQNR LeafSeq, VALFROM FromCostCentre, VALTO ToCostCentre, T.DESCRIPT GroupDescription
from #G1_G2_G3_G4_G5_G6_G7_G8_G9_G10_G11_C G
left outer join staging.SETLEAF L
on GroupCode7 = L.SETNAME
inner join staging.SETHEADERT T
on L.SETNAME = T.SETNAME

insert into #G1
(GroupCode, GroupDesc, GroupLevel, GroupCode1, GroupDesc1, GroupLevel1, GroupCode2, GroupDesc2, GroupLevel2, 
GroupCode3, GroupDesc3, GroupLevel3, GroupCode4, GroupDesc4, GroupLevel4, GroupCode5, GroupDesc5, GroupLevel5, 
GroupCode6, GroupDesc6, GroupLevel6, GroupCode7, GroupDesc7, GroupLevel7, GroupCode8, GroupDesc8, GroupLevel8, 
GroupCode9, GroupDesc9, GroupLevel9, GroupCode10, GroupDesc10, GroupLevel10, ChildCode, SE, SU, 
LeafSeq, FromCostCentre, ToCostCentre, GroupDescription)
select G.*, L.SEQNR LeafSeq, VALFROM FromCostCentre, VALTO ToCostCentre, T.DESCRIPT GroupDescription
from #G1_G2_G3_G4_G5_G6_G7_G8_G9_G10_G11_C G
left outer join staging.SETLEAF L
on GroupCode6 = L.SETNAME
inner join staging.SETHEADERT T
on L.SETNAME = T.SETNAME

insert into #G1
(GroupCode, GroupDesc, GroupLevel, GroupCode1, GroupDesc1, GroupLevel1, GroupCode2, GroupDesc2, GroupLevel2, 
GroupCode3, GroupDesc3, GroupLevel3, GroupCode4, GroupDesc4, GroupLevel4, GroupCode5, GroupDesc5, GroupLevel5, 
GroupCode6, GroupDesc6, GroupLevel6, GroupCode7, GroupDesc7, GroupLevel7, GroupCode8, GroupDesc8, GroupLevel8, 
GroupCode9, GroupDesc9, GroupLevel9, GroupCode10, GroupDesc10, GroupLevel10, ChildCode, SE, SU, 
LeafSeq, FromCostCentre, ToCostCentre, GroupDescription)
select G.*, L.SEQNR LeafSeq, VALFROM FromCostCentre, VALTO ToCostCentre, T.DESCRIPT GroupDescription
from #G1_G2_G3_G4_G5_G6_G7_G8_G9_G10_G11_C G
left outer join staging.SETLEAF L
on GroupCode5 = L.SETNAME
inner join staging.SETHEADERT T
on L.SETNAME = T.SETNAME

insert into #G1
(GroupCode, GroupDesc, GroupLevel, GroupCode1, GroupDesc1, GroupLevel1, GroupCode2, GroupDesc2, GroupLevel2, 
GroupCode3, GroupDesc3, GroupLevel3, GroupCode4, GroupDesc4, GroupLevel4, GroupCode5, GroupDesc5, GroupLevel5, 
GroupCode6, GroupDesc6, GroupLevel6, GroupCode7, GroupDesc7, GroupLevel7, GroupCode8, GroupDesc8, GroupLevel8, 
GroupCode9, GroupDesc9, GroupLevel9, GroupCode10, GroupDesc10, GroupLevel10, ChildCode, SE, SU, 
LeafSeq, FromCostCentre, ToCostCentre, GroupDescription)
select G.*, L.SEQNR LeafSeq, VALFROM FromCostCentre, VALTO ToCostCentre, T.DESCRIPT GroupDescription
from #G1_G2_G3_G4_G5_G6_G7_G8_G9_G10_G11_C G
left outer join staging.SETLEAF L
on GroupCode4 = L.SETNAME
inner join staging.SETHEADERT T
on L.SETNAME = T.SETNAME

insert into #G1
(GroupCode, GroupDesc, GroupLevel, GroupCode1, GroupDesc1, GroupLevel1, GroupCode2, GroupDesc2, GroupLevel2, 
GroupCode3, GroupDesc3, GroupLevel3, GroupCode4, GroupDesc4, GroupLevel4, GroupCode5, GroupDesc5, GroupLevel5, 
GroupCode6, GroupDesc6, GroupLevel6, GroupCode7, GroupDesc7, GroupLevel7, GroupCode8, GroupDesc8, GroupLevel8, 
GroupCode9, GroupDesc9, GroupLevel9, GroupCode10, GroupDesc10, GroupLevel10, ChildCode, SE, SU, 
LeafSeq, FromCostCentre, ToCostCentre, GroupDescription)
select G.*, L.SEQNR LeafSeq, VALFROM FromCostCentre, VALTO ToCostCentre, T.DESCRIPT GroupDescription
from #G1_G2_G3_G4_G5_G6_G7_G8_G9_G10_G11_C G
left outer join staging.SETLEAF L
on GroupCode3 = L.SETNAME
inner join staging.SETHEADERT T
on L.SETNAME = T.SETNAME

insert into #G1
(GroupCode, GroupDesc, GroupLevel, GroupCode1, GroupDesc1, GroupLevel1, GroupCode2, GroupDesc2, GroupLevel2, 
GroupCode3, GroupDesc3, GroupLevel3, GroupCode4, GroupDesc4, GroupLevel4, GroupCode5, GroupDesc5, GroupLevel5, 
GroupCode6, GroupDesc6, GroupLevel6, GroupCode7, GroupDesc7, GroupLevel7, GroupCode8, GroupDesc8, GroupLevel8, 
GroupCode9, GroupDesc9, GroupLevel9, GroupCode10, GroupDesc10, GroupLevel10, ChildCode, SE, SU, 
LeafSeq, FromCostCentre, ToCostCentre, GroupDescription)
select G.*, L.SEQNR LeafSeq, VALFROM FromCostCentre, VALTO ToCostCentre, T.DESCRIPT GroupDescription
from #G1_G2_G3_G4_G5_G6_G7_G8_G9_G10_G11_C G
left outer join staging.SETLEAF L
on GroupCode2 = L.SETNAME
inner join staging.SETHEADERT T
on L.SETNAME = T.SETNAME

insert into #G1
(GroupCode, GroupDesc, GroupLevel, GroupCode1, GroupDesc1, GroupLevel1, GroupCode2, GroupDesc2, GroupLevel2, 
GroupCode3, GroupDesc3, GroupLevel3, GroupCode4, GroupDesc4, GroupLevel4, GroupCode5, GroupDesc5, GroupLevel5, 
GroupCode6, GroupDesc6, GroupLevel6, GroupCode7, GroupDesc7, GroupLevel7, GroupCode8, GroupDesc8, GroupLevel8, 
GroupCode9, GroupDesc9, GroupLevel9, GroupCode10, GroupDesc10, GroupLevel10, ChildCode, SE, SU, 
LeafSeq, FromCostCentre, ToCostCentre, GroupDescription)
select G.*, L.SEQNR LeafSeq, VALFROM FromCostCentre, VALTO ToCostCentre, T.DESCRIPT GroupDescription
from #G1_G2_G3_G4_G5_G6_G7_G8_G9_G10_G11_C G
left outer join staging.SETLEAF L
on GroupCode1 = L.SETNAME
inner join staging.SETHEADERT T
on L.SETNAME = T.SETNAME

insert into #G1
(GroupCode, GroupDesc, GroupLevel, GroupCode1, GroupDesc1, GroupLevel1, GroupCode2, GroupDesc2, GroupLevel2, 
GroupCode3, GroupDesc3, GroupLevel3, GroupCode4, GroupDesc4, GroupLevel4, GroupCode5, GroupDesc5, GroupLevel5, 
GroupCode6, GroupDesc6, GroupLevel6, GroupCode7, GroupDesc7, GroupLevel7, GroupCode8, GroupDesc8, GroupLevel8, 
GroupCode9, GroupDesc9, GroupLevel9, GroupCode10, GroupDesc10, GroupLevel10, ChildCode, SE, SU, 
LeafSeq, FromCostCentre, ToCostCentre, GroupDescription)
select G.*, L.SEQNR LeafSeq, VALFROM FromCostCentre, VALTO ToCostCentre, T.DESCRIPT GroupDescription
from #G1_G2_G3_G4_G5_G6_G7_G8_G9_G10_G11_C G
left outer join staging.SETLEAF L
on GroupCode = L.SETNAME
inner join staging.SETHEADERT T
on L.SETNAME = T.SETNAME
select *
into dbo.CCGRoup1
from #G1

select *
into dbo.CCGroup0
from #G1_G2_G3_G4_G5_G6_G7_G8_G9_G10_G11_C G

select Distinct L.SETNAME GroupCode, H.DESCRIPT GroupName, SEQNR, VALFROM, VALTO
into #Leaf
from staging.SETLEAF L
left outer join staging.SETHEADERT H
    on L.SETNAME = H.SETNAME
   and L.SETCLASS = H.SETCLASS
   and L.SUBCLASS = H.SUBCLASS
where L.SETCLASS  =   '0101'
  and L.SUBCLASS  =   'IM01'


update GroupDesc2 

select *
from #G1_G2_G3_G4_G5_G6_G7_G8_G9_G10_G11_C G
where GroupCode1 is null
select G.*,  H.DESCRIPT GroupDesc11, N.SEQNR GroupLevel11,
        N.SUBSETNAME ChildCode1
from #G1_G2_G3_G4_G5_G6_G7_G8_G9_G10_G11_C G
left outer join staging.SETNODE N
   on   G.GroupCode10 =   N.SETNAME
  and   G.[SE]  =   N.SETCLASS
  and   G.[SU]  =   N.SUBCLASS
left outer join staging.SETHEADERT H
    on N.SETNAME = H.SETNAME
   and N.SETCLASS = H.SETCLASS
   and N.SUBCLASS = H.SUBCLASS
where N.SUBSETNAME = G.ChildCode




select SETNAME Parent, VALFROM, VALTO, SEQNR
into #CostCentres
from staging.SETLEAF
where SETCLASS  =   '0101'
  and SUBCLASS  =   'IM01'
and VALFROM <> VALTO
order by SEQNR

select Parent, VALFROM, VALTO, SEQNR, KOSTL, KTEXT 
from staging.CSKT T
cross join #CostCentres CC
where T.KOSTL between VALFROM and VALTO
and Parent = 'COAL_HR'

select *
from staging.SETNODE 
where SUBSETNAME = 'COAL_HR'

select *
from staging.SETNODE 
where SUBSETNAME = 'HUMANREC'

select *
from staging.SETNODE 
where SETNAME = 'EXX_REP'

select *
from staging.SETHEADERT 
where SETNAME = 'EXX_REP'


select *
from staging.SETLEAF 
where SETNAME = 'HUMANREC' 





select *
from staging.CSKT
where KOSTL between 'CBML02' and	'CBML08'

--drop table #1
select distinct GroupCode, GroupDesc
into #1
from #Grp1
--drop table  #2
select    [A].GroupCode, GroupDesc,  H.SETNAME GroupCode1, H.DESCRIPT GroupDesc1, 
            N.SEQNR HeirLevel1, 
            N.SUBSETNAME ChildCode1,
            N.SETCLASS [SE1],
            N.SUBCLASS [SU1]
--into        #2
from        staging.SETHEADERT H
inner join  staging.SETNODE N
   on       H.SETNAME   =   N.SETNAME
  and       H.SETCLASS  =   N.SETCLASS
  and       H.SUBCLASS  =   N.SUBCLASS
inner join  #1 [A]
   on       [A].[GroupCode] = N.SETNAME
where       N.SETCLASS  =   '0101'
  and       N.SUBCLASS  =   'IM01'

select [A].GroupCode, [A].GroupDesc, [A].ChildCode1, Null as ChildName1, N.SEQNR , N.SUBSETNAME ChildCode2
into #3
from #2 [A]
inner join staging.SETNODE N
on N.SETNAME = [A].ChildCode1

select  [A].GroupCode, [A].GroupDesc, 
        [A].ChildCode1, [A].ChildName1, 
        [A].SEQNR SEQNR2 , [A].ChildCode2, Null as ChildName2,
        N.SEQNR SEQNR3 , N.SUBSETNAME ChildCode3
into #4
from #3 [A]
inner join staging.SETNODE N
on N.SETNAME = [A].ChildCode1

select  [A].GroupCode, [A].GroupDesc, 
        [A].ChildCode1, [A].ChildName1, 
        [A].ChildCode2, [A].ChildName2, [A].SEQNR2,
        [A].SEQNR3 , [A].ChildCode3, Null as ChildName3,
        N.SEQNR SEQNR4 , N.SUBSETNAME ChildCode4
into  #5
from #4 [A]
inner join staging.SETNODE N
on N.SETNAME = [A].ChildCode2

select  [A].GroupCode, [A].GroupDesc, 
        [A].ChildCode1, [A].ChildName1, 
        [A].ChildCode2, [A].ChildName2, [A].SEQNR2,
        [A].SEQNR3 , [A].ChildCode3, [A].ChildName3,
        [A].SEQNR4 , [A].ChildCode4, null as ChildName4,
        N.SEQNR SEQNR5 , N.SUBSETNAME ChildCode5
into #6
from #5 [A]
inner join staging.SETNODE N
on N.SETNAME = [A].ChildCode3
--drop table #7
select  [A].GroupCode, [A].GroupDesc, 
        [A].ChildCode1, [A].ChildName1, 
        [A].ChildCode2, [A].ChildName2, [A].SEQNR2,
        [A].SEQNR3 , [A].ChildCode3, [A].ChildName3,
        [A].SEQNR4 , [A].ChildCode4, [A].ChildName4,
        [A].SEQNR5 , [A].ChildCode5, null ChildName5,
        N.SEQNR SEQNR6 , N.SUBSETNAME ChildCode6
into #7
from #6 [A]
inner join staging.SETNODE N
on N.SETNAME = [A].ChildCode4

select  [A].GroupCode, [A].GroupDesc, 
        [A].ChildCode1, [A].ChildName1, 
        [A].ChildCode2, [A].ChildName2, [A].SEQNR2,
        [A].SEQNR3 , [A].ChildCode3, [A].ChildName3,
        [A].SEQNR4 , [A].ChildCode4, [A].ChildName4,
        [A].SEQNR5 , [A].ChildCode5, [A].ChildName5,
        [A].SEQNR6 , [A].ChildCode6, null ChildName6,
        N.SEQNR SEQNR7 , N.SUBSETNAME ChildCode7
into #8
from #7 [A]
inner join staging.SETNODE N
on N.SETNAME = [A].ChildCode5

select  [A].GroupCode, [A].GroupDesc, 
        [A].ChildCode1, [A].ChildName1, 
        [A].ChildCode2, [A].ChildName2, [A].SEQNR2,
        [A].SEQNR3 , [A].ChildCode3, [A].ChildName3,
        [A].SEQNR4 , [A].ChildCode4, [A].ChildName4,
        [A].SEQNR5 , [A].ChildCode5, [A].ChildName5,
        [A].SEQNR6 , [A].ChildCode6, [A].ChildName6,
        [A].SEQNR7 , [A].ChildCode7, null ChlidName7,
        N.SEQNR SEQNR8 , N.SUBSETNAME ChildCode8
into #9
from #8 [A]
inner join staging.SETNODE N
on N.SETNAME = [A].ChildCode6

select  [A].GroupCode, [A].GroupDesc, 
        [A].ChildCode1, [A].ChildName1, 
        [A].ChildCode2, [A].ChildName2, [A].SEQNR2,
        [A].SEQNR3 , [A].ChildCode3, [A].ChildName3,
        [A].SEQNR4 , [A].ChildCode4, [A].ChildName4,
        [A].SEQNR5 , [A].ChildCode5, [A].ChildName5,
        [A].SEQNR6 , [A].ChildCode6, [A].ChildName6,
        [A].SEQNR7 , [A].ChildCode7, [A].ChlidName7,
        [A].SEQNR8 , [A].ChildCode8, null ChildName8,
        N.SEQNR SEQNR9 , N.SUBSETNAME ChildCode9

from #9 [A]
inner join staging.SETNODE N
on N.SETNAME = [A].ChildCode7





select    [A].*,  H.SETNAME GroupCode2,  
            N.SEQNR HeirLevel2, 
            N.SUBSETNAME ChildCode2,
            N.SETCLASS [SE2],
            N.SUBCLASS [SU2]

from        staging.SETHEADERT H
inner join  staging.SETNODE N
   on       H.SETNAME   =   N.SETNAME
  and       H.SETCLASS  =   N.SETCLASS
  and       H.SUBCLASS  =   N.SUBCLASS
inner join  #2 [A]
   on       [A].[GroupCode] = N.SETNAME
where       N.SETCLASS  =   '0101'
  and       N.SUBCLASS  =   'IM01'
order by GroupCode, GroupCode1, H.SETNAME



select * from #G1_G2_G3_G4_G5_G6_G7_G8_G9_G10_C
where ChildCode is not null

select * from staging.SETHEADERT where SETNAME = 'G_1MEB33AA'
select * from staging.SETNODE where SUBSETNAME = 'G_1MEB33AA'
select * from staging.SETLEAF where SETNAME = 'G_1MEB33AA'