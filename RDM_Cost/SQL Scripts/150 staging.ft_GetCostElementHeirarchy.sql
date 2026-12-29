create function staging.ft_GetCostElementHeirarchy
()
returns table
as
return
(
	with CTE as
		(select  B.[MANDT],
				[Parent],
				[GROUP_NODE],
				[COST_ELEMENT],
				[LEVEL] ,
				[CONTROLLING_AREA],
				[DESCRIPT]
		from (select * 
			  from	[staging].[SETHEADERT]  
			  where SETCLASS = '0102' 
			    and SUBCLASS = 'ISCO'
			 ) A
		right join [staging].[CostElementHierarchy] B 
			on	A.[MANDT] = B.[MANDT] 
			and A.SETNAME = isnull([GROUP_NODE], [COST_ELEMENT])
			)	select	A.*,
						B.[LTEXT],
						isnull([GROUP_NODE], [COST_ELEMENT]) [LEVEL_NODE],
						isnull([DESCRIPT], B.[LTEXT]) [LEVEL_NODE_DESCRIPTION]
				from CTE A
		left join (select * 
				   from		staging.CSKU B
		           where	SPRAS = 'E'
					 and	KTOPL = 'ISCO' 
				   ) B on	isnull([GROUP_NODE], [COST_ELEMENT])	= B.KSTAR
					   and	A.[CONTROLLING_AREA]					= B.KTOPL
					   and	A.[MANDT]								= B.[MANDT] 
);
go