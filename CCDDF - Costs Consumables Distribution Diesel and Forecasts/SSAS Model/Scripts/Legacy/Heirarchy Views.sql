/****** Object:  View [dbo].[uvw_CE_HIERARCHY_Description]    Script Date: 2026/08/25 12:17:21 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO


CREATE view [dbo].[uvw_CE_HIERARCHY_Description]
as
With CTE as
(
SELECT  B.[MANDT],
		[Parent],
		[GROUP_NODE],
		[COST_ELEMENT],
		[LEVEL] ,
		[CONTROLLING_AREA],
      [DESCRIPT]

  FROM (Select * from [staging].[SETHEADERT]  where SETCLASS = '0102' and SUBCLASS = 'ISCO') A
  right join staging.CE_HIERARCHY B on A.[MANDT] = B.[MANDT] and A.SETNAME = isnull([GROUP_NODE], [COST_ELEMENT])

  --WHERE  [GROUP_NODE] = 'GGR_GG01'
  --RIGHT JOIN 

  --order by [LEVEL] asc

  --Select * from CE_HIERARCHY
  --where LEvel = 1
  --And GROUP_NODE = 'other'

  --Select * from [dbo].[SETHEADERT] where SETCLASS = '0102' and SetName = 'Other'
)
Select A.*,B.[LTEXT],
		isnull([GROUP_NODE], [COST_ELEMENT]) [LEVEL_NODE],
		isnull([DESCRIPT], B.[LTEXT]) [LEVEL_NODE_DESCRIPTION]
		
		from CTE A
		left join ( select * from staging.CSKU B
		             WHERE SPRAS = 'E'
					 and KTOPL = 'ISCO'
					 --AND KSTAR = '0000449100' 
					 ) B on isnull([GROUP_NODE], [COST_ELEMENT]) = B.KSTAR
						  and A.[CONTROLLING_AREA] = B.KTOPL
						  and A.[MANDT] = B.[MANDT] 

						  --Select * from CSKU
	

GO

/****** Object:  View [dbo].[uvw_CE_HIERARCHY_FLAT_LEVEL]    Script Date: 2026/08/25 12:17:21 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO







CREATE VIEW  [dbo].[uvw_CE_HIERARCHY_FLAT_LEVEL]
AS
With CTE1
as
(
	select * from dbo.uvw_CE_HIERARCHY_Description where [Level] = 1
	--UNION 
	--select * from uvw_CE_HIERARCHY_Description where [Level] = 2
	--UNION 
	--select * from uvw_CE_HIERARCHY_Description where [Level] = 3
			
),
CTE2
as
(
	select * from dbo.uvw_CE_HIERARCHY_Description where [Level] = 2
),
CTE3
as
(
	select * from dbo.uvw_CE_HIERARCHY_Description where [Level] = 3
),
CTE4
as
(
	select * from dbo.uvw_CE_HIERARCHY_Description where [Level] = 4
),
CTE5
as
(
	select * from dbo.uvw_CE_HIERARCHY_Description where [Level] = 5
),
CTE6
as
(
	select * from dbo.uvw_CE_HIERARCHY_Description where [Level] = 6
),
CTE7
as
(
	select * from dbo.uvw_CE_HIERARCHY_Description where [Level] = 7
),
CTE8
as
(
	select * from dbo.uvw_CE_HIERARCHY_Description where [Level] = 8
),
CTE9
as
(
	select * from dbo.uvw_CE_HIERARCHY_Description where [Level] = 9
),
CTE10
as
(
	select * from dbo.uvw_CE_HIERARCHY_Description where [Level] = 10
),
CTE11
as
(
	select * from dbo.uvw_CE_HIERARCHY_Description where [Level] = 11
)

select lvl1.[MANDT], lvl1.[CONTROLLING_AREA] , lvl1.[LEVEL_NODE], lvl1.[LEVEL_NODE] [LEVEL1], lvl1.[LEVEL_NODE_DESCRIPTION] [LEVEL1_DESCRIPTION],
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
--,iif(isnull(lvl4.[LEVEL_NODE]),iif(isnull(lvl3.[LEVEL_NODE]),iif(isnull(lvl2.[LEVEL_NODE]),lvl1.[LEVEL_NODE],
--lvl2.[LEVEL_NODE]),
--lvl3.[LEVEL_NODE]),lvl4.[LEVEL_NODE])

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

select lvl1.[MANDT], lvl1.[CONTROLLING_AREA] , lvl2.[LEVEL_NODE], lvl1.[LEVEL_NODE] [LEVEL1], lvl1.[LEVEL_NODE_DESCRIPTION] [LEVEL1_DESCRIPTION],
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
--,iif(isnull(lvl4.[LEVEL_NODE]),iif(isnull(lvl3.[LEVEL_NODE]),iif(isnull(lvl2.[LEVEL_NODE]),lvl1.[LEVEL_NODE],
--lvl2.[LEVEL_NODE]),
--lvl3.[LEVEL_NODE]),lvl4.[LEVEL_NODE])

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

select lvl1.[MANDT], lvl1.[CONTROLLING_AREA] , lvl3.[LEVEL_NODE], lvl1.[LEVEL_NODE] [LEVEL1], lvl1.[LEVEL_NODE_DESCRIPTION] [LEVEL1_DESCRIPTION],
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
--,iif(isnull(lvl4.[LEVEL_NODE]),iif(isnull(lvl3.[LEVEL_NODE]),iif(isnull(lvl2.[LEVEL_NODE]),lvl1.[LEVEL_NODE],
--lvl2.[LEVEL_NODE]),
--lvl3.[LEVEL_NODE]),lvl4.[LEVEL_NODE])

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

select lvl1.[MANDT], lvl1.[CONTROLLING_AREA] , lvl4.[LEVEL_NODE], lvl1.[LEVEL_NODE] [LEVEL1], lvl1.[LEVEL_NODE_DESCRIPTION] [LEVEL1_DESCRIPTION],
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
--,iif(isnull(lvl4.[LEVEL_NODE]),iif(isnull(lvl3.[LEVEL_NODE]),iif(isnull(lvl2.[LEVEL_NODE]),lvl1.[LEVEL_NODE],
--lvl2.[LEVEL_NODE]),
--lvl3.[LEVEL_NODE]),lvl4.[LEVEL_NODE])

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

select lvl1.[MANDT], lvl1.[CONTROLLING_AREA] , lvl5.[LEVEL_NODE], lvl1.[LEVEL_NODE] [LEVEL1], lvl1.[LEVEL_NODE_DESCRIPTION] [LEVEL1_DESCRIPTION],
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
--,iif(isnull(lvl4.[LEVEL_NODE]),iif(isnull(lvl3.[LEVEL_NODE]),iif(isnull(lvl2.[LEVEL_NODE]),lvl1.[LEVEL_NODE],
--lvl2.[LEVEL_NODE]),
--lvl3.[LEVEL_NODE]),lvl4.[LEVEL_NODE])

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

select lvl1.[MANDT], lvl1.[CONTROLLING_AREA] , lvl6.[LEVEL_NODE], lvl1.[LEVEL_NODE] [LEVEL1], lvl1.[LEVEL_NODE_DESCRIPTION] [LEVEL1_DESCRIPTION],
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
--,iif(isnull(lvl4.[LEVEL_NODE]),iif(isnull(lvl3.[LEVEL_NODE]),iif(isnull(lvl2.[LEVEL_NODE]),lvl1.[LEVEL_NODE],
--lvl2.[LEVEL_NODE]),
--lvl3.[LEVEL_NODE]),lvl4.[LEVEL_NODE])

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

--UNION ALL

--select lvl1.[MANDT], lvl1.[CONTROLLING_AREA] , lvl7.[LEVEL_NODE], lvl1.[LEVEL_NODE] [LEVEL1], lvl1.[LEVEL_NODE_DESCRIPTION] [LEVEL1_DESCRIPTION],
--			lvl2.[LEVEL_NODE] [LEVEL2], lvl2.[LEVEL_NODE_DESCRIPTION] [LEVEL2_DESCRIPTION],
--			lvl3.[LEVEL_NODE] [LEVEL3], lvl3.[LEVEL_NODE_DESCRIPTION] [LEVEL3_DESCRIPTION],
--			lvl4.[LEVEL_NODE] [LEVEL4], lvl4.[LEVEL_NODE_DESCRIPTION] [LEVEL4_DESCRIPTION],
--			lvl5.[LEVEL_NODE] [LEVEL5], lvl5.[LEVEL_NODE_DESCRIPTION] [LEVEL5_DESCRIPTION],
--			lvl6.[LEVEL_NODE] [LEVEL6], lvl6.[LEVEL_NODE_DESCRIPTION] [LEVEL6_DESCRIPTION],
--			lvl7.[LEVEL_NODE] [LEVEL7], lvl7.[LEVEL_NODE_DESCRIPTION] [LEVEL7_DESCRIPTION],
--			lvl8.[LEVEL_NODE] [LEVEL8], lvl8.[LEVEL_NODE_DESCRIPTION] [LEVEL8_DESCRIPTION],
--			lvl9.[LEVEL_NODE] [LEVEL9], lvl9.[LEVEL_NODE_DESCRIPTION] [LEVEL9_DESCRIPTION],
--			lvl10.[LEVEL_NODE] [LEVEL10], lvl10.[LEVEL_NODE_DESCRIPTION] [LEVEL10_DESCRIPTION],
--			lvl11.[LEVEL_NODE] [LEVEL11], lvl11.[LEVEL_NODE_DESCRIPTION] [LEVEL11_DESCRIPTION]
----,iif(isnull(lvl4.[LEVEL_NODE]),iif(isnull(lvl3.[LEVEL_NODE]),iif(isnull(lvl2.[LEVEL_NODE]),lvl1.[LEVEL_NODE],
----lvl2.[LEVEL_NODE]),
----lvl3.[LEVEL_NODE]),lvl4.[LEVEL_NODE])

--from CTE1 lvl1
--		left outer join CTE2 lvl2 on lvl1.[MANDT] =  lvl2.[MANDT] and lvl1.[LEVEL_NODE] = lvl2.[PARENT]
--		left outer join CTE3 lvl3 on lvl2.[MANDT] =  lvl3.[MANDT] and lvl2.[LEVEL_NODE] = lvl3.[PARENT]
--		left outer join CTE4 lvl4 on lvl3.[MANDT] =  lvl4.[MANDT] and lvl3.[LEVEL_NODE] = lvl4.[PARENT]
--		left outer join CTE5 lvl5 on lvl4.[MANDT] =  lvl5.[MANDT] and lvl4.[LEVEL_NODE] = lvl5.[PARENT]
--		left outer join CTE6 lvl6 on lvl5.[MANDT] =  lvl6.[MANDT] and lvl5.[LEVEL_NODE] = lvl6.[PARENT]
--		left outer join CTE7 lvl7 on lvl6.[MANDT] =  lvl7.[MANDT] and lvl6.[LEVEL_NODE] = lvl7.[PARENT]
--		left outer join CTE8 lvl8 on lvl7.[MANDT] =  lvl8.[MANDT] and lvl7.[LEVEL_NODE] = lvl8.[PARENT]
--		left outer join CTE9 lvl9 on lvl8.[MANDT] =  lvl9.[MANDT] and lvl8.[LEVEL_NODE] = lvl9.[PARENT]
--		left outer join CTE10 lvl10 on lvl9.[MANDT] =  lvl10.[MANDT] and lvl9.[LEVEL_NODE] = lvl10.[PARENT]
--		left outer join CTE11 lvl11 on lvl10.[MANDT] =  lvl11.[MANDT] and lvl10.[LEVEL_NODE] = lvL11.[PARENT]
--	where lvl7.[Level] = 7

--UNION ALL

--select lvl1.[MANDT], lvl1.[CONTROLLING_AREA] , lvl8.[LEVEL_NODE], lvl1.[LEVEL_NODE] [LEVEL1], lvl1.[LEVEL_NODE_DESCRIPTION] [LEVEL1_DESCRIPTION],
--			lvl2.[LEVEL_NODE] [LEVEL2], lvl2.[LEVEL_NODE_DESCRIPTION] [LEVEL2_DESCRIPTION],
--			lvl3.[LEVEL_NODE] [LEVEL3], lvl3.[LEVEL_NODE_DESCRIPTION] [LEVEL3_DESCRIPTION],
--			lvl4.[LEVEL_NODE] [LEVEL4], lvl4.[LEVEL_NODE_DESCRIPTION] [LEVEL4_DESCRIPTION],
--			lvl5.[LEVEL_NODE] [LEVEL5], lvl5.[LEVEL_NODE_DESCRIPTION] [LEVEL5_DESCRIPTION],
--			lvl6.[LEVEL_NODE] [LEVEL6], lvl6.[LEVEL_NODE_DESCRIPTION] [LEVEL6_DESCRIPTION],
--			lvl7.[LEVEL_NODE] [LEVEL7], lvl7.[LEVEL_NODE_DESCRIPTION] [LEVEL7_DESCRIPTION],
--			lvl8.[LEVEL_NODE] [LEVEL8], lvl8.[LEVEL_NODE_DESCRIPTION] [LEVEL8_DESCRIPTION],
--			lvl9.[LEVEL_NODE] [LEVEL9], lvl9.[LEVEL_NODE_DESCRIPTION] [LEVEL9_DESCRIPTION],
--			lvl10.[LEVEL_NODE] [LEVEL10], lvl10.[LEVEL_NODE_DESCRIPTION] [LEVEL10_DESCRIPTION],
--			lvl11.[LEVEL_NODE] [LEVEL11], lvl11.[LEVEL_NODE_DESCRIPTION] [LEVEL11_DESCRIPTION]
----,iif(isnull(lvl4.[LEVEL_NODE]),iif(isnull(lvl3.[LEVEL_NODE]),iif(isnull(lvl2.[LEVEL_NODE]),lvl1.[LEVEL_NODE],
----lvl2.[LEVEL_NODE]),
----lvl3.[LEVEL_NODE]),lvl4.[LEVEL_NODE])

--from CTE1 lvl1
--		left outer join CTE2 lvl2 on lvl1.[MANDT] =  lvl2.[MANDT] and lvl1.[LEVEL_NODE] = lvl2.[PARENT]
--		left outer join CTE3 lvl3 on lvl2.[MANDT] =  lvl3.[MANDT] and lvl2.[LEVEL_NODE] = lvl3.[PARENT]
--		left outer join CTE4 lvl4 on lvl3.[MANDT] =  lvl4.[MANDT] and lvl3.[LEVEL_NODE] = lvl4.[PARENT]
--		left outer join CTE5 lvl5 on lvl4.[MANDT] =  lvl5.[MANDT] and lvl4.[LEVEL_NODE] = lvl5.[PARENT]
--		left outer join CTE6 lvl6 on lvl5.[MANDT] =  lvl6.[MANDT] and lvl5.[LEVEL_NODE] = lvl6.[PARENT]
--		left outer join CTE7 lvl7 on lvl6.[MANDT] =  lvl7.[MANDT] and lvl6.[LEVEL_NODE] = lvl7.[PARENT]
--		left outer join CTE8 lvl8 on lvl7.[MANDT] =  lvl8.[MANDT] and lvl7.[LEVEL_NODE] = lvl8.[PARENT]
--		left outer join CTE9 lvl9 on lvl8.[MANDT] =  lvl9.[MANDT] and lvl8.[LEVEL_NODE] = lvl9.[PARENT]
--		left outer join CTE10 lvl10 on lvl9.[MANDT] =  lvl10.[MANDT] and lvl9.[LEVEL_NODE] = lvl10.[PARENT]
--		left outer join CTE11 lvl11 on lvl10.[MANDT] =  lvl11.[MANDT] and lvl10.[LEVEL_NODE] = lvL11.[PARENT]
--	where lvl8.[Level] = 8

--UNION ALL

--select lvl1.[MANDT], lvl1.[CONTROLLING_AREA] , lvl9.[LEVEL_NODE], lvl1.[LEVEL_NODE] [LEVEL1], lvl1.[LEVEL_NODE_DESCRIPTION] [LEVEL1_DESCRIPTION],
--			lvl2.[LEVEL_NODE] [LEVEL2], lvl2.[LEVEL_NODE_DESCRIPTION] [LEVEL2_DESCRIPTION],
--			lvl3.[LEVEL_NODE] [LEVEL3], lvl3.[LEVEL_NODE_DESCRIPTION] [LEVEL3_DESCRIPTION],
--			lvl4.[LEVEL_NODE] [LEVEL4], lvl4.[LEVEL_NODE_DESCRIPTION] [LEVEL4_DESCRIPTION],
--			lvl5.[LEVEL_NODE] [LEVEL5], lvl5.[LEVEL_NODE_DESCRIPTION] [LEVEL5_DESCRIPTION],
--			lvl6.[LEVEL_NODE] [LEVEL6], lvl6.[LEVEL_NODE_DESCRIPTION] [LEVEL6_DESCRIPTION],
--			lvl7.[LEVEL_NODE] [LEVEL7], lvl7.[LEVEL_NODE_DESCRIPTION] [LEVEL7_DESCRIPTION],
--			lvl8.[LEVEL_NODE] [LEVEL8], lvl8.[LEVEL_NODE_DESCRIPTION] [LEVEL8_DESCRIPTION],
--			lvl9.[LEVEL_NODE] [LEVEL9], lvl9.[LEVEL_NODE_DESCRIPTION] [LEVEL9_DESCRIPTION],
--			lvl10.[LEVEL_NODE] [LEVEL10], lvl10.[LEVEL_NODE_DESCRIPTION] [LEVEL10_DESCRIPTION],
--			lvl11.[LEVEL_NODE] [LEVEL11], lvl11.[LEVEL_NODE_DESCRIPTION] [LEVEL11_DESCRIPTION]
----,iif(isnull(lvl4.[LEVEL_NODE]),iif(isnull(lvl3.[LEVEL_NODE]),iif(isnull(lvl2.[LEVEL_NODE]),lvl1.[LEVEL_NODE],
----lvl2.[LEVEL_NODE]),
----lvl3.[LEVEL_NODE]),lvl4.[LEVEL_NODE])

--from CTE1 lvl1
--		left outer join CTE2 lvl2 on lvl1.[MANDT] =  lvl2.[MANDT] and lvl1.[LEVEL_NODE] = lvl2.[PARENT]
--		left outer join CTE3 lvl3 on lvl2.[MANDT] =  lvl3.[MANDT] and lvl2.[LEVEL_NODE] = lvl3.[PARENT]
--		left outer join CTE4 lvl4 on lvl3.[MANDT] =  lvl4.[MANDT] and lvl3.[LEVEL_NODE] = lvl4.[PARENT]
--		left outer join CTE5 lvl5 on lvl4.[MANDT] =  lvl5.[MANDT] and lvl4.[LEVEL_NODE] = lvl5.[PARENT]
--		left outer join CTE6 lvl6 on lvl5.[MANDT] =  lvl6.[MANDT] and lvl5.[LEVEL_NODE] = lvl6.[PARENT]
--		left outer join CTE7 lvl7 on lvl6.[MANDT] =  lvl7.[MANDT] and lvl6.[LEVEL_NODE] = lvl7.[PARENT]
--		left outer join CTE8 lvl8 on lvl7.[MANDT] =  lvl8.[MANDT] and lvl7.[LEVEL_NODE] = lvl8.[PARENT]
--		left outer join CTE9 lvl9 on lvl8.[MANDT] =  lvl9.[MANDT] and lvl8.[LEVEL_NODE] = lvl9.[PARENT]
--		left outer join CTE10 lvl10 on lvl9.[MANDT] =  lvl10.[MANDT] and lvl9.[LEVEL_NODE] = lvl10.[PARENT]
--		left outer join CTE11 lvl11 on lvl10.[MANDT] =  lvl11.[MANDT] and lvl10.[LEVEL_NODE] = lvL11.[PARENT]
--	where lvl9.[Level] = 9

--UNION ALL

--select lvl1.[MANDT], lvl1.[CONTROLLING_AREA] , lvl10.[LEVEL_NODE], lvl1.[LEVEL_NODE] [LEVEL1], lvl1.[LEVEL_NODE_DESCRIPTION] [LEVEL1_DESCRIPTION],
--			lvl2.[LEVEL_NODE] [LEVEL2], lvl2.[LEVEL_NODE_DESCRIPTION] [LEVEL2_DESCRIPTION],
--			lvl3.[LEVEL_NODE] [LEVEL3], lvl3.[LEVEL_NODE_DESCRIPTION] [LEVEL3_DESCRIPTION],
--			lvl4.[LEVEL_NODE] [LEVEL4], lvl4.[LEVEL_NODE_DESCRIPTION] [LEVEL4_DESCRIPTION],
--			lvl5.[LEVEL_NODE] [LEVEL5], lvl5.[LEVEL_NODE_DESCRIPTION] [LEVEL5_DESCRIPTION],
--			lvl6.[LEVEL_NODE] [LEVEL6], lvl6.[LEVEL_NODE_DESCRIPTION] [LEVEL6_DESCRIPTION],
--			lvl7.[LEVEL_NODE] [LEVEL7], lvl7.[LEVEL_NODE_DESCRIPTION] [LEVEL7_DESCRIPTION],
--			lvl8.[LEVEL_NODE] [LEVEL8], lvl8.[LEVEL_NODE_DESCRIPTION] [LEVEL8_DESCRIPTION],
--			lvl9.[LEVEL_NODE] [LEVEL9], lvl9.[LEVEL_NODE_DESCRIPTION] [LEVEL9_DESCRIPTION],
--			lvl10.[LEVEL_NODE] [LEVEL10], lvl10.[LEVEL_NODE_DESCRIPTION] [LEVEL10_DESCRIPTION],
--			lvl11.[LEVEL_NODE] [LEVEL11], lvl11.[LEVEL_NODE_DESCRIPTION] [LEVEL11_DESCRIPTION]
----,iif(isnull(lvl4.[LEVEL_NODE]),iif(isnull(lvl3.[LEVEL_NODE]),iif(isnull(lvl2.[LEVEL_NODE]),lvl1.[LEVEL_NODE],
----lvl2.[LEVEL_NODE]),
----lvl3.[LEVEL_NODE]),lvl4.[LEVEL_NODE])

--from CTE1 lvl1
--		left outer join CTE2 lvl2 on lvl1.[MANDT] =  lvl2.[MANDT] and lvl1.[LEVEL_NODE] = lvl2.[PARENT]
--		left outer join CTE3 lvl3 on lvl2.[MANDT] =  lvl3.[MANDT] and lvl2.[LEVEL_NODE] = lvl3.[PARENT]
--		left outer join CTE4 lvl4 on lvl3.[MANDT] =  lvl4.[MANDT] and lvl3.[LEVEL_NODE] = lvl4.[PARENT]
--		left outer join CTE5 lvl5 on lvl4.[MANDT] =  lvl5.[MANDT] and lvl4.[LEVEL_NODE] = lvl5.[PARENT]
--		left outer join CTE6 lvl6 on lvl5.[MANDT] =  lvl6.[MANDT] and lvl5.[LEVEL_NODE] = lvl6.[PARENT]
--		left outer join CTE7 lvl7 on lvl6.[MANDT] =  lvl7.[MANDT] and lvl6.[LEVEL_NODE] = lvl7.[PARENT]
--		left outer join CTE8 lvl8 on lvl7.[MANDT] =  lvl8.[MANDT] and lvl7.[LEVEL_NODE] = lvl8.[PARENT]
--		left outer join CTE9 lvl9 on lvl8.[MANDT] =  lvl9.[MANDT] and lvl8.[LEVEL_NODE] = lvl9.[PARENT]
--		left outer join CTE10 lvl10 on lvl9.[MANDT] =  lvl10.[MANDT] and lvl9.[LEVEL_NODE] = lvl10.[PARENT]
--		left outer join CTE11 lvl11 on lvl10.[MANDT] =  lvl11.[MANDT] and lvl10.[LEVEL_NODE] = lvL11.[PARENT]
--	where lvl10.[Level] = 10

--	UNION ALL

--select lvl1.[MANDT], lvl1.[CONTROLLING_AREA] , lvl11.[LEVEL_NODE], lvl1.[LEVEL_NODE] [LEVEL1], lvl1.[LEVEL_NODE_DESCRIPTION] [LEVEL1_DESCRIPTION],
--			lvl2.[LEVEL_NODE] [LEVEL2], lvl2.[LEVEL_NODE_DESCRIPTION] [LEVEL2_DESCRIPTION],
--			lvl3.[LEVEL_NODE] [LEVEL3], lvl3.[LEVEL_NODE_DESCRIPTION] [LEVEL3_DESCRIPTION],
--			lvl4.[LEVEL_NODE] [LEVEL4], lvl4.[LEVEL_NODE_DESCRIPTION] [LEVEL4_DESCRIPTION],
--			lvl5.[LEVEL_NODE] [LEVEL5], lvl5.[LEVEL_NODE_DESCRIPTION] [LEVEL5_DESCRIPTION],
--			lvl6.[LEVEL_NODE] [LEVEL6], lvl6.[LEVEL_NODE_DESCRIPTION] [LEVEL6_DESCRIPTION],
--			lvl7.[LEVEL_NODE] [LEVEL7], lvl7.[LEVEL_NODE_DESCRIPTION] [LEVEL7_DESCRIPTION],
--			lvl8.[LEVEL_NODE] [LEVEL8], lvl8.[LEVEL_NODE_DESCRIPTION] [LEVEL8_DESCRIPTION],
--			lvl9.[LEVEL_NODE] [LEVEL9], lvl9.[LEVEL_NODE_DESCRIPTION] [LEVEL9_DESCRIPTION],
--			lvl10.[LEVEL_NODE] [LEVEL10], lvl10.[LEVEL_NODE_DESCRIPTION] [LEVEL10_DESCRIPTION],
--			lvl11.[LEVEL_NODE] [LEVEL11], lvl11.[LEVEL_NODE_DESCRIPTION] [LEVEL11_DESCRIPTION]
----,iif(isnull(lvl4.[LEVEL_NODE]),iif(isnull(lvl3.[LEVEL_NODE]),iif(isnull(lvl2.[LEVEL_NODE]),lvl1.[LEVEL_NODE],
----lvl2.[LEVEL_NODE]),
----lvl3.[LEVEL_NODE]),lvl4.[LEVEL_NODE])

--from CTE1 lvl1
--		left outer join CTE2 lvl2 on lvl1.[MANDT] =  lvl2.[MANDT] and lvl1.[LEVEL_NODE] = lvl2.[PARENT]
--		left outer join CTE3 lvl3 on lvl2.[MANDT] =  lvl3.[MANDT] and lvl2.[LEVEL_NODE] = lvl3.[PARENT]
--		left outer join CTE4 lvl4 on lvl3.[MANDT] =  lvl4.[MANDT] and lvl3.[LEVEL_NODE] = lvl4.[PARENT]
--		left outer join CTE5 lvl5 on lvl4.[MANDT] =  lvl5.[MANDT] and lvl4.[LEVEL_NODE] = lvl5.[PARENT]
--		left outer join CTE6 lvl6 on lvl5.[MANDT] =  lvl6.[MANDT] and lvl5.[LEVEL_NODE] = lvl6.[PARENT]
--		left outer join CTE7 lvl7 on lvl6.[MANDT] =  lvl7.[MANDT] and lvl6.[LEVEL_NODE] = lvl7.[PARENT]
--		left outer join CTE8 lvl8 on lvl7.[MANDT] =  lvl8.[MANDT] and lvl7.[LEVEL_NODE] = lvl8.[PARENT]
--		left outer join CTE9 lvl9 on lvl8.[MANDT] =  lvl9.[MANDT] and lvl8.[LEVEL_NODE] = lvl9.[PARENT]
--		left outer join CTE10 lvl10 on lvl9.[MANDT] =  lvl10.[MANDT] and lvl9.[LEVEL_NODE] = lvl10.[PARENT]
--		left outer join CTE11 lvl11 on lvl10.[MANDT] =  lvl11.[MANDT] and lvl10.[LEVEL_NODE] = lvL11.[PARENT]
--	where lvl11.[Level] = 11
















--order by lvl1.[Level] 

--if(isnull("LEVEL4"),if(isnull("LEVEL3"),if(isnull("LEVEL2"),"LEVEL1",
--"LEVEL2"),
--"LEVEL3"),"LEVEL4")
GO

/****** Object:  View [dbo].[uvw_CC_HIERARCHY_Description]    Script Date: 2026/08/25 12:17:21 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO





/****** Script for SelectTopNRows command from SSMS  ******/


