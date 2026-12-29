select		[GJAHR], count(*) 
from		[raw].[COVP] 
group by	[GJAHR] 
order by	[GJAHR]


--ETL Step 1

truncate table	[raw].[RD_CostCenter]	
truncate table	[raw].[RD_CostCenterDescription]	
truncate table	[raw].[RD_CostElementDescription]	

--ETL Step 2
insert into		[raw].[RD_CostCenter]
			   (MANDT, KOKRS, KOSTL, DATBI, DATAB, BKZKP, PKZKP, BUKRS, GSBER, KOSAR, VERAK, VERAK_USER, WAERS, KALSM, TXJCD, PRCTR, WERKS, 
				LOGSYSTEM, ERSDA, USNAM, BKZKS, BKZER, BKZOB, PKZKS, PKZER, VMETH, MGEFL, ABTEI, NKOST, KVEWE, KAPPL, KOSZSCHL, LAND1, ANRED, 
				NAME1, NAME2, NAME3, NAME4, ORT01, ORT02, STRAS, PFACH, PSTLZ, PSTL2, REGIO, SPRAS, TELBX, TELF1, TELF2, TELFX, TELTX, TELX1, 
				DATLT, DRNAM, KHINR, CCKEY, KOMPL, STAKZ, OBJNR, FUNKT, AFUNK, CPI_TEMPL, CPD_TEMPL, FUNC_AREA, SCI_TEMPL, SCD_TEMPL, SKI_TEMPL, 
				SKD_TEMPL, VNAME, RECID, ETYPE, JV_OTYPE, JV_JIBCL, JV_JIBSA, FERC_IND, LOAD_DATE)
select			MANDT, KOKRS, KOSTL, DATBI, DATAB, BKZKP, PKZKP, BUKRS, GSBER, KOSAR, VERAK, VERAK_USER, WAERS, KALSM, TXJCD, PRCTR, WERKS, 
				LOGSYSTEM, ERSDA, USNAM, BKZKS, BKZER, BKZOB, PKZKS, PKZER, VMETH, MGEFL, ABTEI, NKOST, KVEWE, KAPPL, KOSZSCHL, LAND1, ANRED, 
				NAME1, NAME2, NAME3, NAME4, ORT01, ORT02, STRAS, PFACH, PSTLZ, PSTL2, REGIO, SPRAS, TELBX, TELF1, TELF2, TELFX, TELTX, TELX1, 
				DATLT, DRNAM, KHINR, CCKEY, KOMPL, STAKZ, OBJNR, FUNKT, AFUNK, CPI_TEMPL, CPD_TEMPL, FUNC_AREA, SCI_TEMPL, SCD_TEMPL, SKI_TEMPL, 
				SKD_TEMPL, VNAME, RECID, ETYPE, JV_OTYPE, JV_JIBCL, JV_JIBSA, FERC_IND, getdate() LOAD_DATE
from			[raw].[CSKS]

--ETL Step 3

insert into		[raw].[RD_CostCenterDescription]
			   (MANDT, SPRAS, KOKRS, KOSTL, DATBI, KTEXT, LTEXT, MCTXT, LOAD_DATE)
select			MANDT, SPRAS, KOKRS, KOSTL, DATBI, KTEXT, LTEXT, MCTXT, getdate() LOAD_DATE
from			[raw].[CSKT]

--ETL Step 4

insert into		[raw].[RD_CostElementDescription]
			   (MANDT, SPRAS, KTOPL, KSTAR, KTEXT, LTEXT, MCTXT, LOAD_DATE)
select			MANDT, SPRAS, KTOPL, KSTAR, KTEXT, LTEXT, MCTXT, LOAD_DATE
from			[raw].[CSKU]
where			[SPRAS] = 'E'

--ETL Step 5
truncate table	[raw].[CostCenter]	
truncate table	[raw].[CE_Hierarchy]

--ETL Step 6
insert into		[raw].[CostCenter]
				(Mandt, Parent, Group_Node, Cost_Center, [Level], Controlling_Area)
