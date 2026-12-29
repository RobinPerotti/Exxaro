create function staging.ft_GetCostCenterHeirarchyS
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



/****** Object:  View [dbo].[uvw_CC_HIERARCHY_All_BU]    Script Date: 2026/06/04 2:32:45 AM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO








With CTE as
(
SELECT  B.[MANDT],
		[Parent],
		[GROUP_NODE],
		[COST_CENTER],
		[LEVEL] ,
		[CONTROLLING_AREA],
      [DESCRIPT]
  FROM [staging].[SETHEADERT] A
  right join [staging].[CostCenter_CC] B on A.[MANDT] = B.[MANDT] and A.SETNAME = isnull([GROUP_NODE], [COST_CENTER])
  where LEVEL != '1' 
  UNION
  SELECT  B.[MANDT],
		[Parent],
		[GROUP_NODE],
		[COST_CENTER],
		[LEVEL] ,
		[CONTROLLING_AREA],
      [DESCRIPT]
  FROM [staging].[SETHEADERT] A
  right join [staging].[CostCenter_CC] B on A.[MANDT] = B.[MANDT] and A.SETNAME = isnull([GROUP_NODE], [COST_CENTER])
  WHERE  
  LEVEL  = '1' 
  AND SETCLASS = '0101'
)
Select A.*,B.[LTEXT],
		isnull([GROUP_NODE], [COST_CENTER]) [LEVEL_NODE],
		isnull([DESCRIPT], B.[LTEXT]) [LEVEL_NODE_DESCRIPTION]
		from CTE A
		left join staging.CSKT B on isnull([GROUP_NODE], [COST_CENTER]) = B.KOSTL
						  and A.[CONTROLLING_AREA] = B.KOKRS
						  and A.[MANDT] = B.[MANDT] 
	

GO


