
set ansi_nulls on
go
set quoted_identifier on
go

create procedure [staging].[Load_CostElement_Hier]
     	
as
begin
			-- Remove Temp Table If it Exists
			if object_id(N'tempdb..#LT_ROOT') is not null
				drop table #LT_ROOT

						select distinct	MANDT, NULL PARENT, SETNAME GROUPNODE, NULL COSTELEMENT, 1 [LEVEL], 'ISCO' CONTROLLINGAREA
						into					#LT_ROOT
						from					[staging].[SETNODE] (nolock)
						where					SETCLASS		=	'0102' 
						  and  				SUBCLASS		=	'ISCO' 
			
			-- Remove Temp Table If it Exists
			if object_id(N'tempdb..#LT_ROOT2') is not null
				drop table #LT_ROOT2


						select distinct	MANDT, NULL PARENT, SETNAME GROUPNODE, NULL COSTELEMENT, 1 [LEVEL], 'ISCO' CONTROLLINGAREA
						into					#LT_ROOT2 
						from					[staging].[SETLEAF] (nolock)
						where					SETCLASS		=	'0102' 
						  and					SUBCLASS		=	'ISCO' 
			
			-- Remove Temp Table If it Exists
		   if object_id(N'tempdb..#LT_HIERARCHY') is not null
				drop table #LT_HIERARCHY

			create table #LT_HIERARCHY (
						MANDT					nvarchar(256), 
						PARENT				nvarchar(256), 
						GROUPNODE			nvarchar(256), 
						COSTELEMENT			nvarchar(256), 
						[LEVEL]				nvarchar(256), 
						CONTROLLINGAREA	nvarchar(256)
												)

						insert into #LT_HIERARCHY
								(MANDT, PARENT, GROUPNODE, COSTELEMENT, [LEVEL], CONTROLLINGAREA)
						select MANDT, PARENT, GROUPNODE, COSTELEMENT, [LEVEL], CONTROLLINGAREA
						from				(select	MANDT, PARENT, GROUPNODE, COSTELEMENT, [LEVEL], CONTROLLINGAREA 
											 from		#LT_ROOT
											 union
											 select	MANDT, PARENT, GROUPNODE, COSTELEMENT, [LEVEL], CONTROLLINGAREA  
											 from		#LT_ROOT2) SubQ

						declare	@Lev	int	=	1, 
									@NUM	int	=	0
						while		(1 = 1 )
						begin

								if object_id(N'tempdb..#LT_HIERARCHY_TMP') is not null
									drop table #LT_HIERARCHY_TMP

											select		part.MANDT, 
															part.SETNAME PARENT,
															part.SUBSETNAME GROUPNODE, 
															null COSTELEMENT, 
															@Lev + 1 [LEVEL], 
															'ISCO' CONTROLLINGAREA 
											into			#LT_HIERARCHY_TMP
											from			#LT_HIERARCHY main 
											inner join	[staging].[SETNODE] (nolock) part 
											   on			part.MANDT		=	main.MANDT 
											  and			main.GROUPNODE	=	part.SETNAME
											where			part.SETCLASS	=	'0102' 
											  and			part.SUBCLASS	=	'ISCO' 
											  and			main.[LEVEL]	=	@Lev;

 
							set @NUM		=	(select count(*) from #LT_HIERARCHY_TMP);
 
									if @NUM = 0 
									begin
									 break;
									 end;
 
 
												if object_id(N'tempdb..#LT_HIERARCHY2') is not null
													drop table #LT_HIERARCHY2

												create table #LT_HIERARCHY2 (
																		MANDT					nvarchar(256), 
																		PARENT				nvarchar(256), 
																		GROUPNODE			nvarchar(256),
																		COSTELEMENT			nvarchar(256), 
																		[LEVEL]				nvarchar(256),
																		CONTROLLINGAREA	nvarchar(256)
																						)
														
														insert into #LT_HIERARCHY2
														select			MANDT, PARENT, GROUPNODE, COSTELEMENT, [LEVEL], CONTROLLINGAREA  
														from				(select	MANDT, cast(PARENT  as nvarchar) PARENT, GROUPNODE, COSTELEMENT, [LEVEL], CONTROLLING_AREA
																			 from		#LT_HIERARCHY
																			 union
																			 select	MANDT, PARENT, GROUPNODE, COSTELEMENT, [LEVEL], CONTROLLINGAREA 
																			 from		#LT_HIERARCHY_TMP)	SUBQ

														
														truncate table #LT_HIERARCHY;

														insert into #LT_HIERARCHY
														select		MANDT, 
																		cast(PARENT as nvarchar(256)) PARENT, 
																 		cast(GROUPNODE as nvarchar(256)) GROUPNODE, 
																		cast(COSTELEMENT as nvarchar(256)) COSTELEMENT, 
																		[LEVEL], 
																		cast(CONTROLLINGAREA as nvarchar(256)) CONTROLLINGAREA 
														from			#LT_HIERARCHY2
 
														set			@LEV = @LEV + 1;
									end;


					if object_id(N'tempdb..#LT_CC_TMP') is not null
							drop table #LT_CC_TMP

											select		CC.MANDT, CC.SETNAME PARENT, null GROUPNODE, CC.VALOPTION, CC.VALFROM, CC.VALTO, CC_gr.[LEVEL] + 1 [LEVEL], 'ISCO' CONTROLLINGAREA
											into			#LT_CC_TMP
											from			#LT_HIERARCHY CC_gr 
											inner join	[staging].[SETLEAF] (nolock) CC 
											   on			CC.MANDT				=	CC_gr.MANDT 
											  and			CC_gr.GROUPNODE	=	CC.SETNAME
											where			CC.SETCLASS			=	'0102' 
											  and			CC.SUBCLASS			=	'ISCO';


					if object_id(N'tempdb..#LT_CC') is not null
							drop table #LT_CC

										select		MANDT, PARENT, GROUPNODE, VALFROM AS COSTELEMENT, [LEVEL], CONTROLLINGAREA
										into			#LT_CC
										from			#LT_CC_TMP;
 

					 if object_id(N'tempdb..#LT_CC_TMP2') is not null
							drop table #LT_CC_TMP2

										select		CC.MANDT, CC.PARENT, CC.GROUPNODE, CSKA.KSTAR COSTELEMENT, CC.[LEVEL], 'ISCO' CONTROLLINGAREA
										into			#LT_CC_TMP2
										from			#LT_CC_TMP CC 
										inner join	[staging].[CSKA] (nolock) CSKA 
										   on			CSKA.MANDT	=	CC.MANDT 
										  and			CSKA.KSTAR	>= CC.VALFROM 
										  and			CSKA.KSTAR	<= CC.VALTO
										where			CSKA.KTOPL	=	'ISCO';


					 if object_id(N'tempdb..#LT_CC2') is not null
							drop table #LT_CC2

										select		MANDT, PARENT, GROUPNODE, COSTELEMENT, [LEVEL], CONTROLLINGAREA
										into			#LT_CC2 
										from			(select	MANDT, PARENT, GROUPNODE, COSTELEMENT, [LEVEL], CONTROLLINGAREA
														 from		#LT_CC
														 union
														 select	MANDT, PARENT, GROUPNODE, COSTELEMENT, [LEVEL], CONTROLLINGAREA
														 from		#LT_CC_TMP2)SUBQ

				 if object_id(N'tempdb..#var_out') is not null
						drop table #var_out

										select			MANDT, PARENT, GROUPNODE, COSTELEMENT, [LEVEL], CONTROLLINGAREA 
										into				#var_out 
										from				(select	MANDT, cast(PARENT as nvarchar) Parent, cast(GROUPNODE  as nvarchar) GROUPNODE, cast(COSTELEMENT as nvarchar) COSTELEMENT, [LEVEL], CONTROLLINGAREA
															 from		#LT_HIERARCHY2
															 union
															 select	MANDT, cast(PARENT as nvarchar) Parent, cast(GROUPNODE  as nvarchar) GROUPNODE, cast(COSTELEMENT as nvarchar) COSTELEMENT, [LEVEL], CONTROLLINGAREA 
															 from		#LT_CC2) Subq


						truncate table [staging].[CostElement_Levels]

						insert into		[staging].[CostElement_Levels]
											(MANDT, PARENT, GROUPNODE, COSTELEMENT, [LEVEL], CONTROLLINGAREA)
						select			MANDT, PARENT, GROUPNODE, COSTELEMENT, [LEVEL], CONTROLLINGAREA
						from				#var_out 
						order by			[Level]

end
