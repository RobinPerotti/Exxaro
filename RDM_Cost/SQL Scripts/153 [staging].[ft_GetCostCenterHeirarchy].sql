set ansi_nulls on
go

set quoted_identifier on
go

create function [staging].[ft_GetCostCenterHeirarchy]
()
returns table
as
return
(
	with CTE as
		(
		select	B.[MANDT],
				[Parent],
				[GROUP_NODE],
				[COST_CENTER],
				[LEVEL] ,
				[CONTROLLING_AREA],
				[DESCRIPT]
		from	[staging].[SETHEADERT] A
		right join [staging].[CostCenter_CC] B 
			on	A.[MANDT]	= B.[MANDT] 
			and A.SETNAME	= isnull([GROUP_NODE], [COST_CENTER])
		where	[LEVEL] != '1' 
		union
		select  B.[MANDT],
				[Parent],
				[GROUP_NODE],
				[COST_CENTER],
				[LEVEL] ,
				[CONTROLLING_AREA],
				[DESCRIPT]
		from	[staging].[SETHEADERT] A
		right join [staging].[CostCenter_CC] B 
			on	A.[MANDT]	= B.[MANDT] 
			and A.SETNAME	= isnull([GROUP_NODE], [COST_CENTER])
		where	[LEVEL]		= '1' 
			and SETCLASS	= '0101'
		)
		select	A.*,
				B.[LTEXT],
				isnull([GROUP_NODE], [COST_CENTER]) [LEVEL_NODE],
				isnull([DESCRIPT], B.[LTEXT]) [LEVEL_NODE_DESCRIPTION]
		from	CTE A
		left join staging.CSKT B 
			on	isnull([GROUP_NODE], [COST_CENTER]) = B.KOSTL
			and A.[CONTROLLING_AREA]				= B.KOKRS
			and A.[MANDT]							= B.[MANDT] 
)

go


