USE [RDM_Finance]
GO

/****** Object:  View [staging].[CE_Hierarchy_Description]    Script Date: 2026/10/17 01:51:16 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO


create view [staging].[CE_Hierarchy_Description]
as
		with CTE as
		(
		select					B.[MANDT],
									[Parent],
									[GROUPNODE],
									[COSTELEMENT],
									[LEVEL] ,
									[CONTROLLINGAREA],
									[DESCRIPT]
		from						(select * from [staging].[SETHEADERT]  
		where						SETCLASS		=	'0102' 
		  and						SUBCLASS		=	'ISCO') A
		right outer join		[staging].[CostElement_Levels] B 
		   on						A.[MANDT]	=		B.[MANDT] 
		  and						A.SETNAME	=		isnull([GROUPNODE], [COSTELEMENT])
		)
		select		A.*,B.[LTEXT],
						isnull([GROUPNODE], [COSTELEMENT]) [LEVEL_NODE],
						isnull([DESCRIPT], B.[LTEXT]) [LEVEL_NODE_DESCRIPTION]
		from			CTE A
		left join  	(select		MANDT, SPRAS, KTOPL, KSTAR, KTEXT, LTEXT, MCTXT, LOADDATE
						 from			[staging].[CSKU] (nolock) B
		             where		SPRAS		=	'E'
							and		KTOPL		=	'ISCO'
						) B 
		   on			isnull([GROUPNODE], [COSTELEMENT])	= B.KSTAR
		  and			A.[CONTROLLINGAREA]						= B.KTOPL
		  and			A.[MANDT]									= B.[MANDT] 
	

GO

/****** Object:  View [staging].[CE_Hierarchy_Flat_Level]    Script Date: 2026/10/17 01:51:16 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO


create view  [staging].[CE_Hierarchy_Flat_Level]
as
		with CTE1
		as
		(
			select * from [staging].[CE_Hierarchy_Description] where [Level] = 1			
		),
		CTE2
		as
		(
			select * from [staging].[CE_Hierarchy_Description] where [Level] = 2
		),
		CTE3
		as
		(
			select * from [staging].[CE_Hierarchy_Description] where [Level] = 3
		),
		CTE4
		as
		(
			select * from [staging].[CE_Hierarchy_Description] where [Level] = 4
		),
		CTE5
		as
		(
			select * from [staging].[CE_Hierarchy_Description] where [Level] = 5
		),
		CTE6
		as
		(
			select * from [staging].[CE_Hierarchy_Description] where [Level] = 6
		),
		CTE7
		as
		(
			select * from [staging].[CE_Hierarchy_Description] where [Level] = 7
		),
		CTE8
		as
		(
			select * from [staging].[CE_Hierarchy_Description] where [Level] = 8
		),
		CTE9
		as
		(
			select * from [staging].[CE_Hierarchy_Description] where [Level] = 9
		),
		CTE10
		as
		(
			select * from [staging].[CE_Hierarchy_Description] where [Level] = 10
		),
		CTE11
		as
		(
			select * from [staging].[CE_Hierarchy_Description] where [Level] = 11
		)

select lvl1.[MANDT], lvl1.[CONTROLLINGAREA] , lvl1.[LEVEL_NODE], lvl1.[LEVEL_NODE] [LEVEL1], lvl1.[LEVEL_NODE_DESCRIPTION] [LEVEL1_DESCRIPTION],
			lvl2.[LEVEL_NODE] [LEVEL2], lvl2.[LEVEL_NODE_DESCRIPTION] [LEVEL2_DESCRIPTION],
			lvl3.[LEVEL_NODE] [LEVEL3], lvl3.[LEVEL_NODE_DESCRIPTION] [LEVEL3_DESCRIPTION],
			lvl4.[LEVEL_NODE] [LEVEL4], lvl4.[LEVEL_NODE_DESCRIPTION] [LEVEL4_DESCRIPTION],
			lvl5.[LEVEL_NODE] [LEVEL5], lvl5.[LEVEL_NODE_DESCRIPTION] [LEVEL5_DESCRIPTION],
			lvl6.[LEVEL_NODE] [LEVEL6], lvl6.[LEVEL_NODE_DESCRIPTION] [LEVEL6_DESCRIPTION],
			lvl7.[LEVEL_NODE] [LEVEL7], lvl7.[LEVEL_NODE_DESCRIPTION] [LEVEL7_DESCRIPTION],
			lvl8.[LEVEL_NODE] [LEVEL8], lvl8.[LEVEL_NODE_DESCRIPTION] [LEVEL8_DESCRIPTION],
			lvl9.[LEVEL_NODE] [LEVEL9], lvl9.[LEVEL_NODE_DESCRIPTION] [LEVEL9_DESCRIPTION],
			lvl10.[LEVEL_NODE] [LEVEL10], lvl10.[LEVEL_NODE_DESCRIPTION] [LEVEL10_DESCRIPTION],
			lvl11.[LEVEL_NODE] [LEVEL11], lvl11.[LEVEL_NODE_DESCRIPTION] [LEVEL11_DESCRIPTION]

from CTE1 lvl1
		left outer join CTE2 lvl2 on lvl1.[MANDT] =  lvl2.[MANDT] and lvl1.[LEVEL_NODE] = lvl2.[PARENT]
		left outer join CTE3 lvl3 on lvl2.[MANDT] =  lvl3.[MANDT] and lvl2.[LEVEL_NODE] = lvl3.[PARENT]
		left outer join CTE4 lvl4 on lvl3.[MANDT] =  lvl4.[MANDT] and lvl3.[LEVEL_NODE] = lvl4.[PARENT]
		left outer join CTE5 lvl5 on lvl4.[MANDT] =  lvl5.[MANDT] and lvl4.[LEVEL_NODE] = lvl5.[PARENT]
		left outer join CTE6 lvl6 on lvl5.[MANDT] =  lvl6.[MANDT] and lvl5.[LEVEL_NODE] = lvl6.[PARENT]
		left outer join CTE7 lvl7 on lvl6.[MANDT] =  lvl7.[MANDT] and lvl6.[LEVEL_NODE] = lvl7.[PARENT]
		left outer join CTE8 lvl8 on lvl7.[MANDT] =  lvl8.[MANDT] and lvl7.[LEVEL_NODE] = lvl8.[PARENT]
		left outer join CTE9 lvl9 on lvl8.[MANDT] =  lvl9.[MANDT] and lvl8.[LEVEL_NODE] = lvl9.[PARENT]
		left outer join CTE10 lvl10 on lvl9.[MANDT] =  lvl10.[MANDT] and lvl9.[LEVEL_NODE] = lvl10.[PARENT]
		left outer join CTE11 lvl11 on lvl10.[MANDT] =  lvl11.[MANDT] and lvl10.[LEVEL_NODE] = lvL11.[PARENT]
UNION ALL

select lvl1.[MANDT], lvl1.[CONTROLLINGAREA] , lvl2.[LEVEL_NODE], lvl1.[LEVEL_NODE] [LEVEL1], lvl1.[LEVEL_NODE_DESCRIPTION] [LEVEL1_DESCRIPTION],
			lvl2.[LEVEL_NODE] [LEVEL2], lvl2.[LEVEL_NODE_DESCRIPTION] [LEVEL2_DESCRIPTION],
			lvl3.[LEVEL_NODE] [LEVEL3], lvl3.[LEVEL_NODE_DESCRIPTION] [LEVEL3_DESCRIPTION],
			lvl4.[LEVEL_NODE] [LEVEL4], lvl4.[LEVEL_NODE_DESCRIPTION] [LEVEL4_DESCRIPTION],
			lvl5.[LEVEL_NODE] [LEVEL5], lvl5.[LEVEL_NODE_DESCRIPTION] [LEVEL5_DESCRIPTION],
			lvl6.[LEVEL_NODE] [LEVEL6], lvl6.[LEVEL_NODE_DESCRIPTION] [LEVEL6_DESCRIPTION],
			lvl7.[LEVEL_NODE] [LEVEL7], lvl7.[LEVEL_NODE_DESCRIPTION] [LEVEL7_DESCRIPTION],
			lvl8.[LEVEL_NODE] [LEVEL8], lvl8.[LEVEL_NODE_DESCRIPTION] [LEVEL8_DESCRIPTION],
			lvl9.[LEVEL_NODE] [LEVEL9], lvl9.[LEVEL_NODE_DESCRIPTION] [LEVEL9_DESCRIPTION],
			lvl10.[LEVEL_NODE] [LEVEL10], lvl10.[LEVEL_NODE_DESCRIPTION] [LEVEL10_DESCRIPTION],
			lvl11.[LEVEL_NODE] [LEVEL11], lvl11.[LEVEL_NODE_DESCRIPTION] [LEVEL11_DESCRIPTION]

from CTE1 lvl1
		left outer join CTE2 lvl2 on lvl1.[MANDT] =  lvl2.[MANDT] and lvl1.[LEVEL_NODE] = lvl2.[PARENT]
		left outer join CTE3 lvl3 on lvl2.[MANDT] =  lvl3.[MANDT] and lvl2.[LEVEL_NODE] = lvl3.[PARENT]
		left outer join CTE4 lvl4 on lvl3.[MANDT] =  lvl4.[MANDT] and lvl3.[LEVEL_NODE] = lvl4.[PARENT]
		left outer join CTE5 lvl5 on lvl4.[MANDT] =  lvl5.[MANDT] and lvl4.[LEVEL_NODE] = lvl5.[PARENT]
		left outer join CTE6 lvl6 on lvl5.[MANDT] =  lvl6.[MANDT] and lvl5.[LEVEL_NODE] = lvl6.[PARENT]
		left outer join CTE7 lvl7 on lvl6.[MANDT] =  lvl7.[MANDT] and lvl6.[LEVEL_NODE] = lvl7.[PARENT]
		left outer join CTE8 lvl8 on lvl7.[MANDT] =  lvl8.[MANDT] and lvl7.[LEVEL_NODE] = lvl8.[PARENT]
		left outer join CTE9 lvl9 on lvl8.[MANDT] =  lvl9.[MANDT] and lvl8.[LEVEL_NODE] = lvl9.[PARENT]
		left outer join CTE10 lvl10 on lvl9.[MANDT] =  lvl10.[MANDT] and lvl9.[LEVEL_NODE] = lvl10.[PARENT]
		left outer join CTE11 lvl11 on lvl10.[MANDT] =  lvl11.[MANDT] and lvl10.[LEVEL_NODE] = lvL11.[PARENT]
	where lvl2.[Level] = 2
	UNION ALL

select lvl1.[MANDT], lvl1.[CONTROLLINGAREA] , lvl3.[LEVEL_NODE], lvl1.[LEVEL_NODE] [LEVEL1], lvl1.[LEVEL_NODE_DESCRIPTION] [LEVEL1_DESCRIPTION],
			lvl2.[LEVEL_NODE] [LEVEL2], lvl2.[LEVEL_NODE_DESCRIPTION] [LEVEL2_DESCRIPTION],
			lvl3.[LEVEL_NODE] [LEVEL3], lvl3.[LEVEL_NODE_DESCRIPTION] [LEVEL3_DESCRIPTION],
			lvl4.[LEVEL_NODE] [LEVEL4], lvl4.[LEVEL_NODE_DESCRIPTION] [LEVEL4_DESCRIPTION],
			lvl5.[LEVEL_NODE] [LEVEL5], lvl5.[LEVEL_NODE_DESCRIPTION] [LEVEL5_DESCRIPTION],
			lvl6.[LEVEL_NODE] [LEVEL6], lvl6.[LEVEL_NODE_DESCRIPTION] [LEVEL6_DESCRIPTION],
			lvl7.[LEVEL_NODE] [LEVEL7], lvl7.[LEVEL_NODE_DESCRIPTION] [LEVEL7_DESCRIPTION],
			lvl8.[LEVEL_NODE] [LEVEL8], lvl8.[LEVEL_NODE_DESCRIPTION] [LEVEL8_DESCRIPTION],
			lvl9.[LEVEL_NODE] [LEVEL9], lvl9.[LEVEL_NODE_DESCRIPTION] [LEVEL9_DESCRIPTION],
			lvl10.[LEVEL_NODE] [LEVEL10], lvl10.[LEVEL_NODE_DESCRIPTION] [LEVEL10_DESCRIPTION],
			lvl11.[LEVEL_NODE] [LEVEL11], lvl11.[LEVEL_NODE_DESCRIPTION] [LEVEL11_DESCRIPTION]

from CTE1 lvl1
		left outer join CTE2 lvl2 on lvl1.[MANDT] =  lvl2.[MANDT] and lvl1.[LEVEL_NODE] = lvl2.[PARENT]
		left outer join CTE3 lvl3 on lvl2.[MANDT] =  lvl3.[MANDT] and lvl2.[LEVEL_NODE] = lvl3.[PARENT]
		left outer join CTE4 lvl4 on lvl3.[MANDT] =  lvl4.[MANDT] and lvl3.[LEVEL_NODE] = lvl4.[PARENT]
		left outer join CTE5 lvl5 on lvl4.[MANDT] =  lvl5.[MANDT] and lvl4.[LEVEL_NODE] = lvl5.[PARENT]
		left outer join CTE6 lvl6 on lvl5.[MANDT] =  lvl6.[MANDT] and lvl5.[LEVEL_NODE] = lvl6.[PARENT]
		left outer join CTE7 lvl7 on lvl6.[MANDT] =  lvl7.[MANDT] and lvl6.[LEVEL_NODE] = lvl7.[PARENT]
		left outer join CTE8 lvl8 on lvl7.[MANDT] =  lvl8.[MANDT] and lvl7.[LEVEL_NODE] = lvl8.[PARENT]
		left outer join CTE9 lvl9 on lvl8.[MANDT] =  lvl9.[MANDT] and lvl8.[LEVEL_NODE] = lvl9.[PARENT]
		left outer join CTE10 lvl10 on lvl9.[MANDT] =  lvl10.[MANDT] and lvl9.[LEVEL_NODE] = lvl10.[PARENT]
		left outer join CTE11 lvl11 on lvl10.[MANDT] =  lvl11.[MANDT] and lvl10.[LEVEL_NODE] = lvL11.[PARENT]
	where lvl3.[Level] = 3

UNION ALL

select lvl1.[MANDT], lvl1.[CONTROLLINGAREA] , lvl4.[LEVEL_NODE], lvl1.[LEVEL_NODE] [LEVEL1], lvl1.[LEVEL_NODE_DESCRIPTION] [LEVEL1_DESCRIPTION],
			lvl2.[LEVEL_NODE] [LEVEL2], lvl2.[LEVEL_NODE_DESCRIPTION] [LEVEL2_DESCRIPTION],
			lvl3.[LEVEL_NODE] [LEVEL3], lvl3.[LEVEL_NODE_DESCRIPTION] [LEVEL3_DESCRIPTION],
			lvl4.[LEVEL_NODE] [LEVEL4], lvl4.[LEVEL_NODE_DESCRIPTION] [LEVEL4_DESCRIPTION],
			lvl5.[LEVEL_NODE] [LEVEL5], lvl5.[LEVEL_NODE_DESCRIPTION] [LEVEL5_DESCRIPTION],
			lvl6.[LEVEL_NODE] [LEVEL6], lvl6.[LEVEL_NODE_DESCRIPTION] [LEVEL6_DESCRIPTION],
			lvl7.[LEVEL_NODE] [LEVEL7], lvl7.[LEVEL_NODE_DESCRIPTION] [LEVEL7_DESCRIPTION],
			lvl8.[LEVEL_NODE] [LEVEL8], lvl8.[LEVEL_NODE_DESCRIPTION] [LEVEL8_DESCRIPTION],
			lvl9.[LEVEL_NODE] [LEVEL9], lvl9.[LEVEL_NODE_DESCRIPTION] [LEVEL9_DESCRIPTION],
			lvl10.[LEVEL_NODE] [LEVEL10], lvl10.[LEVEL_NODE_DESCRIPTION] [LEVEL10_DESCRIPTION],
			lvl11.[LEVEL_NODE] [LEVEL11], lvl11.[LEVEL_NODE_DESCRIPTION] [LEVEL11_DESCRIPTION]

from CTE1 lvl1
		left outer join CTE2 lvl2 on lvl1.[MANDT] =  lvl2.[MANDT] and lvl1.[LEVEL_NODE] = lvl2.[PARENT]
		left outer join CTE3 lvl3 on lvl2.[MANDT] =  lvl3.[MANDT] and lvl2.[LEVEL_NODE] = lvl3.[PARENT]
		left outer join CTE4 lvl4 on lvl3.[MANDT] =  lvl4.[MANDT] and lvl3.[LEVEL_NODE] = lvl4.[PARENT]
		left outer join CTE5 lvl5 on lvl4.[MANDT] =  lvl5.[MANDT] and lvl4.[LEVEL_NODE] = lvl5.[PARENT]
		left outer join CTE6 lvl6 on lvl5.[MANDT] =  lvl6.[MANDT] and lvl5.[LEVEL_NODE] = lvl6.[PARENT]
		left outer join CTE7 lvl7 on lvl6.[MANDT] =  lvl7.[MANDT] and lvl6.[LEVEL_NODE] = lvl7.[PARENT]
		left outer join CTE8 lvl8 on lvl7.[MANDT] =  lvl8.[MANDT] and lvl7.[LEVEL_NODE] = lvl8.[PARENT]
		left outer join CTE9 lvl9 on lvl8.[MANDT] =  lvl9.[MANDT] and lvl8.[LEVEL_NODE] = lvl9.[PARENT]
		left outer join CTE10 lvl10 on lvl9.[MANDT] =  lvl10.[MANDT] and lvl9.[LEVEL_NODE] = lvl10.[PARENT]
		left outer join CTE11 lvl11 on lvl10.[MANDT] =  lvl11.[MANDT] and lvl10.[LEVEL_NODE] = lvL11.[PARENT]
	where lvl4.[Level] = 4

UNION ALL

select lvl1.[MANDT], lvl1.[CONTROLLINGAREA] , lvl5.[LEVEL_NODE], lvl1.[LEVEL_NODE] [LEVEL1], lvl1.[LEVEL_NODE_DESCRIPTION] [LEVEL1_DESCRIPTION],
			lvl2.[LEVEL_NODE] [LEVEL2], lvl2.[LEVEL_NODE_DESCRIPTION] [LEVEL2_DESCRIPTION],
			lvl3.[LEVEL_NODE] [LEVEL3], lvl3.[LEVEL_NODE_DESCRIPTION] [LEVEL3_DESCRIPTION],
			lvl4.[LEVEL_NODE] [LEVEL4], lvl4.[LEVEL_NODE_DESCRIPTION] [LEVEL4_DESCRIPTION],
			lvl5.[LEVEL_NODE] [LEVEL5], lvl5.[LEVEL_NODE_DESCRIPTION] [LEVEL5_DESCRIPTION],
			lvl6.[LEVEL_NODE] [LEVEL6], lvl6.[LEVEL_NODE_DESCRIPTION] [LEVEL6_DESCRIPTION],
			lvl7.[LEVEL_NODE] [LEVEL7], lvl7.[LEVEL_NODE_DESCRIPTION] [LEVEL7_DESCRIPTION],
			lvl8.[LEVEL_NODE] [LEVEL8], lvl8.[LEVEL_NODE_DESCRIPTION] [LEVEL8_DESCRIPTION],
			lvl9.[LEVEL_NODE] [LEVEL9], lvl9.[LEVEL_NODE_DESCRIPTION] [LEVEL9_DESCRIPTION],
			lvl10.[LEVEL_NODE] [LEVEL10], lvl10.[LEVEL_NODE_DESCRIPTION] [LEVEL10_DESCRIPTION],
			lvl11.[LEVEL_NODE] [LEVEL11], lvl11.[LEVEL_NODE_DESCRIPTION] [LEVEL11_DESCRIPTION]

from CTE1 lvl1
		left outer join CTE2 lvl2 on lvl1.[MANDT] =  lvl2.[MANDT] and lvl1.[LEVEL_NODE] = lvl2.[PARENT]
		left outer join CTE3 lvl3 on lvl2.[MANDT] =  lvl3.[MANDT] and lvl2.[LEVEL_NODE] = lvl3.[PARENT]
		left outer join CTE4 lvl4 on lvl3.[MANDT] =  lvl4.[MANDT] and lvl3.[LEVEL_NODE] = lvl4.[PARENT]
		left outer join CTE5 lvl5 on lvl4.[MANDT] =  lvl5.[MANDT] and lvl4.[LEVEL_NODE] = lvl5.[PARENT]
		left outer join CTE6 lvl6 on lvl5.[MANDT] =  lvl6.[MANDT] and lvl5.[LEVEL_NODE] = lvl6.[PARENT]
		left outer join CTE7 lvl7 on lvl6.[MANDT] =  lvl7.[MANDT] and lvl6.[LEVEL_NODE] = lvl7.[PARENT]
		left outer join CTE8 lvl8 on lvl7.[MANDT] =  lvl8.[MANDT] and lvl7.[LEVEL_NODE] = lvl8.[PARENT]
		left outer join CTE9 lvl9 on lvl8.[MANDT] =  lvl9.[MANDT] and lvl8.[LEVEL_NODE] = lvl9.[PARENT]
		left outer join CTE10 lvl10 on lvl9.[MANDT] =  lvl10.[MANDT] and lvl9.[LEVEL_NODE] = lvl10.[PARENT]
		left outer join CTE11 lvl11 on lvl10.[MANDT] =  lvl11.[MANDT] and lvl10.[LEVEL_NODE] = lvL11.[PARENT]
	where lvl5.[Level] = 5

UNION ALL

select lvl1.[MANDT], lvl1.[CONTROLLINGAREA] , lvl6.[LEVEL_NODE], lvl1.[LEVEL_NODE] [LEVEL1], lvl1.[LEVEL_NODE_DESCRIPTION] [LEVEL1_DESCRIPTION],
			lvl2.[LEVEL_NODE] [LEVEL2], lvl2.[LEVEL_NODE_DESCRIPTION] [LEVEL2_DESCRIPTION],
			lvl3.[LEVEL_NODE] [LEVEL3], lvl3.[LEVEL_NODE_DESCRIPTION] [LEVEL3_DESCRIPTION],
			lvl4.[LEVEL_NODE] [LEVEL4], lvl4.[LEVEL_NODE_DESCRIPTION] [LEVEL4_DESCRIPTION],
			lvl5.[LEVEL_NODE] [LEVEL5], lvl5.[LEVEL_NODE_DESCRIPTION] [LEVEL5_DESCRIPTION],
			lvl6.[LEVEL_NODE] [LEVEL6], lvl6.[LEVEL_NODE_DESCRIPTION] [LEVEL6_DESCRIPTION],
			lvl7.[LEVEL_NODE] [LEVEL7], lvl7.[LEVEL_NODE_DESCRIPTION] [LEVEL7_DESCRIPTION],
			lvl8.[LEVEL_NODE] [LEVEL8], lvl8.[LEVEL_NODE_DESCRIPTION] [LEVEL8_DESCRIPTION],
			lvl9.[LEVEL_NODE] [LEVEL9], lvl9.[LEVEL_NODE_DESCRIPTION] [LEVEL9_DESCRIPTION],
			lvl10.[LEVEL_NODE] [LEVEL10], lvl10.[LEVEL_NODE_DESCRIPTION] [LEVEL10_DESCRIPTION],
			lvl11.[LEVEL_NODE] [LEVEL11], lvl11.[LEVEL_NODE_DESCRIPTION] [LEVEL11_DESCRIPTION]

from CTE1 lvl1
		left outer join CTE2 lvl2 on lvl1.[MANDT] =  lvl2.[MANDT] and lvl1.[LEVEL_NODE] = lvl2.[PARENT]
		left outer join CTE3 lvl3 on lvl2.[MANDT] =  lvl3.[MANDT] and lvl2.[LEVEL_NODE] = lvl3.[PARENT]
		left outer join CTE4 lvl4 on lvl3.[MANDT] =  lvl4.[MANDT] and lvl3.[LEVEL_NODE] = lvl4.[PARENT]
		left outer join CTE5 lvl5 on lvl4.[MANDT] =  lvl5.[MANDT] and lvl4.[LEVEL_NODE] = lvl5.[PARENT]
		left outer join CTE6 lvl6 on lvl5.[MANDT] =  lvl6.[MANDT] and lvl5.[LEVEL_NODE] = lvl6.[PARENT]
		left outer join CTE7 lvl7 on lvl6.[MANDT] =  lvl7.[MANDT] and lvl6.[LEVEL_NODE] = lvl7.[PARENT]
		left outer join CTE8 lvl8 on lvl7.[MANDT] =  lvl8.[MANDT] and lvl7.[LEVEL_NODE] = lvl8.[PARENT]
		left outer join CTE9 lvl9 on lvl8.[MANDT] =  lvl9.[MANDT] and lvl8.[LEVEL_NODE] = lvl9.[PARENT]
		left outer join CTE10 lvl10 on lvl9.[MANDT] =  lvl10.[MANDT] and lvl9.[LEVEL_NODE] = lvl10.[PARENT]
		left outer join CTE11 lvl11 on lvl10.[MANDT] =  lvl11.[MANDT] and lvl10.[LEVEL_NODE] = lvL11.[PARENT]
	where lvl6.[Level] = 6

GO

/****** Object:  View [staging].[CC_Hierarchy_Description]    Script Date: 2026/10/17 01:51:16 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO


create view [staging].[CC_Hierarchy_Description]
as
with CTE as
			(
			select			B.[MANDT],
								[Parent],
								[GROUPNODE],
								[COSTCENTRE],
								[LEVEL] ,
								[CONTROLLINGAREA],
								[DESCRIPT]
			  from			[staging].[SETHEADERT] (nolock) A
			  right join	[staging].[CostCentre_Levels] (nolock) B 
			     on			A.[MANDT]	=	B.[MANDT] 
				 and			A.SETNAME	=	isnull([GROUPNODE], [COSTCENTRE])
			  where			[LEVEL]		!= '1' 
			  union 
			  select			B.[MANDT],
								[Parent],
								[GROUPNODE],
								[COSTCENTRE],
								[LEVEL] ,
								[CONTROLLINGAREA],
								[DESCRIPT]
			  FROM			[staging].[SETHEADERT] (nolock) A
			  right join	[staging].[CostCentre_Levels] (nolock) B 
			     on			A.[MANDT]	=	B.[MANDT] 
				 and			A.SETNAME	=	isnull([GROUPNODE], [COSTCENTRE])
			  WHERE			[LEVEL]		=	'1' 
			    AND  		SETCLASS		=	'0101'  
			)
				select A.*,B.[LTEXT],
				isnull([GROUPNODE], [COSTCENTRE]) [LEVEL_NODE],
				isnull([DESCRIPT], B.[LTEXT]) [LEVEL_NODE_DESCRIPTION]
				from			CTE A
				left join	[staging].[CSKT] (nolock) B 
				   on			isnull([GROUPNODE], [COSTCENTRE]) = B.KOSTL
				  and			A.[CONTROLLINGAREA]						= B.KOKRS
				  and			A.[MANDT]									= B.[MANDT] 
	

GO

/****** Object:  View [staging].[CC_Hierarchy_Flat_Level]    Script Date: 2026/10/17 01:51:16 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO


create view  [staging].[CC_Hierarchy_Flat_Level]
AS
With CTE1
as
(
	select * from [staging].[CC_Hierarchy_Description] where [Level] = 1		
),
CTE2
as
(
	select * from [staging].[CC_Hierarchy_Description] where [Level] = 2
),
CTE3
as
(
	select * from [staging].[CC_Hierarchy_Description] where [Level] = 3
),
CTE4
as
(
	select * from [staging].[CC_Hierarchy_Description] where [Level] = 4
),
CTE5
as
(
	select * from [staging].[CC_Hierarchy_Description] where [Level] = 5
),
CTE6
as
(
	select * from [staging].[CC_Hierarchy_Description] where [Level] = 6
),
CTE7
as
(
	select * from [staging].[CC_Hierarchy_Description] where [Level] = 7
),
CTE8
as
(
	select * from [staging].[CC_Hierarchy_Description] where [Level] = 8
),
CTE9
as
(
	select * from [staging].[CC_Hierarchy_Description] where [Level] = 9
),
CTE10
as
(
	select * from [staging].[CC_Hierarchy_Description] where [Level] = 10
),
CTE11
as
(
	select * from [staging].[CC_Hierarchy_Description] where [Level] = 11
)

select lvl1.[MANDT], lvl1.[CONTROLLINGAREA] , lvl1.[LEVEL_NODE], lvl1.[LEVEL_NODE] [LEVEL1], lvl1.[LEVEL_NODE_DESCRIPTION] [LEVEL1_DESCRIPTION],
			lvl2.[LEVEL_NODE] [LEVEL2], lvl2.[LEVEL_NODE_DESCRIPTION] [LEVEL2_DESCRIPTION],
			lvl3.[LEVEL_NODE] [LEVEL3], lvl3.[LEVEL_NODE_DESCRIPTION] [LEVEL3_DESCRIPTION],
			lvl4.[LEVEL_NODE] [LEVEL4], lvl4.[LEVEL_NODE_DESCRIPTION] [LEVEL4_DESCRIPTION],
			lvl5.[LEVEL_NODE] [LEVEL5], lvl5.[LEVEL_NODE_DESCRIPTION] [LEVEL5_DESCRIPTION],
			lvl6.[LEVEL_NODE] [LEVEL6], lvl6.[LEVEL_NODE_DESCRIPTION] [LEVEL6_DESCRIPTION],
			lvl7.[LEVEL_NODE] [LEVEL7], lvl7.[LEVEL_NODE_DESCRIPTION] [LEVEL7_DESCRIPTION],
			lvl8.[LEVEL_NODE] [LEVEL8], lvl8.[LEVEL_NODE_DESCRIPTION] [LEVEL8_DESCRIPTION],
			lvl9.[LEVEL_NODE] [LEVEL9], lvl9.[LEVEL_NODE_DESCRIPTION] [LEVEL9_DESCRIPTION],
			lvl10.[LEVEL_NODE] [LEVEL10], lvl10.[LEVEL_NODE_DESCRIPTION] [LEVEL10_DESCRIPTION],
			lvl11.[LEVEL_NODE] [LEVEL11], lvl11.[LEVEL_NODE_DESCRIPTION] [LEVEL11_DESCRIPTION]


from CTE1 lvl1
		left outer join CTE2 lvl2 on lvl1.[MANDT] =  lvl2.[MANDT] and lvl1.[LEVEL_NODE] = lvl2.[PARENT]
		left outer join CTE3 lvl3 on lvl2.[MANDT] =  lvl3.[MANDT] and lvl2.[LEVEL_NODE] = lvl3.[PARENT]
		left outer join CTE4 lvl4 on lvl3.[MANDT] =  lvl4.[MANDT] and lvl3.[LEVEL_NODE] = lvl4.[PARENT]
		left outer join CTE5 lvl5 on lvl4.[MANDT] =  lvl5.[MANDT] and lvl4.[LEVEL_NODE] = lvl5.[PARENT]
		left outer join CTE6 lvl6 on lvl5.[MANDT] =  lvl6.[MANDT] and lvl5.[LEVEL_NODE] = lvl6.[PARENT]
		left outer join CTE7 lvl7 on lvl6.[MANDT] =  lvl7.[MANDT] and lvl6.[LEVEL_NODE] = lvl7.[PARENT]
		left outer join CTE8 lvl8 on lvl7.[MANDT] =  lvl8.[MANDT] and lvl7.[LEVEL_NODE] = lvl8.[PARENT]
		left outer join CTE9 lvl9 on lvl8.[MANDT] =  lvl9.[MANDT] and lvl8.[LEVEL_NODE] = lvl9.[PARENT]
		left outer join CTE10 lvl10 on lvl9.[MANDT] =  lvl10.[MANDT] and lvl9.[LEVEL_NODE] = lvl10.[PARENT]
		left outer join CTE11 lvl11 on lvl10.[MANDT] =  lvl11.[MANDT] and lvl10.[LEVEL_NODE] = lvL11.[PARENT]
UNION ALL

select lvl1.[MANDT], lvl1.[CONTROLLINGAREA] , lvl2.[LEVEL_NODE], lvl1.[LEVEL_NODE] [LEVEL1], lvl1.[LEVEL_NODE_DESCRIPTION] [LEVEL1_DESCRIPTION],
			lvl2.[LEVEL_NODE] [LEVEL2], lvl2.[LEVEL_NODE_DESCRIPTION] [LEVEL2_DESCRIPTION],
			lvl3.[LEVEL_NODE] [LEVEL3], lvl3.[LEVEL_NODE_DESCRIPTION] [LEVEL3_DESCRIPTION],
			lvl4.[LEVEL_NODE] [LEVEL4], lvl4.[LEVEL_NODE_DESCRIPTION] [LEVEL4_DESCRIPTION],
			lvl5.[LEVEL_NODE] [LEVEL5], lvl5.[LEVEL_NODE_DESCRIPTION] [LEVEL5_DESCRIPTION],
			lvl6.[LEVEL_NODE] [LEVEL6], lvl6.[LEVEL_NODE_DESCRIPTION] [LEVEL6_DESCRIPTION],
			lvl7.[LEVEL_NODE] [LEVEL7], lvl7.[LEVEL_NODE_DESCRIPTION] [LEVEL7_DESCRIPTION],
			lvl8.[LEVEL_NODE] [LEVEL8], lvl8.[LEVEL_NODE_DESCRIPTION] [LEVEL8_DESCRIPTION],
			lvl9.[LEVEL_NODE] [LEVEL9], lvl9.[LEVEL_NODE_DESCRIPTION] [LEVEL9_DESCRIPTION],
			lvl10.[LEVEL_NODE] [LEVEL10], lvl10.[LEVEL_NODE_DESCRIPTION] [LEVEL10_DESCRIPTION],
			lvl11.[LEVEL_NODE] [LEVEL11], lvl11.[LEVEL_NODE_DESCRIPTION] [LEVEL11_DESCRIPTION]


from CTE1 lvl1
		left outer join CTE2 lvl2 on lvl1.[MANDT] =  lvl2.[MANDT] and lvl1.[LEVEL_NODE] = lvl2.[PARENT]
		left outer join CTE3 lvl3 on lvl2.[MANDT] =  lvl3.[MANDT] and lvl2.[LEVEL_NODE] = lvl3.[PARENT]
		left outer join CTE4 lvl4 on lvl3.[MANDT] =  lvl4.[MANDT] and lvl3.[LEVEL_NODE] = lvl4.[PARENT]
		left outer join CTE5 lvl5 on lvl4.[MANDT] =  lvl5.[MANDT] and lvl4.[LEVEL_NODE] = lvl5.[PARENT]
		left outer join CTE6 lvl6 on lvl5.[MANDT] =  lvl6.[MANDT] and lvl5.[LEVEL_NODE] = lvl6.[PARENT]
		left outer join CTE7 lvl7 on lvl6.[MANDT] =  lvl7.[MANDT] and lvl6.[LEVEL_NODE] = lvl7.[PARENT]
		left outer join CTE8 lvl8 on lvl7.[MANDT] =  lvl8.[MANDT] and lvl7.[LEVEL_NODE] = lvl8.[PARENT]
		left outer join CTE9 lvl9 on lvl8.[MANDT] =  lvl9.[MANDT] and lvl8.[LEVEL_NODE] = lvl9.[PARENT]
		left outer join CTE10 lvl10 on lvl9.[MANDT] =  lvl10.[MANDT] and lvl9.[LEVEL_NODE] = lvl10.[PARENT]
		left outer join CTE11 lvl11 on lvl10.[MANDT] =  lvl11.[MANDT] and lvl10.[LEVEL_NODE] = lvL11.[PARENT]
	where lvl2.[Level] = 2
	UNION ALL

select lvl1.[MANDT], lvl1.[CONTROLLINGAREA] , lvl3.[LEVEL_NODE], lvl1.[LEVEL_NODE] [LEVEL1], lvl1.[LEVEL_NODE_DESCRIPTION] [LEVEL1_DESCRIPTION],
			lvl2.[LEVEL_NODE] [LEVEL2], lvl2.[LEVEL_NODE_DESCRIPTION] [LEVEL2_DESCRIPTION],
			lvl3.[LEVEL_NODE] [LEVEL3], lvl3.[LEVEL_NODE_DESCRIPTION] [LEVEL3_DESCRIPTION],
			lvl4.[LEVEL_NODE] [LEVEL4], lvl4.[LEVEL_NODE_DESCRIPTION] [LEVEL4_DESCRIPTION],
			lvl5.[LEVEL_NODE] [LEVEL5], lvl5.[LEVEL_NODE_DESCRIPTION] [LEVEL5_DESCRIPTION],
			lvl6.[LEVEL_NODE] [LEVEL6], lvl6.[LEVEL_NODE_DESCRIPTION] [LEVEL6_DESCRIPTION],
			lvl7.[LEVEL_NODE] [LEVEL7], lvl7.[LEVEL_NODE_DESCRIPTION] [LEVEL7_DESCRIPTION],
			lvl8.[LEVEL_NODE] [LEVEL8], lvl8.[LEVEL_NODE_DESCRIPTION] [LEVEL8_DESCRIPTION],
			lvl9.[LEVEL_NODE] [LEVEL9], lvl9.[LEVEL_NODE_DESCRIPTION] [LEVEL9_DESCRIPTION],
			lvl10.[LEVEL_NODE] [LEVEL10], lvl10.[LEVEL_NODE_DESCRIPTION] [LEVEL10_DESCRIPTION],
			lvl11.[LEVEL_NODE] [LEVEL11], lvl11.[LEVEL_NODE_DESCRIPTION] [LEVEL11_DESCRIPTION]


from CTE1 lvl1
		left outer join CTE2 lvl2 on lvl1.[MANDT] =  lvl2.[MANDT] and lvl1.[LEVEL_NODE] = lvl2.[PARENT]
		left outer join CTE3 lvl3 on lvl2.[MANDT] =  lvl3.[MANDT] and lvl2.[LEVEL_NODE] = lvl3.[PARENT]
		left outer join CTE4 lvl4 on lvl3.[MANDT] =  lvl4.[MANDT] and lvl3.[LEVEL_NODE] = lvl4.[PARENT]
		left outer join CTE5 lvl5 on lvl4.[MANDT] =  lvl5.[MANDT] and lvl4.[LEVEL_NODE] = lvl5.[PARENT]
		left outer join CTE6 lvl6 on lvl5.[MANDT] =  lvl6.[MANDT] and lvl5.[LEVEL_NODE] = lvl6.[PARENT]
		left outer join CTE7 lvl7 on lvl6.[MANDT] =  lvl7.[MANDT] and lvl6.[LEVEL_NODE] = lvl7.[PARENT]
		left outer join CTE8 lvl8 on lvl7.[MANDT] =  lvl8.[MANDT] and lvl7.[LEVEL_NODE] = lvl8.[PARENT]
		left outer join CTE9 lvl9 on lvl8.[MANDT] =  lvl9.[MANDT] and lvl8.[LEVEL_NODE] = lvl9.[PARENT]
		left outer join CTE10 lvl10 on lvl9.[MANDT] =  lvl10.[MANDT] and lvl9.[LEVEL_NODE] = lvl10.[PARENT]
		left outer join CTE11 lvl11 on lvl10.[MANDT] =  lvl11.[MANDT] and lvl10.[LEVEL_NODE] = lvL11.[PARENT]
	where lvl3.[Level] = 3

UNION ALL

select lvl1.[MANDT], lvl1.[CONTROLLINGAREA] , lvl4.[LEVEL_NODE], lvl1.[LEVEL_NODE] [LEVEL1], lvl1.[LEVEL_NODE_DESCRIPTION] [LEVEL1_DESCRIPTION],
			lvl2.[LEVEL_NODE] [LEVEL2], lvl2.[LEVEL_NODE_DESCRIPTION] [LEVEL2_DESCRIPTION],
			lvl3.[LEVEL_NODE] [LEVEL3], lvl3.[LEVEL_NODE_DESCRIPTION] [LEVEL3_DESCRIPTION],
			lvl4.[LEVEL_NODE] [LEVEL4], lvl4.[LEVEL_NODE_DESCRIPTION] [LEVEL4_DESCRIPTION],
			lvl5.[LEVEL_NODE] [LEVEL5], lvl5.[LEVEL_NODE_DESCRIPTION] [LEVEL5_DESCRIPTION],
			lvl6.[LEVEL_NODE] [LEVEL6], lvl6.[LEVEL_NODE_DESCRIPTION] [LEVEL6_DESCRIPTION],
			lvl7.[LEVEL_NODE] [LEVEL7], lvl7.[LEVEL_NODE_DESCRIPTION] [LEVEL7_DESCRIPTION],
			lvl8.[LEVEL_NODE] [LEVEL8], lvl8.[LEVEL_NODE_DESCRIPTION] [LEVEL8_DESCRIPTION],
			lvl9.[LEVEL_NODE] [LEVEL9], lvl9.[LEVEL_NODE_DESCRIPTION] [LEVEL9_DESCRIPTION],
			lvl10.[LEVEL_NODE] [LEVEL10], lvl10.[LEVEL_NODE_DESCRIPTION] [LEVEL10_DESCRIPTION],
			lvl11.[LEVEL_NODE] [LEVEL11], lvl11.[LEVEL_NODE_DESCRIPTION] [LEVEL11_DESCRIPTION]


from CTE1 lvl1
		left outer join CTE2 lvl2 on lvl1.[MANDT] =  lvl2.[MANDT] and lvl1.[LEVEL_NODE] = lvl2.[PARENT]
		left outer join CTE3 lvl3 on lvl2.[MANDT] =  lvl3.[MANDT] and lvl2.[LEVEL_NODE] = lvl3.[PARENT]
		left outer join CTE4 lvl4 on lvl3.[MANDT] =  lvl4.[MANDT] and lvl3.[LEVEL_NODE] = lvl4.[PARENT]
		left outer join CTE5 lvl5 on lvl4.[MANDT] =  lvl5.[MANDT] and lvl4.[LEVEL_NODE] = lvl5.[PARENT]
		left outer join CTE6 lvl6 on lvl5.[MANDT] =  lvl6.[MANDT] and lvl5.[LEVEL_NODE] = lvl6.[PARENT]
		left outer join CTE7 lvl7 on lvl6.[MANDT] =  lvl7.[MANDT] and lvl6.[LEVEL_NODE] = lvl7.[PARENT]
		left outer join CTE8 lvl8 on lvl7.[MANDT] =  lvl8.[MANDT] and lvl7.[LEVEL_NODE] = lvl8.[PARENT]
		left outer join CTE9 lvl9 on lvl8.[MANDT] =  lvl9.[MANDT] and lvl8.[LEVEL_NODE] = lvl9.[PARENT]
		left outer join CTE10 lvl10 on lvl9.[MANDT] =  lvl10.[MANDT] and lvl9.[LEVEL_NODE] = lvl10.[PARENT]
		left outer join CTE11 lvl11 on lvl10.[MANDT] =  lvl11.[MANDT] and lvl10.[LEVEL_NODE] = lvL11.[PARENT]
	where lvl4.[Level] = 4

UNION ALL

select lvl1.[MANDT], lvl1.[CONTROLLINGAREA] , lvl5.[LEVEL_NODE], lvl1.[LEVEL_NODE] [LEVEL1], lvl1.[LEVEL_NODE_DESCRIPTION] [LEVEL1_DESCRIPTION],
			lvl2.[LEVEL_NODE] [LEVEL2], lvl2.[LEVEL_NODE_DESCRIPTION] [LEVEL2_DESCRIPTION],
			lvl3.[LEVEL_NODE] [LEVEL3], lvl3.[LEVEL_NODE_DESCRIPTION] [LEVEL3_DESCRIPTION],
			lvl4.[LEVEL_NODE] [LEVEL4], lvl4.[LEVEL_NODE_DESCRIPTION] [LEVEL4_DESCRIPTION],
			lvl5.[LEVEL_NODE] [LEVEL5], lvl5.[LEVEL_NODE_DESCRIPTION] [LEVEL5_DESCRIPTION],
			lvl6.[LEVEL_NODE] [LEVEL6], lvl6.[LEVEL_NODE_DESCRIPTION] [LEVEL6_DESCRIPTION],
			lvl7.[LEVEL_NODE] [LEVEL7], lvl7.[LEVEL_NODE_DESCRIPTION] [LEVEL7_DESCRIPTION],
			lvl8.[LEVEL_NODE] [LEVEL8], lvl8.[LEVEL_NODE_DESCRIPTION] [LEVEL8_DESCRIPTION],
			lvl9.[LEVEL_NODE] [LEVEL9], lvl9.[LEVEL_NODE_DESCRIPTION] [LEVEL9_DESCRIPTION],
			lvl10.[LEVEL_NODE] [LEVEL10], lvl10.[LEVEL_NODE_DESCRIPTION] [LEVEL10_DESCRIPTION],
			lvl11.[LEVEL_NODE] [LEVEL11], lvl11.[LEVEL_NODE_DESCRIPTION] [LEVEL11_DESCRIPTION]


from CTE1 lvl1
		left outer join CTE2 lvl2 on lvl1.[MANDT] =  lvl2.[MANDT] and lvl1.[LEVEL_NODE] = lvl2.[PARENT]
		left outer join CTE3 lvl3 on lvl2.[MANDT] =  lvl3.[MANDT] and lvl2.[LEVEL_NODE] = lvl3.[PARENT]
		left outer join CTE4 lvl4 on lvl3.[MANDT] =  lvl4.[MANDT] and lvl3.[LEVEL_NODE] = lvl4.[PARENT]
		left outer join CTE5 lvl5 on lvl4.[MANDT] =  lvl5.[MANDT] and lvl4.[LEVEL_NODE] = lvl5.[PARENT]
		left outer join CTE6 lvl6 on lvl5.[MANDT] =  lvl6.[MANDT] and lvl5.[LEVEL_NODE] = lvl6.[PARENT]
		left outer join CTE7 lvl7 on lvl6.[MANDT] =  lvl7.[MANDT] and lvl6.[LEVEL_NODE] = lvl7.[PARENT]
		left outer join CTE8 lvl8 on lvl7.[MANDT] =  lvl8.[MANDT] and lvl7.[LEVEL_NODE] = lvl8.[PARENT]
		left outer join CTE9 lvl9 on lvl8.[MANDT] =  lvl9.[MANDT] and lvl8.[LEVEL_NODE] = lvl9.[PARENT]
		left outer join CTE10 lvl10 on lvl9.[MANDT] =  lvl10.[MANDT] and lvl9.[LEVEL_NODE] = lvl10.[PARENT]
		left outer join CTE11 lvl11 on lvl10.[MANDT] =  lvl11.[MANDT] and lvl10.[LEVEL_NODE] = lvL11.[PARENT]
	where lvl5.[Level] = 5

UNION ALL

select lvl1.[MANDT], lvl1.[CONTROLLINGAREA] , lvl6.[LEVEL_NODE], lvl1.[LEVEL_NODE] [LEVEL1], lvl1.[LEVEL_NODE_DESCRIPTION] [LEVEL1_DESCRIPTION],
			lvl2.[LEVEL_NODE] [LEVEL2], lvl2.[LEVEL_NODE_DESCRIPTION] [LEVEL2_DESCRIPTION],
			lvl3.[LEVEL_NODE] [LEVEL3], lvl3.[LEVEL_NODE_DESCRIPTION] [LEVEL3_DESCRIPTION],
			lvl4.[LEVEL_NODE] [LEVEL4], lvl4.[LEVEL_NODE_DESCRIPTION] [LEVEL4_DESCRIPTION],
			lvl5.[LEVEL_NODE] [LEVEL5], lvl5.[LEVEL_NODE_DESCRIPTION] [LEVEL5_DESCRIPTION],
			lvl6.[LEVEL_NODE] [LEVEL6], lvl6.[LEVEL_NODE_DESCRIPTION] [LEVEL6_DESCRIPTION],
			lvl7.[LEVEL_NODE] [LEVEL7], lvl7.[LEVEL_NODE_DESCRIPTION] [LEVEL7_DESCRIPTION],
			lvl8.[LEVEL_NODE] [LEVEL8], lvl8.[LEVEL_NODE_DESCRIPTION] [LEVEL8_DESCRIPTION],
			lvl9.[LEVEL_NODE] [LEVEL9], lvl9.[LEVEL_NODE_DESCRIPTION] [LEVEL9_DESCRIPTION],
			lvl10.[LEVEL_NODE] [LEVEL10], lvl10.[LEVEL_NODE_DESCRIPTION] [LEVEL10_DESCRIPTION],
			lvl11.[LEVEL_NODE] [LEVEL11], lvl11.[LEVEL_NODE_DESCRIPTION] [LEVEL11_DESCRIPTION]


from CTE1 lvl1
		left outer join CTE2 lvl2 on lvl1.[MANDT] =  lvl2.[MANDT] and lvl1.[LEVEL_NODE] = lvl2.[PARENT]
		left outer join CTE3 lvl3 on lvl2.[MANDT] =  lvl3.[MANDT] and lvl2.[LEVEL_NODE] = lvl3.[PARENT]
		left outer join CTE4 lvl4 on lvl3.[MANDT] =  lvl4.[MANDT] and lvl3.[LEVEL_NODE] = lvl4.[PARENT]
		left outer join CTE5 lvl5 on lvl4.[MANDT] =  lvl5.[MANDT] and lvl4.[LEVEL_NODE] = lvl5.[PARENT]
		left outer join CTE6 lvl6 on lvl5.[MANDT] =  lvl6.[MANDT] and lvl5.[LEVEL_NODE] = lvl6.[PARENT]
		left outer join CTE7 lvl7 on lvl6.[MANDT] =  lvl7.[MANDT] and lvl6.[LEVEL_NODE] = lvl7.[PARENT]
		left outer join CTE8 lvl8 on lvl7.[MANDT] =  lvl8.[MANDT] and lvl7.[LEVEL_NODE] = lvl8.[PARENT]
		left outer join CTE9 lvl9 on lvl8.[MANDT] =  lvl9.[MANDT] and lvl8.[LEVEL_NODE] = lvl9.[PARENT]
		left outer join CTE10 lvl10 on lvl9.[MANDT] =  lvl10.[MANDT] and lvl9.[LEVEL_NODE] = lvl10.[PARENT]
		left outer join CTE11 lvl11 on lvl10.[MANDT] =  lvl11.[MANDT] and lvl10.[LEVEL_NODE] = lvL11.[PARENT]
	where lvl6.[Level] = 6

UNION ALL

select lvl1.[MANDT], lvl1.[CONTROLLINGAREA] , lvl7.[LEVEL_NODE], lvl1.[LEVEL_NODE] [LEVEL1], lvl1.[LEVEL_NODE_DESCRIPTION] [LEVEL1_DESCRIPTION],
			lvl2.[LEVEL_NODE] [LEVEL2], lvl2.[LEVEL_NODE_DESCRIPTION] [LEVEL2_DESCRIPTION],
			lvl3.[LEVEL_NODE] [LEVEL3], lvl3.[LEVEL_NODE_DESCRIPTION] [LEVEL3_DESCRIPTION],
			lvl4.[LEVEL_NODE] [LEVEL4], lvl4.[LEVEL_NODE_DESCRIPTION] [LEVEL4_DESCRIPTION],
			lvl5.[LEVEL_NODE] [LEVEL5], lvl5.[LEVEL_NODE_DESCRIPTION] [LEVEL5_DESCRIPTION],
			lvl6.[LEVEL_NODE] [LEVEL6], lvl6.[LEVEL_NODE_DESCRIPTION] [LEVEL6_DESCRIPTION],
			lvl7.[LEVEL_NODE] [LEVEL7], lvl7.[LEVEL_NODE_DESCRIPTION] [LEVEL7_DESCRIPTION],
			lvl8.[LEVEL_NODE] [LEVEL8], lvl8.[LEVEL_NODE_DESCRIPTION] [LEVEL8_DESCRIPTION],
			lvl9.[LEVEL_NODE] [LEVEL9], lvl9.[LEVEL_NODE_DESCRIPTION] [LEVEL9_DESCRIPTION],
			lvl10.[LEVEL_NODE] [LEVEL10], lvl10.[LEVEL_NODE_DESCRIPTION] [LEVEL10_DESCRIPTION],
			lvl11.[LEVEL_NODE] [LEVEL11], lvl11.[LEVEL_NODE_DESCRIPTION] [LEVEL11_DESCRIPTION]


from CTE1 lvl1
		left outer join CTE2 lvl2 on lvl1.[MANDT] =  lvl2.[MANDT] and lvl1.[LEVEL_NODE] = lvl2.[PARENT]
		left outer join CTE3 lvl3 on lvl2.[MANDT] =  lvl3.[MANDT] and lvl2.[LEVEL_NODE] = lvl3.[PARENT]
		left outer join CTE4 lvl4 on lvl3.[MANDT] =  lvl4.[MANDT] and lvl3.[LEVEL_NODE] = lvl4.[PARENT]
		left outer join CTE5 lvl5 on lvl4.[MANDT] =  lvl5.[MANDT] and lvl4.[LEVEL_NODE] = lvl5.[PARENT]
		left outer join CTE6 lvl6 on lvl5.[MANDT] =  lvl6.[MANDT] and lvl5.[LEVEL_NODE] = lvl6.[PARENT]
		left outer join CTE7 lvl7 on lvl6.[MANDT] =  lvl7.[MANDT] and lvl6.[LEVEL_NODE] = lvl7.[PARENT]
		left outer join CTE8 lvl8 on lvl7.[MANDT] =  lvl8.[MANDT] and lvl7.[LEVEL_NODE] = lvl8.[PARENT]
		left outer join CTE9 lvl9 on lvl8.[MANDT] =  lvl9.[MANDT] and lvl8.[LEVEL_NODE] = lvl9.[PARENT]
		left outer join CTE10 lvl10 on lvl9.[MANDT] =  lvl10.[MANDT] and lvl9.[LEVEL_NODE] = lvl10.[PARENT]
		left outer join CTE11 lvl11 on lvl10.[MANDT] =  lvl11.[MANDT] and lvl10.[LEVEL_NODE] = lvL11.[PARENT]
	where lvl7.[Level] = 7

UNION ALL

select lvl1.[MANDT], lvl1.[CONTROLLINGAREA] , lvl8.[LEVEL_NODE], lvl1.[LEVEL_NODE] [LEVEL1], lvl1.[LEVEL_NODE_DESCRIPTION] [LEVEL1_DESCRIPTION],
			lvl2.[LEVEL_NODE] [LEVEL2], lvl2.[LEVEL_NODE_DESCRIPTION] [LEVEL2_DESCRIPTION],
			lvl3.[LEVEL_NODE] [LEVEL3], lvl3.[LEVEL_NODE_DESCRIPTION] [LEVEL3_DESCRIPTION],
			lvl4.[LEVEL_NODE] [LEVEL4], lvl4.[LEVEL_NODE_DESCRIPTION] [LEVEL4_DESCRIPTION],
			lvl5.[LEVEL_NODE] [LEVEL5], lvl5.[LEVEL_NODE_DESCRIPTION] [LEVEL5_DESCRIPTION],
			lvl6.[LEVEL_NODE] [LEVEL6], lvl6.[LEVEL_NODE_DESCRIPTION] [LEVEL6_DESCRIPTION],
			lvl7.[LEVEL_NODE] [LEVEL7], lvl7.[LEVEL_NODE_DESCRIPTION] [LEVEL7_DESCRIPTION],
			lvl8.[LEVEL_NODE] [LEVEL8], lvl8.[LEVEL_NODE_DESCRIPTION] [LEVEL8_DESCRIPTION],
			lvl9.[LEVEL_NODE] [LEVEL9], lvl9.[LEVEL_NODE_DESCRIPTION] [LEVEL9_DESCRIPTION],
			lvl10.[LEVEL_NODE] [LEVEL10], lvl10.[LEVEL_NODE_DESCRIPTION] [LEVEL10_DESCRIPTION],
			lvl11.[LEVEL_NODE] [LEVEL11], lvl11.[LEVEL_NODE_DESCRIPTION] [LEVEL11_DESCRIPTION]


from CTE1 lvl1
		left outer join CTE2 lvl2 on lvl1.[MANDT] =  lvl2.[MANDT] and lvl1.[LEVEL_NODE] = lvl2.[PARENT]
		left outer join CTE3 lvl3 on lvl2.[MANDT] =  lvl3.[MANDT] and lvl2.[LEVEL_NODE] = lvl3.[PARENT]
		left outer join CTE4 lvl4 on lvl3.[MANDT] =  lvl4.[MANDT] and lvl3.[LEVEL_NODE] = lvl4.[PARENT]
		left outer join CTE5 lvl5 on lvl4.[MANDT] =  lvl5.[MANDT] and lvl4.[LEVEL_NODE] = lvl5.[PARENT]
		left outer join CTE6 lvl6 on lvl5.[MANDT] =  lvl6.[MANDT] and lvl5.[LEVEL_NODE] = lvl6.[PARENT]
		left outer join CTE7 lvl7 on lvl6.[MANDT] =  lvl7.[MANDT] and lvl6.[LEVEL_NODE] = lvl7.[PARENT]
		left outer join CTE8 lvl8 on lvl7.[MANDT] =  lvl8.[MANDT] and lvl7.[LEVEL_NODE] = lvl8.[PARENT]
		left outer join CTE9 lvl9 on lvl8.[MANDT] =  lvl9.[MANDT] and lvl8.[LEVEL_NODE] = lvl9.[PARENT]
		left outer join CTE10 lvl10 on lvl9.[MANDT] =  lvl10.[MANDT] and lvl9.[LEVEL_NODE] = lvl10.[PARENT]
		left outer join CTE11 lvl11 on lvl10.[MANDT] =  lvl11.[MANDT] and lvl10.[LEVEL_NODE] = lvL11.[PARENT]
	where lvl8.[Level] = 8

UNION ALL

select lvl1.[MANDT], lvl1.[CONTROLLINGAREA] , lvl9.[LEVEL_NODE], lvl1.[LEVEL_NODE] [LEVEL1], lvl1.[LEVEL_NODE_DESCRIPTION] [LEVEL1_DESCRIPTION],
			lvl2.[LEVEL_NODE] [LEVEL2], lvl2.[LEVEL_NODE_DESCRIPTION] [LEVEL2_DESCRIPTION],
			lvl3.[LEVEL_NODE] [LEVEL3], lvl3.[LEVEL_NODE_DESCRIPTION] [LEVEL3_DESCRIPTION],
			lvl4.[LEVEL_NODE] [LEVEL4], lvl4.[LEVEL_NODE_DESCRIPTION] [LEVEL4_DESCRIPTION],
			lvl5.[LEVEL_NODE] [LEVEL5], lvl5.[LEVEL_NODE_DESCRIPTION] [LEVEL5_DESCRIPTION],
			lvl6.[LEVEL_NODE] [LEVEL6], lvl6.[LEVEL_NODE_DESCRIPTION] [LEVEL6_DESCRIPTION],
			lvl7.[LEVEL_NODE] [LEVEL7], lvl7.[LEVEL_NODE_DESCRIPTION] [LEVEL7_DESCRIPTION],
			lvl8.[LEVEL_NODE] [LEVEL8], lvl8.[LEVEL_NODE_DESCRIPTION] [LEVEL8_DESCRIPTION],
			lvl9.[LEVEL_NODE] [LEVEL9], lvl9.[LEVEL_NODE_DESCRIPTION] [LEVEL9_DESCRIPTION],
			lvl10.[LEVEL_NODE] [LEVEL10], lvl10.[LEVEL_NODE_DESCRIPTION] [LEVEL10_DESCRIPTION],
			lvl11.[LEVEL_NODE] [LEVEL11], lvl11.[LEVEL_NODE_DESCRIPTION] [LEVEL11_DESCRIPTION]


from CTE1 lvl1
		left outer join CTE2 lvl2 on lvl1.[MANDT] =  lvl2.[MANDT] and lvl1.[LEVEL_NODE] = lvl2.[PARENT]
		left outer join CTE3 lvl3 on lvl2.[MANDT] =  lvl3.[MANDT] and lvl2.[LEVEL_NODE] = lvl3.[PARENT]
		left outer join CTE4 lvl4 on lvl3.[MANDT] =  lvl4.[MANDT] and lvl3.[LEVEL_NODE] = lvl4.[PARENT]
		left outer join CTE5 lvl5 on lvl4.[MANDT] =  lvl5.[MANDT] and lvl4.[LEVEL_NODE] = lvl5.[PARENT]
		left outer join CTE6 lvl6 on lvl5.[MANDT] =  lvl6.[MANDT] and lvl5.[LEVEL_NODE] = lvl6.[PARENT]
		left outer join CTE7 lvl7 on lvl6.[MANDT] =  lvl7.[MANDT] and lvl6.[LEVEL_NODE] = lvl7.[PARENT]
		left outer join CTE8 lvl8 on lvl7.[MANDT] =  lvl8.[MANDT] and lvl7.[LEVEL_NODE] = lvl8.[PARENT]
		left outer join CTE9 lvl9 on lvl8.[MANDT] =  lvl9.[MANDT] and lvl8.[LEVEL_NODE] = lvl9.[PARENT]
		left outer join CTE10 lvl10 on lvl9.[MANDT] =  lvl10.[MANDT] and lvl9.[LEVEL_NODE] = lvl10.[PARENT]
		left outer join CTE11 lvl11 on lvl10.[MANDT] =  lvl11.[MANDT] and lvl10.[LEVEL_NODE] = lvL11.[PARENT]
	where lvl9.[Level] = 9

UNION ALL

select lvl1.[MANDT], lvl1.[CONTROLLINGAREA] , lvl10.[LEVEL_NODE], lvl1.[LEVEL_NODE] [LEVEL1], lvl1.[LEVEL_NODE_DESCRIPTION] [LEVEL1_DESCRIPTION],
			lvl2.[LEVEL_NODE] [LEVEL2], lvl2.[LEVEL_NODE_DESCRIPTION] [LEVEL2_DESCRIPTION],
			lvl3.[LEVEL_NODE] [LEVEL3], lvl3.[LEVEL_NODE_DESCRIPTION] [LEVEL3_DESCRIPTION],
			lvl4.[LEVEL_NODE] [LEVEL4], lvl4.[LEVEL_NODE_DESCRIPTION] [LEVEL4_DESCRIPTION],
			lvl5.[LEVEL_NODE] [LEVEL5], lvl5.[LEVEL_NODE_DESCRIPTION] [LEVEL5_DESCRIPTION],
			lvl6.[LEVEL_NODE] [LEVEL6], lvl6.[LEVEL_NODE_DESCRIPTION] [LEVEL6_DESCRIPTION],
			lvl7.[LEVEL_NODE] [LEVEL7], lvl7.[LEVEL_NODE_DESCRIPTION] [LEVEL7_DESCRIPTION],
			lvl8.[LEVEL_NODE] [LEVEL8], lvl8.[LEVEL_NODE_DESCRIPTION] [LEVEL8_DESCRIPTION],
			lvl9.[LEVEL_NODE] [LEVEL9], lvl9.[LEVEL_NODE_DESCRIPTION] [LEVEL9_DESCRIPTION],
			lvl10.[LEVEL_NODE] [LEVEL10], lvl10.[LEVEL_NODE_DESCRIPTION] [LEVEL10_DESCRIPTION],
			lvl11.[LEVEL_NODE] [LEVEL11], lvl11.[LEVEL_NODE_DESCRIPTION] [LEVEL11_DESCRIPTION]


from CTE1 lvl1
		left outer join CTE2 lvl2 on lvl1.[MANDT] =  lvl2.[MANDT] and lvl1.[LEVEL_NODE] = lvl2.[PARENT]
		left outer join CTE3 lvl3 on lvl2.[MANDT] =  lvl3.[MANDT] and lvl2.[LEVEL_NODE] = lvl3.[PARENT]
		left outer join CTE4 lvl4 on lvl3.[MANDT] =  lvl4.[MANDT] and lvl3.[LEVEL_NODE] = lvl4.[PARENT]
		left outer join CTE5 lvl5 on lvl4.[MANDT] =  lvl5.[MANDT] and lvl4.[LEVEL_NODE] = lvl5.[PARENT]
		left outer join CTE6 lvl6 on lvl5.[MANDT] =  lvl6.[MANDT] and lvl5.[LEVEL_NODE] = lvl6.[PARENT]
		left outer join CTE7 lvl7 on lvl6.[MANDT] =  lvl7.[MANDT] and lvl6.[LEVEL_NODE] = lvl7.[PARENT]
		left outer join CTE8 lvl8 on lvl7.[MANDT] =  lvl8.[MANDT] and lvl7.[LEVEL_NODE] = lvl8.[PARENT]
		left outer join CTE9 lvl9 on lvl8.[MANDT] =  lvl9.[MANDT] and lvl8.[LEVEL_NODE] = lvl9.[PARENT]
		left outer join CTE10 lvl10 on lvl9.[MANDT] =  lvl10.[MANDT] and lvl9.[LEVEL_NODE] = lvl10.[PARENT]
		left outer join CTE11 lvl11 on lvl10.[MANDT] =  lvl11.[MANDT] and lvl10.[LEVEL_NODE] = lvL11.[PARENT]
	where lvl10.[Level] = 10

	UNION ALL

select lvl1.[MANDT], lvl1.[CONTROLLINGAREA] , lvl11.[LEVEL_NODE], lvl1.[LEVEL_NODE] [LEVEL1], lvl1.[LEVEL_NODE_DESCRIPTION] [LEVEL1_DESCRIPTION],
			lvl2.[LEVEL_NODE] [LEVEL2], lvl2.[LEVEL_NODE_DESCRIPTION] [LEVEL2_DESCRIPTION],
			lvl3.[LEVEL_NODE] [LEVEL3], lvl3.[LEVEL_NODE_DESCRIPTION] [LEVEL3_DESCRIPTION],
			lvl4.[LEVEL_NODE] [LEVEL4], lvl4.[LEVEL_NODE_DESCRIPTION] [LEVEL4_DESCRIPTION],
			lvl5.[LEVEL_NODE] [LEVEL5], lvl5.[LEVEL_NODE_DESCRIPTION] [LEVEL5_DESCRIPTION],
			lvl6.[LEVEL_NODE] [LEVEL6], lvl6.[LEVEL_NODE_DESCRIPTION] [LEVEL6_DESCRIPTION],
			lvl7.[LEVEL_NODE] [LEVEL7], lvl7.[LEVEL_NODE_DESCRIPTION] [LEVEL7_DESCRIPTION],
			lvl8.[LEVEL_NODE] [LEVEL8], lvl8.[LEVEL_NODE_DESCRIPTION] [LEVEL8_DESCRIPTION],
			lvl9.[LEVEL_NODE] [LEVEL9], lvl9.[LEVEL_NODE_DESCRIPTION] [LEVEL9_DESCRIPTION],
			lvl10.[LEVEL_NODE] [LEVEL10], lvl10.[LEVEL_NODE_DESCRIPTION] [LEVEL10_DESCRIPTION],
			lvl11.[LEVEL_NODE] [LEVEL11], lvl11.[LEVEL_NODE_DESCRIPTION] [LEVEL11_DESCRIPTION]

from CTE1 lvl1
		left outer join CTE2 lvl2 on lvl1.[MANDT] =  lvl2.[MANDT] and lvl1.[LEVEL_NODE] = lvl2.[PARENT]
		left outer join CTE3 lvl3 on lvl2.[MANDT] =  lvl3.[MANDT] and lvl2.[LEVEL_NODE] = lvl3.[PARENT]
		left outer join CTE4 lvl4 on lvl3.[MANDT] =  lvl4.[MANDT] and lvl3.[LEVEL_NODE] = lvl4.[PARENT]
		left outer join CTE5 lvl5 on lvl4.[MANDT] =  lvl5.[MANDT] and lvl4.[LEVEL_NODE] = lvl5.[PARENT]
		left outer join CTE6 lvl6 on lvl5.[MANDT] =  lvl6.[MANDT] and lvl5.[LEVEL_NODE] = lvl6.[PARENT]
		left outer join CTE7 lvl7 on lvl6.[MANDT] =  lvl7.[MANDT] and lvl6.[LEVEL_NODE] = lvl7.[PARENT]
		left outer join CTE8 lvl8 on lvl7.[MANDT] =  lvl8.[MANDT] and lvl7.[LEVEL_NODE] = lvl8.[PARENT]
		left outer join CTE9 lvl9 on lvl8.[MANDT] =  lvl9.[MANDT] and lvl8.[LEVEL_NODE] = lvl9.[PARENT]
		left outer join CTE10 lvl10 on lvl9.[MANDT] =  lvl10.[MANDT] and lvl9.[LEVEL_NODE] = lvl10.[PARENT]
		left outer join CTE11 lvl11 on lvl10.[MANDT] =  lvl11.[MANDT] and lvl10.[LEVEL_NODE] = lvL11.[PARENT]
	where lvl11.[Level] = 11

GO


