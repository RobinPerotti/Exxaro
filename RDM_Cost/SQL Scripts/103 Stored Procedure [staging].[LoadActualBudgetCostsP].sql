/****** Object:  StoredProcedure [staging].[LoadCostCenter]    Script Date: 2026/06/03 10:06:48 PM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO


/********************************************************************************************/
/*	NAME:       staging.LoadActualBudgetCostsP												*/
/*	PURPOSE:	Return Current Actuals and Budgets from SAP Tables with Year Parameters.	*/
/********************************************************************************************/
/*	AUTHOR:          Robin Perotti															*/
/*	CREATED:         2026-06-03																*/
/********************************************************************************************/
/*	DEPENDENCIES:   RDM_Finance.[staging].[COSS]											*/
/*					RDM_Finance.[staging].[COSP_VTYPE]										*/
/*					RDM_Finance.[staging].[TKA09]											*/
/*					RDM_Finance.[staging].[COSP]											*/
/********************************************************************************************/
/*	PARAMETERS:      @YearFrom	int															*/
/*					 @YearTo	int															*/
/********************************************************************************************/
/*	MODIFICATION HISTORY:																	*/
/*	Date		|	Developer			|	Description										*/
/* ------------ |----------------------	|---------------------------------------------------*/
/* 2026-06-03	|	Robin Perotti		|	Initial creation.								*/
/********************************************************************************************/

create procedure [staging].[LoadActualBudgetCostsP]
	(@YearFrom int, @YearTo int)