exec			[raw].[usp_CostCenter_All]
	
insert into		[raw].[CE_Hierarchy]
				([MANDT], [Parent], [GROUP_NODE], [COST_ELEMENT], [LEVEL], [CONTROLLING_AREA])
exec			[raw].usp_CostElement;

--ETL Step 7
truncate table	[raw].[RD_ActualBudgetCostsStg]	
truncate Table	[raw].[RD_ActualBudgetCosts]

--ETL Step 8

insert into		[raw].[RD_ActualBudgetCostsStg]
				([Ledger], [ObjectNumber], [Year], [ValueType], [Version], [CostElement], [BusTran], [ValueTypeReporting], [MeasureTypeReporting], 
				 [ValueTypeDetailReporting], [StatisticsID], [ValuationView], [DebitCredit], [Currency], [PeriodBlock], [UnitOfMeasure], [ActualTC], 
				 [Month], [Value], [Type], [DebitType], [TimeStamp], [CompanyCode], [FunctionalArea], [Segment], [Fund], [Grant], [BudgetPeriod], [LoadDate])
select			[LEDNR] Ledger
				,[OBJNR] ObjectNumber
				,[GJAHR] [Year]
				,[WRTTP] [ValueType]
				,[VERSN] [Version]
				,[KSTAR] [CostElement]
				,[VRGNG] [BusTran]
				,(	select		VTYPE_BIW 
					from		[raw].COSP_VTYPE 
					where		WRTTP_OLTP	=	CS.WRTTP
					  and		VRGNG_OLTP	=	CS.VRGNG 
				 ) as ValueTypeReporting
				,(  select		MEASTYPE_BIW 
					from		[raw].COSP_VTYPE 
					where		WRTTP_OLTP	=	CS.WRTTP
					  and		VRGNG_OLTP	=	CS.VRGNG 
				 ) as MeasureTypeReporting
				,(  select		VTDETAIL_BIW			
					from		[raw].COSP_VTYPE 
					where		WRTTP_OLTP	=	CS.WRTTP
					  and		VRGNG_OLTP	=	CS.VRGNG 
				 ) as ValueTypeDetailReporting
				,(  select		VTSTAT_BIW 
					from		[raw].COSP_VTYPE 
					where		WRTTP_OLTP	=	CS.WRTTP
					  and		VRGNG_OLTP	=	CS.VRGNG 
				 ) as StatisticsID
				,(	select		VALUTYP 
					from		[raw].TKA09 
					where		KOKRS		=	substring(CS.OBJNR,3,4)
					  and		VERSN		=	CS.VERSN 
				 ) as ValuationView   
				,[BEKNZ] DebitCredit
				,[TWAER] Currency
				,[PERBL] PeriodBlock
				,[MEINH] UnitOfMeasure
				,ActualTC
				,replace(ActualTC,'WTG0','') as [Month]
				,Actual as [Value]
				,[Type] = 'Actual'
				,[BELTP] DebitType
				,[TIMESTMP]
				,[BUKRS] CompanyCode
				,[FKBER] FunctionalArea
				,[SEGMENT] Segment
				,[GEBER] Fund
				,[GRANT_NBR] [Grant]
				,[BUDGET_PD] [BudgetPeriod]
				,[LOAD_DATE] LoadDate
from			(select * 
				 from	[raw].[COSS] 
				 where	substring(OBJNR, 1, 2)	= 'KS'
				   and	GJAHR					>= datepart(YYYY,getdate())-3
				   and	WRTTP					= '04'
				   and	VERSN					= '000'
				   and	BUKRS					in ('BC01', 'GG01','EMC1','LP01')
				) CS
				unpivot 
				(Actual for [ActualTC] 
						in ( [WTG001] 
							,[WTG002]
							,[WTG003] 
							,[WTG004] 
							,[WTG005] 
							,[WTG006] 
							,[WTG007] 
							,[WTG008] 
							,[WTG009] 
							,[WTG010] 
							,[WTG011] 
							,[WTG012]  
							) 
				) as CS   
union all
		
