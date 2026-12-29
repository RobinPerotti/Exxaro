
set ansi_nulls on
go

set quoted_identifier on
go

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