CREATE view [dbo].[uvw_CC_HIERARCHY_Description]
as

--Select * from CC_HIERARCHY   WHERE  
--  [HIERARCHY_NAME] = 'FG01'

With CTE as
(
SELECT distinct B.[MANDT],
		HIERARCHY_NAME, 
		parent,
		[GROUP_NODE],
		[COST_CENTER],
		[LEVEL] ,
		[CONTROLLING_AREA],
      [DESCRIPT]

  FROM [staging].[SETHEADERT] A
  right join staging.CC_HIERARCHY B on A.[MANDT] = B.[MANDT] and A.SETNAME = isnull([GROUP_NODE], [COST_CENTER])
  --WHERE  HIERARCHY_NAME = 'FG01'
  --RIGHT JOIN 
    WHERE  LEVEL != '1' 
  --order by [LEVEL] asc


  --Select * from CC_HIERARCHY  WHERE  HIERARCHY_NAME = 'BC01'


  --Select * from [dbo].[SETHEADERT] where setname like '%BC%'
union

  SELECT  B.[MANDT],
		HIERARCHY_NAME,
		[Parent],
		[GROUP_NODE],
		[COST_CENTER],
		[LEVEL] ,
		[CONTROLLING_AREA],
      [DESCRIPT]

  FROM [staging].[SETHEADERT] A
  right join staging.CC_HIERARCHY B on A.[MANDT] = B.[MANDT] and A.SETNAME = isnull([GROUP_NODE], [COST_CENTER])
  WHERE  
  --[HIERARCHY_NAME] = 'BC01'
  --AND 
  LEVEL  = '1' 
  -- AND DESCRIPT != 'Belfast Mine'
  --AND LEVEL != 1 
  -- SELECT TOP 10 * FROM COSTCENTER_BC01 
    -- SELECT TOP 10 * FROM [dbo].[SETHEADERT] 
  AND SETCLASS = '0101'
)

