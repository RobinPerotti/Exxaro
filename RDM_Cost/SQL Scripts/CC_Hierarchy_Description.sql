set ansi_nulls on
go

set quoted_identifier on
go

create view [raw].[CC_Hierarchy_Description]
as
with CTE as
(select distinct	B.[MANDT],
					HIERARCHY_NAME, 
					parent,
					[GROUP_NODE],
					[COST_CENTER],
					[LEVEL] ,
					[CONTROLLING_AREA],
					[DESCRIPT]
from				[raw].[SETHEADERT] A
right join			[raw].[CC_Hierarchy] B 
   on				A.[MANDT]		= B.[MANDT] 
  and				A.SETNAME		= isnull([GROUP_NODE], [COST_CENTER])
where				[LEVEL]			!= '1' 
union
select				B.[MANDT],
					HIERARCHY_NAME,
					[Parent],
					[GROUP_NODE],
					[COST_CENTER],
					[LEVEL] ,
					[CONTROLLING_AREA],
					[DESCRIPT]
from				[raw].[SETHEADERT] A
right join			[raw].[CC_HIERARCHY] B 
   on				A.[MANDT]		= B.[MANDT] 
  and				A.SETNAME		= isnull([GROUP_NODE], [COST_CENTER])
where				[LEVEL]			= '1' 
  and				SETCLASS		= '0101'
)

select distinct	A.*,B.[LTEXT],
				isnull([GROUP_NODE], [COST_CENTER]) [LEVEL_NODE],
				isnull([DESCRIPT], B.[LTEXT]) [LEVEL_NODE_DESCRIPTION]
from			CTE A
left join		(select * 
				from	[raw].[CSKT] 
				where	DatBI		= '9999-12-31') B 
   on			isnull([GROUP_NODE], [COST_CENTER]) = B.KOSTL
  and			A.[CONTROLLING_AREA]				= B.KOKRS
  and			A.[MANDT]							= B.[MANDT] 

go


