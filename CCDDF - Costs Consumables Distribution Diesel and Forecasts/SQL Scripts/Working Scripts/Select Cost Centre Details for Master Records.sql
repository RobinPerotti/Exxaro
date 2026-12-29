select		case when S.BUKRS = 'BC01' then 'BEL'
				 when S.BUKRS = 'GG01' then 'GGC'
				 when S.BUKRS = 'LP01' then 'LPN'
				 when S.BUKRS = 'EMC1' then 'MAT'
				 else 'UNA' end [BU],
			S.BUKRS		CompanyCode,
			T.KOSTL		CostCentre,
			T.KTEXT		CostCentreDescription,
			S.KOSAR		CategoryCode,
			K.KTEXT		Category,
			S.OBJNR		ObjectNumber
into		#CCMaster
from		staging.CSKT T
inner join	staging.CSKS S
   on		T.KOSTL = S.KOSTL
inner join	staging.TKT05 K
   on		S.KOSAR = K.KOSAR
where		T.SPRAS	=	'E'

select distinct [BU], CostCentre
into #CCBU
from #CCMaster M

select CostCentre, count(*)
from #CCBU
group by CostCentre
order by count(*) desc


   
select distinct	L.SETNAME ParentGroup,
			L.SEQNR,
			VALFROM,
			VALTO
from staging.SETLEAF L
where SETCLASS = '0101'
  and SUBCLASS = 'IM01'
order by SETNAME, SEQNR, VALFROM, VALTO
  
  select * from staging.SETLEAF where SETNAME = 'ACCENTURE' order by SEQNR
  select * from #LeafList 

  order by VALFROM, VALTO, CostCentre
  select *
  from staging.CSKT
  where KOSTL  between '2EEEE' and '5STST'

select			L.ParentGroup,
				L.SequenceNo,
				K.CostCentre
from			(select distinct	[KOSTL] CostCentre 
				 from				[staging].[CSKT]
				) K
inner join		(select distinct	SETNAME	ParentGroup,
									SEQNR	SequenceNo,
									VALFROM	FromCC,
									VALTO	ToCC
				 from				[staging].[SETLEAF]
				 where				SETCLASS	=	'0101'
				   and				SUBCLASS	=	'IM01'
				 ) L 
   on			K.CostCentre		>=		L.FromCC 
  and			K.CostCentre		<=		L.ToCC
order by		L.ParentGroup, L.SequenceNo, K.CostCentre