--select * from CTE
--where HIERARCHY_NAME = 'FG01'

Select distinct A.*,B.[LTEXT],
		isnull([GROUP_NODE], [COST_CENTER]) [LEVEL_NODE],
		isnull([DESCRIPT], B.[LTEXT]) [LEVEL_NODE_DESCRIPTION]
		
		from CTE A
		left join (select * from staging.CSKT where  DatBI = '9999-12-31') B on isnull([GROUP_NODE], [COST_CENTER]) = B.KOSTL
						  and A.[CONTROLLING_AREA] = B.KOKRS
						  and A.[MANDT] = B.[MANDT] 
	--where A.HIERARCHY_NAME = 'FG01'

--Select * from CSKT where spras = 'E' and DatBI = '9999-12-31'

--Select * from CC_HIERARCHY   WHERE  
--  [HIERARCHY_NAME] = 'FG01'
--Select A.*,B.[LTEXT],
--		isnull([GROUP_NODE], [COST_CENTER]) [LEVEL_NODE],
--		isnull([DESCRIPT], B.[LTEXT]) [LEVEL_NODE_DESCRIPTION]
		
--		from CTE A
--		left join 
		
--		--CSKT
--		---------------------------
--		(SELECT *
--FROM   (SELECT *,
--               Row_number() 
--                 OVER(partition BY KOSTL 
--				, KOKRS
--                   ORDER BY DATBI DESC) rn 
--        FROM   CSKT
--		--where 
--		--KOSTL = 'GGHS988'
--		--'20211231'  between convert(varchar(8), cast(Begda AS DATE), 112) 
----		and convert(varchar(8), cast(endda AS DATE), 112)
--		) t 
--WHERE  t.rn = 1 
--  )  
--		---------------------------
		