select			 [LEDNR] Ledger
				,[OBJNR] ObjectNumber
				,[GJAHR] [Year]
				,[WRTTP] [ValueType]
				,[VERSN] [Version]
				,[KSTAR] [CostElement]
				,[VRGNG] [BusTran]
				,(	select		VTYPE_BIW 
					from		[raw].COSP_VTYPE 
					where		WRTTP_OLTP	= CS.WRTTP
					  and		VRGNG_OLTP	= CS.VRGNG 
				 ) as ValueTypeReporting
				,(  select		MEASTYPE_BIW 
					from		[raw].COSP_VTYPE 
					where		WRTTP_OLTP	=	CS.WRTTP
					  and		VRGNG_OLTP	=	CS.VRGNG 
				 ) as MeasureTypeReporting
				,(  select		VTDETAIL_BIW			
					from		[raw].COSP_VTYPE 
					where		WRTTP_OLTP	=	CS.WRTTP
					  and		VRGNG_OLTP	=	CS.VRGNG 
				 ) as ValueTypeDetailReporting
				,(  select		VTSTAT_BIW 
					from		[raw].COSP_VTYPE 
					where		WRTTP_OLTP	=	CS.WRTTP
					  and		VRGNG_OLTP	=	CS.VRGNG 
				 ) as StatisticsID
				,(	select		VALUTYP 
					from		[raw].TKA09 
					where		KOKRS		=	substring(CS.OBJNR,3,4)
					  and		VERSN		=	CS.VERSN 
				 ) as ValuatioNView   
				,[BEKNZ] DebitCredit
				,[TWAER] Currency
				,[PERBL] PeriodBlock
				,[MEINH] UnitOfMeasure
				,ActualTC
				,replace(ActualTC,'WTG0','') as [Month]
				,Actual as [Value]
				,[Type] = 'Actual'
				,[BELTP] DebitType
				,[TIMESTMP]
				,[BUKRS] CompanyCode
				,[FKBER] FunctionalArea
				,[SEGMENT] Segment
				,[GEBER] Fund
				,[GRANT_NBR] [Grant]
				,[BUDGET_PD] [BudgetPeriod]
				,[LOAD_DATE] LoadDate
from			(select * 
				 from	[raw].[COSP] 
				 where	substring(OBJNR, 1, 2)	= 'KS'
				   AND	GJAHR					>= datepart(YYYY,getdate())-3
				   AND	WRTTP					= '04'
				   AND	VERSN					= '000'
				   AND	BUKRS					in ('BC01', 'GG01','EMC1','LP01')
				) CS
				unpivot 
				(Actual for [ActualTC] 
						in ( [WTG001] 
							,[WTG002]
							,[WTG003] 
							,[WTG004] 
							,[WTG005] 
							,[WTG006] 
							,[WTG007] 
							,[WTG008] 
							,[WTG009] 
							,[WTG010] 
							,[WTG011] 
							,[WTG012]  
							) 
				) as CS   
union all 
		