as
begin
  set nocount on
  -- Set Parameters if not set to the last two years
  if isnull(@YearFrom,0) = 0
	begin
		select @YearFrom = datepart(YYYY,getdate())-1
	end

  if isnull(@YearTo,0) = 0
	begin
		select @YearTo = datepart(YYYY,getdate())
	end		

  /* ---------- Costs Temp Table ---------- */
  --Delete Costs Temp Table If it Exists
  if object_id('tempdb..#Costs') is not null drop table #Costs
  
  --Create Costs Temp Table
  create table #Costs
				(
				[Ledger]					[nvarchar](2)		null,
				[ObjectNumber]				[nvarchar](22)		null,
				[Year]						[nvarchar](4)		null,
				[ValueType]					[nvarchar](2)		null,
				[Version]					[nvarchar](3)		null,
				[CostElement]				[nvarchar](10)		null,
				[BusTran]					[nvarchar](4)		null,
				[ValueTypeReporting]		[nvarchar](3)		null,
				[MeasureTypeReporting]		[nvarchar](6)		null,
				[ValueTypeDetailReporting]	[nvarchar](2)		null,
				[StatisticsID]				[nvarchar](1)		null,
				[ValuationView]				[nvarchar](1)		null,
				[DebitCredit]				[nvarchar](1)		null,
				[Currency]					[nvarchar](5)		null,
				[PeriodBlock]				[nvarchar](3)		null,
				[UnitOfMeasure]				[nvarchar](3)		null,
				[ActualTC]					[nvarchar](128)		null,
				[Month]						[nvarchar](4000)	null,
				[Value]						[numeric](28, 2)	null,
				[Type]						[nvarchar](6)		null,
				[DebitType]					[nvarchar](1)		null,
				[TIMESTMP]					[numeric](28, 0)	null,
				[CompanyCode]				[nvarchar](4)		null,
				[FunctionalArea]			[nvarchar](16)		null,
				[Segment]					[nvarchar](10)		null,
				[Fund]						[nvarchar](10)		null,
				[Grant]						[nvarchar](20)		null,
				[BudgetPeriod]				[nvarchar](10)		null,
				[LoadDate]					[datetime]			null
				) 
    
	
  --Insert Actuals from COSS
  insert into #Costs
			([Ledger], [ObjectNumber], [Year], [ValueType], [Version], [CostElement], [BusTran], [ValueTypeReporting], [MeasureTypeReporting], [ValueTypeDetailReporting], [StatisticsID], 
			[ValuationView], [DebitCredit], [Currency], [PeriodBlock], [UnitOfMeasure], [ActualTC], [Month], [Value], [Type], [DebitType], [TIMESTMP], [CompanyCode], 
			[FunctionalArea], [Segment], [Fund], [Grant], [BudgetPeriod], [LoadDate])
  select	 [LEDNR]							[Ledger]
			,[OBJNR]							[ObjectNumber]
			,[GJAHR]							[Year]
			,[WRTTP]							[ValueType]
			,[VERSN]							[Version]
			,[KSTAR]							[CostElement]
			,[VRGNG]							[BusTran]
	  		,(select VTYPE_BIW 
				from [staging].[COSP_VTYPE] 
				where WRTTP_OLTP = CS.WRTTP
				  and VRGNG_OLTP = CS.VRGNG
			 )									[ValueTypeReporting]
			,(select MEASTYPE_BIW 
				from [staging].[COSP_VTYPE] 
				where WRTTP_OLTP = CS.WRTTP
				  and VRGNG_OLTP = CS.VRGNG
			 )									[MeasureTypeReporting]
			,(select VTDETAIL_BIW 
				from [staging].[COSP_VTYPE] 
				where WRTTP_OLTP = CS.WRTTP
				  and VRGNG_OLTP = CS.VRGNG
			 )									[ValueTypeDetailReporting]
			,(select VTSTAT_BIW 
				from [staging].[COSP_VTYPE] 
				where WRTTP_OLTP = CS.WRTTP
				  and VRGNG_OLTP = CS.VRGNG
			 )									[StatisticsID]
			,(select VALUTYP 
				from [staging].[TKA09] k
				where substring(CS.OBJNR,3,4) = k.KOKRS
				  and CS.VERSN				  = k.VERSN
			 )									[ValuationView]  
			,[BEKNZ]							[DebitCredit]
			,[TWAER]							[Currency]
			,[PERBL]							[PeriodBlock]
			,[MEINH]							[UnitOfMeasure]
			,ActualTC
			,replace(ActualTC,'WTG0','')		[Month]
			,Actual								[Value]
			,[Type] = 'Actual'
			,[BELTP]							[DebitType]
			,[TIMESTMP]
			,[BUKRS]							[CompanyCode]
			,[FKBER]							[FunctionalArea]
			,[SEGMENT]							[Segment]
			,[GEBER]							[Fund]
			,[GRANT_NBR]						[Grant]
			,[BUDGET_PD]						[BudgetPeriod]
			,[LOAD_DATE]						[LoadDate]
  from		(select * 
			from [staging].[COSS] 
			where substring(OBJNR, 1, 2) = 'KS'
			  and GJAHR					 between @YearFrom and @YearTo
			  and WRTTP					 = '04'
			  and VERSN					 = '000'
			  and BUKRS					in ('BC01', 'GG01','EMC1','LP01')
			) CS
		  unpivot 
			(Actual for [ActualTC] 
				in		([WTG001] 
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

  --Insert Budgets from COSS
  insert into #Costs
			([Ledger], [ObjectNumber], [Year], [ValueType], [Version], [CostElement], [BusTran], [ValueTypeReporting], [MeasureTypeReporting], [ValueTypeDetailReporting], [StatisticsID], 
			[ValuationView], [DebitCredit], [Currency], [PeriodBlock], [UnitOfMeasure], [ActualTC], [Month], [Value], [Type], [DebitType], [TIMESTMP], [CompanyCode], 
			[FunctionalArea], [Segment], [Fund], [Grant], [BudgetPeriod], [LoadDate])
  select	 [LEDNR]							[Ledger]
			,[OBJNR]							[ObjectNumber]
			,[GJAHR]							[Year]
			,[WRTTP]							[ValueType]
			,[VERSN]							[Version]
			,[KSTAR]							[CostElement]
			,[VRGNG]							[BusTran]
	  		,(select VTYPE_BIW 
				from [staging].[COSP_VTYPE] 
				where WRTTP_OLTP = CS.WRTTP
				  and VRGNG_OLTP = CS.VRGNG
			 )									[ValueTypeReporting]
			,(select MEASTYPE_BIW 
				from [staging].[COSP_VTYPE] 
				where WRTTP_OLTP = CS.WRTTP
				  and VRGNG_OLTP = CS.VRGNG
			 )									[MeasureTypeReporting]
			,(select VTDETAIL_BIW 
				from [staging].[COSP_VTYPE] 
				where WRTTP_OLTP = CS.WRTTP
				  and VRGNG_OLTP = CS.VRGNG
			 )									[ValueTypeDetailReporting]
			,(select VTSTAT_BIW 
				from [staging].[COSP_VTYPE] 
				where WRTTP_OLTP = CS.WRTTP
				  and VRGNG_OLTP = CS.VRGNG
			 )									[StatisticsID]
			,(select VALUTYP 
				from [staging].[TKA09] k
				where substring(CS.OBJNR,3,4) = k.KOKRS
				  and CS.VERSN				  = k.VERSN
			 )									[ValuationView]  
			,[BEKNZ]							[DebitCredit]
			,[TWAER]							[Currency]
			,[PERBL]							[PeriodBlock]
			,[MEINH]							[UnitOfMeasure]
			,ActualTC
			,replace(ActualTC,'WTG0','')		[Month]
			,Actual								[Value]
			,[Type] = 'Budget'
			,[BELTP]							[DebitType]
			,[TIMESTMP]
			,[BUKRS]							[CompanyCode]
			,[FKBER]							[FunctionalArea]
			,[SEGMENT]							[Segment]
			,[GEBER]							[Fund]
			,[GRANT_NBR]						[Grant]
			,[BUDGET_PD]						[BudgetPeriod]
			,[LOAD_DATE]						[LoadDate]
  from		(select * 
			from [staging].[COSS] 
			where substring(OBJNR, 1, 2) = 'KS'
			  and GJAHR					 between @YearFrom and @YearTo
			  and WRTTP					 = '01'
			  and VERSN					 = '000'
			  and BUKRS					in ('BC01', 'GG01','EMC1','LP01')
			) CS
		  unpivot 
			(Actual for [ActualTC] 
				in		([WTG001] 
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

  --Insert Actuals from COSP
  insert into #Costs
			([Ledger], [ObjectNumber], [Year], [ValueType], [Version], [CostElement], [BusTran], [ValueTypeReporting], [MeasureTypeReporting], [ValueTypeDetailReporting], [StatisticsID], 
			[ValuationView], [DebitCredit], [Currency], [PeriodBlock], [UnitOfMeasure], [ActualTC], [Month], [Value], [Type], [DebitType], [TIMESTMP], [CompanyCode], 
			[FunctionalArea], [Segment], [Fund], [Grant], [BudgetPeriod], [LoadDate])
  select	 [LEDNR]							[Ledger]
			,[OBJNR]							[ObjectNumber]
			,[GJAHR]							[Year]
			,[WRTTP]							[ValueType]
			,[VERSN]							[Version]
			,[KSTAR]							[CostElement]
			,[VRGNG]							[BusTran]
	  		,(select VTYPE_BIW 
				from [staging].[COSP_VTYPE] 
				where WRTTP_OLTP = CS.WRTTP
				  and VRGNG_OLTP = CS.VRGNG
			 )									[ValueTypeReporting]
			,(select MEASTYPE_BIW 
				from [staging].[COSP_VTYPE] 
				where WRTTP_OLTP = CS.WRTTP
				  and VRGNG_OLTP = CS.VRGNG
			 )									[MeasureTypeReporting]
			,(select VTDETAIL_BIW 
				from [staging].[COSP_VTYPE] 
				where WRTTP_OLTP = CS.WRTTP
				  and VRGNG_OLTP = CS.VRGNG
			 )									[ValueTypeDetailReporting]
			,(select VTSTAT_BIW 
				from [staging].[COSP_VTYPE] 
				where WRTTP_OLTP = CS.WRTTP
				  and VRGNG_OLTP = CS.VRGNG
			 )									[StatisticsID]
			,(select VALUTYP 
				from [staging].[TKA09] k
				where substring(CS.OBJNR,3,4) = k.KOKRS
				  and CS.VERSN				  = k.VERSN
			 )									[ValuationView]  
			,[BEKNZ]							[DebitCredit]
			,[TWAER]							[Currency]
			,[PERBL]							[PeriodBlock]
			,[MEINH]							[UnitOfMeasure]
			,ActualTC
			,replace(ActualTC,'WTG0','')		[Month]
			,Actual								[Value]
			,[Type] = 'Actual'
			,[BELTP]							[DebitType]
			,[TIMESTMP]
			,[BUKRS]							[CompanyCode]
			,[FKBER]							[FunctionalArea]
			,[SEGMENT]							[Segment]
			,[GEBER]							[Fund]
			,[GRANT_NBR]						[Grant]
			,[BUDGET_PD]						[BudgetPeriod]
			,[LOAD_DATE]						[LoadDate]
  from		(select * 
			from [staging].[COSP] 
			where substring(OBJNR, 1, 2) = 'KS'
			  and GJAHR					 between @YearFrom and @YearTo
			  and WRTTP					 = '04'
			  and VERSN					 = '000'
			  and BUKRS					in ('BC01', 'GG01','EMC1','LP01')
			) CS
			unpivot 
			(Actual for [ActualTC] 
			in			([WTG001] 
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

  
  --Insert Budgets from COSP
  insert into #Costs
			([Ledger], [ObjectNumber], [Year], [ValueType], [Version], [CostElement], [BusTran], [ValueTypeReporting], [MeasureTypeReporting], [ValueTypeDetailReporting], [StatisticsID], 
			[ValuationView], [DebitCredit], [Currency], [PeriodBlock], [UnitOfMeasure], [ActualTC], [Month], [Value], [Type], [DebitType], [TIMESTMP], [CompanyCode], 
			[FunctionalArea], [Segment], [Fund], [Grant], [BudgetPeriod], [LoadDate])
  select	 [LEDNR]							[Ledger]
			,[OBJNR]							[ObjectNumber]
			,[GJAHR]							[Year]
			,[WRTTP]							[ValueType]
			,[VERSN]							[Version]
			,[KSTAR]							[CostElement]
			,[VRGNG]							[BusTran]
	  		,(select VTYPE_BIW 
				from [staging].[COSP_VTYPE] 
				where WRTTP_OLTP = CP.WRTTP
				  and VRGNG_OLTP = CP.VRGNG
			 )									[ValueTypeReporting]
			,(select MEASTYPE_BIW 
				from [staging].[COSP_VTYPE] 
				where WRTTP_OLTP = CP.WRTTP
				  and VRGNG_OLTP = CP.VRGNG
			 )									[MeasureTypeReporting]
			,(select VTDETAIL_BIW 
				from [staging].[COSP_VTYPE] 
				where WRTTP_OLTP = CP.WRTTP
				  and VRGNG_OLTP = CP.VRGNG
			 )									[ValueTypeDetailReporting]
			,(select VTSTAT_BIW 
				from [staging].[COSP_VTYPE] 
				where WRTTP_OLTP = CP.WRTTP
				  and VRGNG_OLTP = CP.VRGNG
			 )									[StatisticsID]
			,(select VALUTYP 
				from [staging].[TKA09] k
				where substring(CP.OBJNR,3,4) = k.KOKRS
				  and CP.VERSN				  = k.VERSN
			 )									[ValuationView]  
			,[BEKNZ]							[DebitCredit]
			,[TWAER]							[Currency]
			,[PERBL]							[PeriodBlock]
			,[MEINH]							[UnitOfMeasure]
			,ActualTC
			,replace(ActualTC,'WTG0','')		[Month]
			,Actual								[Value]
			,[Type] = 'Budget'
			,[BELTP]							[DebitType]
			,[TIMESTMP]
			,[BUKRS]							[CompanyCode]
			,[FKBER]							[FunctionalArea]
			,[SEGMENT]							[Segment]
			,[GEBER]							[Fund]
			,[GRANT_NBR]						[Grant]
			,[BUDGET_PD]						[BudgetPeriod]
			,[LOAD_DATE]						[LoadDate]
  from		(select * 
			from [staging].[COSP] 
			where substring(OBJNR, 1, 2) =	'KS'
			  and GJAHR					 between @YearFrom and @YearTo
			  and WRTTP					 =	'01'
			  and VERSN					 =	'000'
			  and BUKRS					 in	('BC01', 'GG01','EMC1','LP01')
			) CP
			unpivot 
			(Actual for [ActualTC] 
				in		([WTG001] 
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

  /* ---------- RESULT ---------- */
  --Insert All Temp Data into Staging.ActualBudgetCosts
  insert into	staging.ActualBudgetCosts
				([Ledger], [ObjectNumber], [Year], [ValueType], [Version], [CostElement], [BusTran], [ValueTypeReporting], [MeasureTypeReporting], [ValueTypeDetailReporting], [StatisticsID], 
				[ValuationView], [DebitCredit], [Currency], [PeriodBlock], [UnitOfMeasure], [ActualTC], [Month], [Value], [Type], [DebitType], [TIMESTMP], [CompanyCode], 
				[FunctionalArea], [Segment], [Fund], [Grant], [BudgetPeriod], [LoadDate])
  select distinct 
                [Ledger], [ObjectNumber], [Year], [ValueType], [Version], [CostElement], [BusTran], [ValueTypeReporting], [MeasureTypeReporting], [ValueTypeDetailReporting], [StatisticsID], 
				[ValuationView], [DebitCredit], [Currency], [PeriodBlock], [UnitOfMeasure], [ActualTC], [Month], [Value], [Type], [DebitType], [TIMESTMP], [CompanyCode], 
				[FunctionalArea], [Segment], [Fund], [Grant], [BudgetPeriod], [LoadDate]
  from          #Costs
  order by		[CompanyCode], [Type], [Year], [Month]

end
go