--		 B on isnull([GROUP_NODE], [COST_CENTER]) = B.KOSTL
--						  and A.[CONTROLLING_AREA] = B.KOKRS
--						  and A.[MANDT] = B.[MANDT] 
	

GO

/****** Object:  View [dbo].[uvw_CC_HIERARCHY_FLAT_LEVEL]    Script Date: 2026/08/25 12:17:21 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO





CREATE VIEW  [dbo].[uvw_CC_HIERARCHY_FLAT_LEVEL]
AS
With CTE1
as
(
	select * from dbo.uvw_CC_HIERARCHY_Description where [Level] = 1
	--UNION 
	--select * from uvw_CC_HIERARCHY_Description where [Level] = 2
	--UNION 
	--select * from uvw_CC_HIERARCHY_Description where [Level] = 3
			
),
CTE2
as
(
	select * from dbo.uvw_CC_HIERARCHY_Description where [Level] = 2
),
CTE3
as
(
	select * from dbo.uvw_CC_HIERARCHY_Description where [Level] = 3
),
CTE4
as
(
	select * from dbo.uvw_CC_HIERARCHY_Description where [Level] = 4
),
CTE5
as
(
	select * from dbo.uvw_CC_HIERARCHY_Description where [Level] = 5
),
CTE6
as
(
	select * from dbo.uvw_CC_HIERARCHY_Description where [Level] = 6
),
CTE7
as
(
	select * from dbo.uvw_CC_HIERARCHY_Description where [Level] = 7
),
CTE8
as
(
	select * from dbo.uvw_CC_HIERARCHY_Description where [Level] = 8
),
CTE9
as
(
	select * from dbo.uvw_CC_HIERARCHY_Description where [Level] = 9
),
CTE10
as
(
	select * from dbo.uvw_CC_HIERARCHY_Description where [Level] = 10
),
CTE11
as
(
	select * from dbo.uvw_CC_HIERARCHY_Description where [Level] = 11
)

select lvl1.[MANDT], lvl1.[CONTROLLING_AREA] , lvl1.[LEVEL_NODE], lvl1.[LEVEL_NODE] [LEVEL1], lvl1.[LEVEL_NODE_DESCRIPTION] [LEVEL1_DESCRIPTION],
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
--,iif(isnull(lvl4.[LEVEL_NODE]),iif(isnull(lvl3.[LEVEL_NODE]),iif(isnull(lvl2.[LEVEL_NODE]),lvl1.[LEVEL_NODE],
--lvl2.[LEVEL_NODE]),
--lvl3.[LEVEL_NODE]),lvl4.[LEVEL_NODE])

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

select lvl1.[MANDT], lvl1.[CONTROLLING_AREA] , lvl2.[LEVEL_NODE], lvl1.[LEVEL_NODE] [LEVEL1], lvl1.[LEVEL_NODE_DESCRIPTION] [LEVEL1_DESCRIPTION],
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
--,iif(isnull(lvl4.[LEVEL_NODE]),iif(isnull(lvl3.[LEVEL_NODE]),iif(isnull(lvl2.[LEVEL_NODE]),lvl1.[LEVEL_NODE],
--lvl2.[LEVEL_NODE]),
--lvl3.[LEVEL_NODE]),lvl4.[LEVEL_NODE])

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

select lvl1.[MANDT], lvl1.[CONTROLLING_AREA] , lvl3.[LEVEL_NODE], lvl1.[LEVEL_NODE] [LEVEL1], lvl1.[LEVEL_NODE_DESCRIPTION] [LEVEL1_DESCRIPTION],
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
--,iif(isnull(lvl4.[LEVEL_NODE]),iif(isnull(lvl3.[LEVEL_NODE]),iif(isnull(lvl2.[LEVEL_NODE]),lvl1.[LEVEL_NODE],
--lvl2.[LEVEL_NODE]),
--lvl3.[LEVEL_NODE]),lvl4.[LEVEL_NODE])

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

select lvl1.[MANDT], lvl1.[CONTROLLING_AREA] , lvl4.[LEVEL_NODE], lvl1.[LEVEL_NODE] [LEVEL1], lvl1.[LEVEL_NODE_DESCRIPTION] [LEVEL1_DESCRIPTION],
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
--,iif(isnull(lvl4.[LEVEL_NODE]),iif(isnull(lvl3.[LEVEL_NODE]),iif(isnull(lvl2.[LEVEL_NODE]),lvl1.[LEVEL_NODE],
--lvl2.[LEVEL_NODE]),
--lvl3.[LEVEL_NODE]),lvl4.[LEVEL_NODE])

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

select lvl1.[MANDT], lvl1.[CONTROLLING_AREA] , lvl5.[LEVEL_NODE], lvl1.[LEVEL_NODE] [LEVEL1], lvl1.[LEVEL_NODE_DESCRIPTION] [LEVEL1_DESCRIPTION],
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
--,iif(isnull(lvl4.[LEVEL_NODE]),iif(isnull(lvl3.[LEVEL_NODE]),iif(isnull(lvl2.[LEVEL_NODE]),lvl1.[LEVEL_NODE],
--lvl2.[LEVEL_NODE]),
--lvl3.[LEVEL_NODE]),lvl4.[LEVEL_NODE])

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

select lvl1.[MANDT], lvl1.[CONTROLLING_AREA] , lvl6.[LEVEL_NODE], lvl1.[LEVEL_NODE] [LEVEL1], lvl1.[LEVEL_NODE_DESCRIPTION] [LEVEL1_DESCRIPTION],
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
--,iif(isnull(lvl4.[LEVEL_NODE]),iif(isnull(lvl3.[LEVEL_NODE]),iif(isnull(lvl2.[LEVEL_NODE]),lvl1.[LEVEL_NODE],
--lvl2.[LEVEL_NODE]),
--lvl3.[LEVEL_NODE]),lvl4.[LEVEL_NODE])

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

select lvl1.[MANDT], lvl1.[CONTROLLING_AREA] , lvl7.[LEVEL_NODE], lvl1.[LEVEL_NODE] [LEVEL1], lvl1.[LEVEL_NODE_DESCRIPTION] [LEVEL1_DESCRIPTION],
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
--,iif(isnull(lvl4.[LEVEL_NODE]),iif(isnull(lvl3.[LEVEL_NODE]),iif(isnull(lvl2.[LEVEL_NODE]),lvl1.[LEVEL_NODE],
--lvl2.[LEVEL_NODE]),
--lvl3.[LEVEL_NODE]),lvl4.[LEVEL_NODE])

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

select lvl1.[MANDT], lvl1.[CONTROLLING_AREA] , lvl8.[LEVEL_NODE], lvl1.[LEVEL_NODE] [LEVEL1], lvl1.[LEVEL_NODE_DESCRIPTION] [LEVEL1_DESCRIPTION],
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
--,iif(isnull(lvl4.[LEVEL_NODE]),iif(isnull(lvl3.[LEVEL_NODE]),iif(isnull(lvl2.[LEVEL_NODE]),lvl1.[LEVEL_NODE],
--lvl2.[LEVEL_NODE]),
--lvl3.[LEVEL_NODE]),lvl4.[LEVEL_NODE])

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

select lvl1.[MANDT], lvl1.[CONTROLLING_AREA] , lvl9.[LEVEL_NODE], lvl1.[LEVEL_NODE] [LEVEL1], lvl1.[LEVEL_NODE_DESCRIPTION] [LEVEL1_DESCRIPTION],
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
--,iif(isnull(lvl4.[LEVEL_NODE]),iif(isnull(lvl3.[LEVEL_NODE]),iif(isnull(lvl2.[LEVEL_NODE]),lvl1.[LEVEL_NODE],
--lvl2.[LEVEL_NODE]),
--lvl3.[LEVEL_NODE]),lvl4.[LEVEL_NODE])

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

select lvl1.[MANDT], lvl1.[CONTROLLING_AREA] , lvl10.[LEVEL_NODE], lvl1.[LEVEL_NODE] [LEVEL1], lvl1.[LEVEL_NODE_DESCRIPTION] [LEVEL1_DESCRIPTION],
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
--,iif(isnull(lvl4.[LEVEL_NODE]),iif(isnull(lvl3.[LEVEL_NODE]),iif(isnull(lvl2.[LEVEL_NODE]),lvl1.[LEVEL_NODE],
--lvl2.[LEVEL_NODE]),
--lvl3.[LEVEL_NODE]),lvl4.[LEVEL_NODE])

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

select lvl1.[MANDT], lvl1.[CONTROLLING_AREA] , lvl11.[LEVEL_NODE], lvl1.[LEVEL_NODE] [LEVEL1], lvl1.[LEVEL_NODE_DESCRIPTION] [LEVEL1_DESCRIPTION],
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
--,iif(isnull(lvl4.[LEVEL_NODE]),iif(isnull(lvl3.[LEVEL_NODE]),iif(isnull(lvl2.[LEVEL_NODE]),lvl1.[LEVEL_NODE],
--lvl2.[LEVEL_NODE]),
--lvl3.[LEVEL_NODE]),lvl4.[LEVEL_NODE])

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
















--order by lvl1.[Level] 

--if(isnull("LEVEL4"),if(isnull("LEVEL3"),if(isnull("LEVEL2"),"LEVEL1",
--"LEVEL2"),
--"LEVEL3"),"LEVEL4")
GO