select			 [LEDNR] Ledger
				,[OBJNR] ObjectNumber
				,[GJAHR] [Year]
				,[WRTTP] [ValueType]
				,[VERSN] [Version]
				,[KSTAR] [CostElement]
				,[VRGNG] [BusTran]
				,(	select		VTYPE_BIW 
					from		[raw].COSP_VTYPE 
					where		WRTTP_OLTP	=	CP.WRTTP
					  and		VRGNG_OLTP	=	CP.VRGNG 
				 ) as ValueTypeReporting
				,(  select		MEASTYPE_BIW 
					from		[raw].COSP_VTYPE 
					where		WRTTP_OLTP	=	CP.WRTTP
					  and		VRGNG_OLTP	=	CP.VRGNG 
				 ) as MeasureTypeReporting
				,(  select		VTDETAIL_BIW			
					from		[raw].COSP_VTYPE 
					where		WRTTP_OLTP	=	CP.WRTTP
					  and		VRGNG_OLTP	=	CP.VRGNG 
				 ) as ValueTypeDetailReporting
				,(  select		VTSTAT_BIW 
					from		[raw].COSP_VTYPE 
					where		WRTTP_OLTP	=	CP.WRTTP
					  and		VRGNG_OLTP	=	CP.VRGNG 
				 ) as StatisticsID
				,(	select		VALUTYP 
					from		[raw].TKA09 
					where		KOKRS		=	substring(CP.OBJNR,3,4)
					  and		VERSN		=	CP.VERSN 
				 ) as ValuatioNView   
				,[BEKNZ] DebitCredit
				,[TWAER] Currency
				,[PERBL] PeriodBlock
				,[MEINH] UnitOfMeasure
				,ActualTC
				,replace(ActualTC,'WTG0','') as [Month]
				,Actual as [Value]
				,[Type] = 'Actual'
				,[BELTP] DebitType
				,[TIMESTMP]
				,[BUKRS] CompanyCode
				,[FKBER] FunctionalArea
				,[SEGMENT] Segment
				,[GEBER] Fund
				,[GRANT_NBR] [Grant]
				,[BUDGET_PD] [BudgetPeriod]
				,[LOAD_DATE] LoadDate
from			(select * 
				 from	[raw].[COSP] 
				 where	substring(OBJNR, 1, 2)	= 'KS'
				   and	GJAHR					>= datepart(YYYY,getdate())-3
				   and	WRTTP					= '01'
				   and	VERSN					= '000'
				   and	BUKRS					in ('BC01', 'GG01','EMC1','LP01')
				) CP
				unpivot 
				(Actual for [ActualTC] 
						in ( [WTG001] 
							,[WTG002]
							,[WTG003] 
							,[WTG004] 
							,[WTG005] 
							,[WTG006] 
							,[WTG007] 
							,[WTG008] 
							,[WTG009] 
							,[WTG010] 
							,[WTG011] 
							,[WTG012]  
							) 
				) as CP   

--ETL Step 9

insert into		[raw].RD_ActualBudgetCostsStg
select			 [LEDNR] Ledger
				,[OBJNR] ObjectNumber
				,[GJAHR] [Year]
				,[WRTTP] [ValueType]
				,[VERSN] [Version]
				,[KSTAR] [CostElement]
				,[VRGNG] [BusTran]
				,(	select		VTYPE_BIW 
					from		[raw].COSP_VTYPE 
					where		WRTTP_OLTP	= CS.WRTTP
					  and		VRGNG_OLTP	= CS.VRGNG 
				 ) as ValueTypeReporting
				,(  select		MEASTYPE_BIW 
					from		[raw].COSP_VTYPE 
					where		WRTTP_OLTP	= CS.WRTTP
					  and		VRGNG_OLTP	= CS.VRGNG 
				 ) as MeasureTypeReporting
				,(  select		VTDETAIL_BIW			
					from		[raw].COSP_VTYPE 
					where		WRTTP_OLTP	= CS.WRTTP
					  and		VRGNG_OLTP	= CS.VRGNG 
				 ) as ValueTypeDetailReporting
				,(  select		VTSTAT_BIW 
					from		[raw].COSP_VTYPE 
					where		WRTTP_OLTP	= CS.WRTTP
					  and		VRGNG_OLTP	= CS.VRGNG 
				 ) as StatisticsID
				,(	select		VALUTYP 
					from		[raw].TKA09 
					where		KOKRS		=  substring(CS.OBJNR,3,4)
					  and		VERSN		= CS.VERSN 
				 ) as ValuatioNView   
				,[BEKNZ] DebitCredit
				,[TWAER] Currency
				,[PERBL] PeriodBlock
				,[MEINH] UnitOfMeasure
				,ActualTC
				,replace(ActualTC,'WTG0','') as [Month]
				,Actual as [Value]
				,[Type] = 'Actual'
				,[BELTP] DebitType
				,[TIMESTMP]
				,[BUKRS] CompanyCode
				,[FKBER] FunctionalArea
				,[SEGMENT] Segment
				,[GEBER] Fund
				,[GRANT_NBR] [Grant]
				,[BUDGET_PD] [BudgetPeriod]
				,[LOAD_DATE] LoadDate
