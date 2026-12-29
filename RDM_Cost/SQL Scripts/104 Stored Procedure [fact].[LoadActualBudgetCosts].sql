set ansi_nulls on
go

set quoted_identifier on
go



/********************************************************************************************/
/*	NAME:       fact.LoadActualBudgetCosts													*/
/*	PURPOSE:	Return Current Actuals and Budgets from SAP Tables.							*/
/********************************************************************************************/
/*	AUTHOR:          Robin Perotti															*/
/*	CREATED:         2026-06-03																*/
/********************************************************************************************/
/*	DEPENDENCIES:   RDM_Finance.[staging].[ActualBudgetCosts]								*/
/*					RDM_Finance.[ecc].[RD_CostCenter]										*/
/*					RDM_Finance.[ecc].[RD_CostCenterDescription]							*/
/*					RDM_Finance.[ecc].[RD_CostElementDescription]							*/
/*					RDM_Finance.[fact].[ActualBudgetCosts]									*/
/********************************************************************************************/
/*	PARAMETERS:      No Input Parameters Required											*/
/********************************************************************************************/
/*	MODIFICATION HISTORY:																	*/
/*	Date		|	Developer			|	Description										*/
/* ------------ |----------------------	|---------------------------------------------------*/
/* 2026-06-03	|	Robin Perotti		|	Initial creation.								*/
/********************************************************************************************/

create procedure [fact].[LoadActualBudgetCosts]

as
begin
  set nocount on

  /* ---------- Costs Temp Table ---------- */
  --Delete Costs Temp Table If it Exists
  if object_id('tempdb..#Costs') is not null drop table #Costs
  
  --Create Costs Temp Table
  create table #Costs
				(
				[Ledger]					[nvarchar](2)		null,
				[ObjectNumber]				[nvarchar](22)		null,
				[ControllingArea]			[nvarchar](4)		null,
				[CostCenter]				[nvarchar](10)		null,
				[CostCentrDescription]		[nvarchar](40)		null,
				[CompanyCode]				[nvarchar](4)		null,
				[Year]						[nvarchar](4)		null,
				[ValueType]					[nvarchar](2)		null,
				[Version]					[nvarchar](3)		null,
				[CostElement]				[nvarchar](10)		null,
				[CostElementDesciption]		[nvarchar](20)		null,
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
				[FunctionalArea]			[nvarchar](16)		null,
				[Segment]					[nvarchar](10)		null,
				[Fund]						[nvarchar](10)		null,
				[Grant]						[nvarchar](20)		null,
				[BudgetPeriod]				[nvarchar](10)		null,
				[LoadDate]					[datetime]			null
				) 
    
	
  --Insert Actuals from COSS
  insert into #Costs
			(
			 [Ledger]
			,[ObjectNumber]
			,[ControllingArea]
			,[CostCenter]
			,[CostCentrDescription]
			,[CompanyCode]
			,[Year]
			,[ValueType]
			,[Version]
			,[CostElement]
			,[CostElementDesciption]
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
			,[TIMESTMP]
			,[FunctionalArea]
			,[Segment]
			,[Fund]
			,[Grant]
			,[BudgetPeriod]
			,[LoadDate]
			)
  select	[Ledger]
			,[ObjectNumber]
			,ControllingArea
			,CostCenter
			,(select	ltext 
			  from		ecc.RD_CostCenterDescription ccd
			  where		ccd.KOKRS	= 'IM01' 
				and		ccd.KOSTL	= CostCenter 
				and		DATBI		= '9999-12-31' 
			 ) as CostCentrDescription
			,case when Valuetype != '04' 
				then	(select BUKRS 
						 from	ecc.RD_CostCenter   cc
						 where	cc.KOSTL	= substring(OBJECTNUMBER,7,10) 
						  and	DATBI		= '9999-12-31')
				else CompanyCode end as CompanyCode 
			,[Year]
			,[ValueType]
			,[Version]
			,[CostElement]	  
			,(select	KTEXT 
			  from		[ecc].[RD_CostElementDescription] CED
			  where		SPRAS = 'E' 
				and		KTOPL = 'ISCO'
				and		KSTAR = [CostElement]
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
			,[TIMESTMP]
			,[FunctionalArea]
			,[Segment]
			,[Fund]
			,[Grant]
			,[BudgetPeriod]
			,[LoadDate]
  from		(select [Ledger]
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
					,[TIMESTMP]
					,[FunctionalArea]
					,[Segment]
					,[Fund]
					,[Grant]
					,[BudgetPeriod]
					,[LoadDate]
			from	[staging].[ActualBudgetCosts]
			) A

		  /* ---------- RESULT ---------- */
		  --Insert All Temp Data into Staging.ActualBudgetCosts
		  insert into	fact.ActualBudgetCosts
						( [Ledger]
						 ,[ObjectNumber]
						 ,[ControllingArea]
						 ,[CostCenter]
						 ,[CostCentrDescription]
						 ,[CompanyCode]
						 ,[Year]
						 ,[ValueType]
						 ,[Version]
						 ,[CostElement]
						 ,[CostElementDesciption]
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
						 ,[TIMESTMP]
						 ,[FunctionalArea]
						 ,[Segment]
						 ,[Fund]
						 ,[Grant]
						 ,[BudgetPeriod]
						 ,[LoadDate])
		  select distinct [Ledger]
						 ,[ObjectNumber]
						 ,[ControllingArea]
						 ,[CostCenter]
						 ,[CostCentrDescription]
						 ,[CompanyCode]
						 ,[Year]
						 ,[ValueType]
						 ,[Version]
						 ,[CostElement]
						 ,[CostElementDesciption]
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
						 ,[TIMESTMP]
						 ,[FunctionalArea]
						 ,[Segment]
						 ,[Fund]
						 ,[Grant]
						 ,[BudgetPeriod]
						 ,[LoadDate]
		  from			 #Costs
		  order by		 [CompanyCode], [Type], [Year], [Month]

end
go


