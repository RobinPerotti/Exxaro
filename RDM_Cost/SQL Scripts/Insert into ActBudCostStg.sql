insert into		[staging].[ActBudCostStg]
([Ledger]
      ,[ControllingArea]
      ,[CompanyCode]
      ,[CompanyCodeFromSource]
      ,[CostCenter]
      ,[CostCenterDescription]
      ,[TransactionType]
      ,[ControllingArea_From_ObjectNumber]
      ,[CompanyFromObjectNumber]
      ,[CostElement]
      ,[CostElementDescription]
      ,[FinYear]
      ,[ValueType]
      ,[Scenario]
      ,[Version]
      ,[ObjectNumber]
      ,[DocumentNumber]
      ,[DocumentDate]
      ,[FunctionalArea]
      ,[Segment]
      ,[Fund]
      ,[Grant]
      ,[BudgetPeriod]
      ,[CalculatedCompanyCode]
      ,[ValueTypeReporting]
      ,[MeasureTypeReporting]
      ,[ValueTypeDetailReporting]
      ,[StatisticsID]
      ,[ValuationView]
      ,[BusinessTransaction]
      ,[DebitCredit]
      ,[Currency]
      ,[PeriodBlock]
      ,[UnitOfMeasure]
      ,[CostCenterActivity]
      ,[Account]
      ,[Amount]
      ,[Narration])
select			 [EP].[LEDNR]																							[Ledger]				--(Ledger), 
				,[EP].[KOKRS]																							[ControllingArea]		--(Controlling Area)
				,case when isnull([EP].[BUKRS],'') <> '' then [EP].[BUKRS]
					  when isnull([EP].[BUKRS],'') = '' then case when substring([EP].[OBJNR],7,2) = 'BC' then 'BC01'
															  	  when substring([EP].[OBJNR],7,2) = 'GG' then 'GG01'
															  	  when substring([EP].[OBJNR],7,2) = 'EM' then 'EMC1'
															  	  when substring([EP].[OBJNR],7,2) = 'LP' then 'LP01'
															  	  else 'XX01' end
					   else 'XX01' end																					[CompanyCode]
				,[EP].[BUKRS]																							[CompanyCodeFromSource]	--(Company Code)
				,substring([EP].[OBJNR],7,10)																			[CostCenter]
				,null																						[CostCenterDescription]
				,substring([EP].[OBJNR],1,2)																			[TransactionType]
				,substring([EP].[OBJNR],3,4)																			[ControllingArea_From_ObjectNumber]
				,substring([EP].[OBJNR],7,2)																			[CompanyFromObjectNumber]
				,[EP].[KSTAR]																							[CostElement]			--(Cost Element),
				,null																							[CostElementDescription]
				,[EP].[GJAHR]																							[FinYear]				--(Fiscal Year), 
				,[EP].[WRTTP]																							[ValueType]			--(Value Type), 
				,case when [EP].[WRTTP] = '01' then 'Budget'
					  when [EP].[WRTTP] = '04' then 'Actual'
					  else 'Other' end																					[Scenario]
				,[EP].[VERSN]																							[Version]				--(Version), 
				,[EP].[OBJNR]																							[ObjectNumber]			--(Object Number), 
				,[EP].[BELNR]																							[DocumentNumber]		--(DocumentNumber)
				,cast((concat([BK].[BLDAT],'15')) as datetime)															[DocumentDate]
				,[EP].[FKBER]																							[FunctionalArea]
				,[EP].[SEGMENT]																							[Segment]
				,[EP].[GEBER]																							[Fund]
				,[EP].[GRANT_NBR]																						[Grant]
				,[EP].[BUDGET_PD]																						[BudgetPeriod]
				,case when substring([EP].[OBJNR],7,2) = 'BC' then 'BC01'
					  when substring([EP].[OBJNR],7,2) = 'GG' then 'GG01'
					  when substring([EP].[OBJNR],7,2) = 'EM' then 'EMC1'
					  when substring([EP].[OBJNR],7,2) = 'LP' then 'LP01'
					  else 'XX01' end																					[CalculatedCompanyCode]
				,[T].[VTYPE_BIW]																						[ValueTypeReporting]
				,[T].[MEASTYPE_BIW]																						[MeasureTypeReporting]
				,[T].[VTDETAIL_BIW]																						[ValueTypeDetailReporting]
				,[T].[VTSTAT_BIW]																						[StatisticsID]
				,[K].[VALUTYP]																							[ValuationView]     
				,[EP].[VRGNG]																							[BusinessTransaction]
				,[EP].[BEKNZ]																							[DebitCredit]
				,[EP].[TWAER]																							[Currency]
				,null																									[PeriodBlock]
				,[EP].[MEINH]																							[UnitOfMeasure]
				,[EP].[USPOB]																							[CostCenterActivity]
				,[EP].[GKONT]																							[Account]				--(GL Account}
				,[EP].[WTGBTR]																							[Amount]				--(Transaction Amount)
				,[EP].[SGTXT]																							[Narration]
from			[staging].[COEP] [EP]
inner join		[staging].[COBK] [BK]
   on			[EP].[BELNR]					=		[BK].[BELNR]
  and			[EP].[GJAHR]					=		[BK].[GJAHR]
  and			[EP].[VERSN]					=		[BK].[VERSN]
--where			[EP].[BELNR]		=		'0107962435'
left outer join [staging].[COSP_VTYPE] [T]
   on			[EP].[WRTTP]					=		[T].[WRTTP_OLTP]
  and			[EP].[VRGNG]					=		[T].[VRGNG_OLTP]
left outer join [staging].[TKA09] [K]
   on			substring([EP].[OBJNR],3,4)		=		[K].[KOKRS]
  and			[EP].[VERSN]					=		[K].[VERSN]
--left outer join	[staging].[CostCenterDescription] [CCD]
--   on			substring([EP].[OBJNR],7,10)	=		[CCD].[KOSTL]
--left outer join	[staging].[CostElementDescription] [CED]
--   on			[EP].[KSTAR]					=		[CED].[KSTAR]