from			(select * 
				 from	[raw].[COSS] 
				 where	substring(OBJNR, 1, 2)	= 'KS'
				   AND	GJAHR					between 2023 and 2026
				   AND	WRTTP					= '04'
				   AND	VERSN					= '000'
				   AND	BUKRS					in ('BC01', 'GG01','EMC1','LP01')
				) CS
				unpivot 
				(Actual for [ActualTC] 
						in ( [WTG001] 
							,[WTG002]
							,[WTG003] 
							,[WTG004] 
							,[WTG005] 
							,[WTG006] 
							,[WTG007] 
							,[WTG008] 
							,[WTG009] 
							,[WTG010] 
							,[WTG011] 
							,[WTG012]  
							) 
				) as CS   
union all
		
select			 [LEDNR] Ledger
				,[OBJNR] ObjectNumber
				,[GJAHR] [Year]
				,[WRTTP] [ValueType]
				,[VERSN] [Version]
				,[KSTAR] [CostElement]
				,[VRGNG] [BusTran]
				,(	select		VTYPE_BIW 
					from		[raw].COSP_VTYPE 
					where		WRTTP_OLTP	= CS.WRTTP
					  and		VRGNG_OLTP	= CS.VRGNG 
				 ) as ValueTypeReporting
				,(  select		MEASTYPE_BIW 
					from		[raw].COSP_VTYPE 
					where		WRTTP_OLTP	= CS.WRTTP
					  and		VRGNG_OLTP	= CS.VRGNG 
				 ) as MeasureTypeReporting
				,(  select		VTDETAIL_BIW			
					from		[raw].COSP_VTYPE 
					where		WRTTP_OLTP	= CS.WRTTP
					  and		VRGNG_OLTP	= CS.VRGNG 
				 ) as ValueTypeDetailReporting
				,(  select		VTSTAT_BIW 
					from		[raw].COSP_VTYPE 
					where		WRTTP_OLTP	= CS.WRTTP
					  and		VRGNG_OLTP	= CS.VRGNG 
				 ) as StatisticsID
				,(	select		VALUTYP 
					from		[raw].TKA09 
					where		KOKRS		=  substring(CS.OBJNR,3,4)
					  and		VERSN		= CS.VERSN 
				 ) as ValuatioNView   
				,[BEKNZ] DebitCredit
				,[TWAER] Currency
				,[PERBL] PeriodBlock
				,[MEINH] UnitOfMeasure
				,ActualTC
				,replace(ActualTC,'WTG0','') as [Month]
				,Actual as [Value]
				,[Type] = 'Actual'
				,[BELTP] DebitType
				,[TIMESTMP]
				,[BUKRS] CompanyCode
				,[FKBER] FunctionalArea
				,[SEGMENT] Segment
				,[GEBER] Fund
				,[GRANT_NBR] [Grant]
				,[BUDGET_PD] [BudgetPeriod]
				,[LOAD_DATE] LoadDate
from			(select * 
				 from	[raw].[COSP] 
				 where	substring(OBJNR, 1, 2)	= 'KS'
				   AND	GJAHR					between 2023 and 2026
				   AND	WRTTP					= '04'
				   AND	VERSN					= '000'
				   AND	BUKRS					in ('BC01', 'GG01','EMC1','LP01')
				) CS
				unpivot 
				(Actual for [ActualTC] 
						in ( [WTG001] 
							,[WTG002]
							,[WTG003] 
							,[WTG004] 
							,[WTG005] 
							,[WTG006] 
							,[WTG007] 
							,[WTG008] 
							,[WTG009] 
							,[WTG010] 
							,[WTG011] 
							,[WTG012]  
							) 
				) as CS   
union all 
		
