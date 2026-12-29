set ansi_nulls on
go

set quoted_identifier on
go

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
	

go


