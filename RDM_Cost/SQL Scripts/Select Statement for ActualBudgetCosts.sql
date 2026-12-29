select		[Ledger]											[Ledger]
			,[ObjectNumber]										[ObjectNumber]
			,ControllingArea									[ControllingArea]
			,CostCenter											[CostCenter]
			,(	select	ltext 
				from	[staging].[CostCenterDescription] ccd
				where	ccd.KOKRS		=	'IM01' 
				  and	ccd.KOSTL		=	CostCenter 
				  and	DATBI			=	'9999-12-31' 
			 ) as												[CostCentrDescription]
			,case when Valuetype != '04' 
				  then (select	BUKRS 
						from	[staging].[CostCenter] cc
						where	cc.KOSTL	=	substring(OBJECTNUMBER,7,10) 
						  and	DATBI = '9999-12-31' 
					   )
		     else CompanyCode end  as							[CompanyCode]
			,[Year]												[Year]
			,[ValueType]										[ValueType]
			,[Version]											[Version]
			,[CostElement]	  									[CostElement]
			,(select	KTEXT 
			  from		[staging].[CostElementDescription] CED
			  where		SPRAS = 'E' 
			    and		KTOPL = 'ISCO'
				and		KSTAR = [CostElement] ) as				[CostElementDesciption]           
			,[BusTran]											[BusTran]
			,[ValueTypeReporting]								[ValueTypeReporting]
			,[MeasureTypeReporting]								[MeasureTypeReporting]
			,[ValueTypeDetailReporting]							[ValueTypeDetailReporting]
			,[StatisticsID]										[StatisticsID]
			,[ValuationView]									[ValuationView]
			,[DebitCredit]										[DebitCredit]
			,[Currency]											[Currency]
			,[PeriodBlock]										[PeriodBlock]
			,[UnitOfMeasure]									[UnitOfMeasure]
			,[MonthShort]										[MonthShort]
			,[Month]											[Month]
			,[Value]											[Value]
			,[Type]												[Type]
			,[DebitType]										[DebitType]
			,[TimeStamp]										[TimeStamp]
			,[FunctionalArea]									[FunctionalArea]
			,[Segment]											[Segment]
			,[Fund]												[Fund]
			,[Grant]											[Grant]
			,[BudgetPeriod]										[BudgetPeriod]
			,[LoadDate]											[LoadDate]
into		[dbo].[ActualBudgetCosts]
from		(select [Ledger]
					,[ObjectNumber]
					,substring(OBJECTNUMBER,3,4) [ControllingArea]
					,substring(OBJECTNUMBER,7,10) [CostCenter]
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
					,[ValuatioNView]
					,[DebitCredit]
					,[Currency]
					,[PeriodBlock]
					,[UnitOfMeasure]
					,[MonthShort]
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
			 from	[dbo].[ActualBudgetCostsStg]
			) A