select			 [LEDNR] Ledger
				,[OBJNR] ObjectNumber
				,[GJAHR] [Year]
				,[WRTTP] [ValueType]
				,[VERSN] [Version]
				,[KSTAR] [CostElement]
				,[VRGNG] [BusTran]
				,(	select		VTYPE_BIW 
					from		[raw].COSP_VTYPE 
					where		WRTTP_OLTP	= CP.WRTTP
					  and		VRGNG_OLTP	= CP.VRGNG 
				 ) as ValueTypeReporting
				,(  select		MEASTYPE_BIW 
					from		[raw].COSP_VTYPE 
					where		WRTTP_OLTP	= CP.WRTTP
					  and		VRGNG_OLTP	= CP.VRGNG 
				 ) as MeasureTypeReporting
				,(  select		VTDETAIL_BIW			
					from		[raw].COSP_VTYPE 
					where		WRTTP_OLTP	= CP.WRTTP
					  and		VRGNG_OLTP	= CP.VRGNG 
				 ) as ValueTypeDetailReporting
				,(  select		VTSTAT_BIW 
					from		[raw].COSP_VTYPE 
					where		WRTTP_OLTP	= CP.WRTTP
					  and		VRGNG_OLTP	= CP.VRGNG 
				 ) as StatisticsID
				,(	select		VALUTYP 
					from		[raw].TKA09 
					where		KOKRS		=	substring(CP.OBJNR,3,4)
					  and		VERSN		=	CP.VERSN 
				 ) as ValuatioNView   
				,[BEKNZ] DebitCredit
				,[TWAER] Currency
				,[PERBL] PeriodBlock
				,[MEINH] UnitOfMeasure
				,ActualTC
				,replace(ActualTC,'WTG0','') as [Month]
				,Actual as [Value]
				,[Type] = 'Actual'
				,[BELTP] DebitType
				,[TIMESTMP]
				,[BUKRS] CompanyCode
				,[FKBER] FunctionalArea
				,[SEGMENT] Segment
				,[GEBER] Fund
				,[GRANT_NBR] [Grant]
				,[BUDGET_PD] [BudgetPeriod]
				,[LOAD_DATE] LoadDate
from			(select * 
				 from	[raw].[COSP] 
				 where	substring(OBJNR, 1, 2)	= 'KS'
				   AND	GJAHR					between 2023 and 2026
				   AND	WRTTP					= '01'
				   AND	VERSN					= '000'
				   AND	BUKRS					in ('BC01', 'GG01','EMC1','LP01')
				) CP
				unpivot 
				(Actual for [ActualTC] 
						in ( [WTG001] 
							,[WTG002]
							,[WTG003] 
							,[WTG004] 
							,[WTG005] 
							,[WTG006] 
							,[WTG007] 
							,[WTG008] 
							,[WTG009] 
							,[WTG010] 
							,[WTG011] 
							,[WTG012]  
							) 
				) as CP   

--ETL Step 10

insert into		[raw].RD_ActualBudgetCosts
select			[Ledger]
				,[ObjectNumber]
				,ControllingArea
				,CostCenter
				,(select	ltext 
				  from		[raw].RD_CostCenterDescription ccd
				  where		ccd.KOKRS			= 'IM01' 
					and		ccd.KOSTL			= CostCenter 
					and		DATBI				= '9999-12-31' 
				 ) as CostCentrDescription
				,case when Valuetype != '04' 
				     then (select	BUKRS 
							from	[raw].RD_CostCenter   cc 
							where	cc.KOSTL	= substring(OBJECTNUMBER,7,10) 
							  and	DATBI		= '9999-12-31' 
						  )
				 else CompanyCode end  as CompanyCode  
				,[Year]
				,[ValueType]
				,[Version]
				,[CostElement]	  
				,(select	KTEXT 
				  from		[raw].[RD_CostElementDescription] CED
				  where		SPRAS			= 'E' 
				    and		KTOPL			= 'ISCO'
				    and		KSTAR			= [CostElement] 
				 ) as CostElementDesciption           
				,[BusTran]
				,[ValueTypeReporting]
				,[MeasureTypeReporting]
				,[ValueTypeDetailReporting]
				,[StatisticsID]
				,[ValuationView]
				,[DebitCredit]
				,[Currency]
				,[PeriodBlock]
				,[UnitOfMeasure]
				,[ActualTC]
				,[Month]
				,[Value]
				,[Type]
				,[DebitType]
				,[TimeStamp]
				,[FunctionalArea]
				,[Segment]
				,[Fund]
				,[Grant]
				,[BudgetPeriod]
				,[LoadDate]
from			(select		[Ledger]
							,[ObjectNumber]
							,substring(OBJECTNUMBER,3,4) as ControllingArea
							,substring(OBJECTNUMBER,7,10) as CostCenter
							,CompanyCode
							,[Year]
							,[ValueType]
							,[Version]
							,[CostElement]
							,[BusTran]
							,[ValueTypeReporting]
							,[MeasureTypeReporting]
							,[ValueTypeDetailReporting]
							,[StatisticsID]
							,[ValuationView]
							,[DebitCredit]
							,[Currency]
							,[PeriodBlock]
							,[UnitOfMeasure]
							,[ActualTC]
							,[Month]
							,[Value]
							,[Type]
							,[DebitType]
							,[TimeStamp]
							,[FunctionalArea]
							,[Segment]
							,[Fund]
							,[Grant]
							,[BudgetPeriod]
							,[LoadDate]
				from		[raw].[RD_ActualBudgetCostsStg]
				) A

--ETL Step 11

truncate Table	[raw].RD_CostElementHierarchy	

--ETL Step 12

insert into		[raw].RD_CostElementHierarchy
select			[MANDT]
				,[CONTROLLING_AREA]
				,[LEVEL_NODE] as [CE_LEVEL_NODE]
				,[LEVEL1] AS [CE_LEVEL1]
				,[LEVEL1_DESCRIPTION] AS [CE_LEVEL1_DESCRIPTION]
				,[LEVEL2] AS [CE_LEVEL2]
				,[LEVEL2_DESCRIPTION] AS [CE_LEVEL2_DESCRIPTION]
				,[LEVEL3] AS [CE_LEVEL3] 
				,[LEVEL3_DESCRIPTION] AS [CE_LEVEL3_DESCRIPTION]
				,[LEVEL4] AS [CE_LEVEL4]
				,[LEVEL4_DESCRIPTION] AS [CE_LEVEL4_DESCRIPTION]
				,[LEVEL5] AS [CE_LEVEL5]
				,[LEVEL5_DESCRIPTION] AS [CE_LEVEL5_DESCRIPTION]
				,[LEVEL6] AS [CE_LEVEL6]
				,[LEVEL6_DESCRIPTION] AS [CE_LEVEL6_DESCRIPTION]
				,[LEVEL7] AS [CE_LEVEL7]
				,[LEVEL7_DESCRIPTION] AS [CE_LEVEL7_DESCRIPTION]
				,[LEVEL8] AS [CE_LEVEL8]
				,[LEVEL8_DESCRIPTION] AS [CE_LEVEL8_DESCRIPTION]
				,[LEVEL9] AS [CE_LEVEL9]
				,[LEVEL9_DESCRIPTION] AS [CE_LEVEL9_DESCRIPTION]
				,[LEVEL10] AS [CE_LEVEL10]
				,[LEVEL10_DESCRIPTION] AS [CE_LEVEL10_DESCRIPTION]
				,[LEVEL11] AS [CE_LEVEL11]
				,[LEVEL11_DESCRIPTION] AS [CE_LEVEL11_DESCRIPTION]
from			[raw].[CE_Hierarchy_Flat_Level]

--ETL Step 13

truncate table	[raw].RD_CostCenterHierarchy_all	

--ETL Step 14

insert into		[raw].RD_CostCenterHierarchy_All
select			[MANDT]
				,[CONTROLLING_AREA]
				,[LEVEL_NODE]
				,[LEVEL1]
				,[LEVEL1_DESCRIPTION]
				,[LEVEL2]
				,[LEVEL2_DESCRIPTION]
				,[LEVEL3]
				,[LEVEL3_DESCRIPTION]
				,[LEVEL4]
				,[LEVEL4_DESCRIPTION]
				,[LEVEL5]
				,[LEVEL5_DESCRIPTION]
				,[LEVEL6]
				,[LEVEL6_DESCRIPTION]
				,[LEVEL7]
				,[LEVEL7_DESCRIPTION]
				,[LEVEL8]
				,[LEVEL8_DESCRIPTION]
				,[LEVEL9]
				,[LEVEL9_DESCRIPTION]
				,[LEVEL10]
				,[LEVEL10_DESCRIPTION]
				,[LEVEL11]
				,[LEVEL11_DESCRIPTION]
from			[raw].[CC_Hierarchy_All_BU_Flat_Level]

--ETL Step 15

Truncate Table	[raw].RD_Cost_All	

--ETL Step 16

Insert into		[raw].RD_Cost_All
select			[Ledger]
				,[ObjectNumber]
				,[ControllingArea]
				,[CostCenter]
				,[CostCentrDescription]
				,[LEVEL1]
				,[LEVEL1_DESCRIPTION]
				,[LEVEL2]
				,[LEVEL2_DESCRIPTION]
				,[LEVEL3]
				,[LEVEL3_DESCRIPTION]
				,[LEVEL4]
				,[LEVEL4_DESCRIPTION]
				,[LEVEL5]
				,[LEVEL5_DESCRIPTION]
				,[LEVEL6]
				,[LEVEL6_DESCRIPTION]
				,[LEVEL7]
				,[LEVEL7_DESCRIPTION]
				,[LEVEL8]
				,[LEVEL8_DESCRIPTION]
				,[LEVEL9]
				,[LEVEL9_DESCRIPTION]
				,[LEVEL10]
				,[LEVEL10_DESCRIPTION]
				,[LEVEL11]
				,[LEVEL11_DESCRIPTION]
				,[CompanyCode]
				,[Year]
				,[ValueType]
				,[Version]
				,[CostElement]
				,[CostElementDesciption]
				,[CE_LEVEL1]
				,[LEVEL1_DESCRIPTION] [CE_LEVEL1_DESCRIPTION]
				,[CE_LEVEL2]
				,[CE_LEVEL2_DESCRIPTION]
				,[CE_LEVEL3] 
				,[CE_LEVEL3_DESCRIPTION]
				,[CE_LEVEL4]
				,[CE_LEVEL4_DESCRIPTION]
				,[CE_LEVEL5]
				,[CE_LEVEL5_DESCRIPTION]
				,[CE_LEVEL6]
				,[CE_LEVEL6_DESCRIPTION]
				,[CE_LEVEL7]
				,[CE_LEVEL7_DESCRIPTION]
				,[CE_LEVEL8]
				,[CE_LEVEL8_DESCRIPTION]
				,[CE_LEVEL9]
				,[CE_LEVEL9_DESCRIPTION]
				,[CE_LEVEL10]
				,[CE_LEVEL10_DESCRIPTION]
				,[CE_LEVEL11]
				,[CE_LEVEL11_DESCRIPTION]
				,[BusTran]
				,[ValueTypeReporting]
				,[MeasureTypeReporting]
				,[ValueTypeDetailReporting]
				,[StatistisID]
				,[ValuatioNView]
				,[DebitCredit]
				,[Currency]
				,[PeriodBlock]
				,[UnitOfMeasure]
				,[ActualTC]
				,[Month]
				,[Value]
				,[Type]
				,[DebitType]
				,[TIMESTMP]
				,[FunctionalArea]
				,[Segment]
				,[Fund]
				,[Grant]
				,[BudgetPeriod]
				,[LoadDate]
from			[raw].[RD_ActualBudgetCosts] C
left join		(select distinct	* 
				 from				[raw].[RD_CostCenterHierarchy]
				 ) H
   on			C.CostCenter		= H.LEVEL_NODE
left join		(select distinct	* 
				 from				[raw].[RD_CostElementHierarchy]
				 where				CE_LEVEL1 = 'TABLE600'  
				) E
   on			C.CostElement		= E.CE_LEVEL_NODE

	
