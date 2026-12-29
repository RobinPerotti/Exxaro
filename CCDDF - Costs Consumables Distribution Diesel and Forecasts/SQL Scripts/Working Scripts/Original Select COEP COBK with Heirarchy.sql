 select		[EP].[MANDT]																							[Client]
				,[EP].[KOKRS]																							[ControllingArea]
				,[EP].[BELNR]																							[DocumentNumber]
				,[EP].[OBJNR]																							[ObjectNumber]
				,[EP].[LEDNR]																							[Ledger]
				,[EP].[FKBER]																							[FunctionalArea]
				,case when [EP].[WRTTP] = '01' then 'Budget'
					  when [EP].[WRTTP] = '04' then 'Actual'
					  else 'Other' end																					[Scenario]
				,[EP].[WRTTP]																							[ValueTypeCode]
				,[EP].[VERSN]																							[Version]
				,[EP].[VRGNG]																							[BusinessTransaction]
				,[T].[VTYPE_BIW]																						[ValueTypeReporting]
				,[T].[MEASTYPE_BIW]																						[MeasureTypeReporting]
				,[T].[VTDETAIL_BIW]																						[ValueTypeDetailReporting]
				,[T].[VTSTAT_BIW]																						[StatisticsID]
				,[K].[VALUTYP]																							[ValuationView] 
				,[EP].[BEKNZ]																							[DebitCredit]
				,[EP].[BELTP]																							[DebitType]
				,[EP].[SEGMENT]																							[Segment]
				,[EP].[GEBER]																							[Fund]
				,[EP].[GRANT_NBR]																						[Grant]
				,[EP].[BUDGET_PD]																						[BudgetPeriod]
				,([BK].[GJAHR]*100) + month([BK].[BLDAT])														[PeriodBlock]
				,[EP].[MEINH]																							[UnitOfMeasure]
				,[EP].[GKONT]																							[GLAccount]				--(GL Account}
				,[EP].[GJAHR]																							[FinYear]
				,case when month([BK].[BLDAT]) = 1 then 'Jan'
					   when month([BK].[BLDAT]) = 2 then 'Feb'
					   when month([BK].[BLDAT]) = 3 then 'Mar'
					   when month([BK].[BLDAT]) = 4 then 'Apr'
					   when month([BK].[BLDAT]) = 5 then 'May'
					   when month([BK].[BLDAT]) = 6 then 'Jun'
					   when month([BK].[BLDAT]) = 7 then 'Jul'
					   when month([BK].[BLDAT]) = 8 then 'Aug'
					   when month([BK].[BLDAT]) = 9 then 'Sep'
					   when month([BK].[BLDAT]) = 10 then 'Oct'
					   when month([BK].[BLDAT]) = 11 then 'Nov'
					   else 'Dec' end																					[FinMonthShort]
					,month([BK].[BLDAT])																				[FinMonthNo]
				,cast([BK].[BLDAT] as datetime)																	[DocumentDate]
				,year([BK].[BLDAT])																					[DocumentYear]
				,month([BK].[BLDAT])																			[DocumentMonthNo]
				,[EP].[TWAER]																							[Currency]
				,[EP].[WTGBTR]																							[Amount]
				,[EP].[SGTXT]																							[Narration]
				,case when isnull([EP].[BUKRS],'') =  '' 
					  then substring([EP].[OBJNR],7,2)
					  else [EP].[BUKRS] end																				[CompanyCode]
				,substring([EP].[OBJNR],7,10)																			[CostCentre]
				,[EP].[KSTAR]																							[CostElement]
				,[EP].[TIMESTMP]																						[COEPTimeStamp]
				,case when year([BK].[BLDAT])							<	1900						then 0											 -- Check that Year is not before 1900
					  when year([BK].[BLDAT])							>	(datepart(year, getdate()))	then 0											 -- Check that Year is not After This Year
					  when month([BK].[BLDAT])	>	12							then 0											 -- Check that The Month Number not more than 12
					  when day([BK].[BLDAT])	<	1							then 0											 -- Check that The Month Number not less than 1
					  else 1 end																						[IsDocumentDateValid]
				,getdate()																								[LoadDate]
--into			[staging].[TransactionalCosts]
from			[staging].[COEP] EP
left outer join	[staging].[COBK] BK
   on			[EP].[BELNR]				=		[BK].[BELNR]
  and			[EP].[GJAHR]				=		[BK].[GJAHR]
  and			[EP].[VERSN]				=		[BK].[VERSN]
left outer join [staging].[COSP_VTYPE] [T]
   on			[EP].[WRTTP]				=		[T].[WRTTP_OLTP]
  and			[EP].[VRGNG]				=		[T].[VRGNG_OLTP]
left outer join [staging].[TKA09] [K]
   on			substring([EP].[OBJNR],3,4)	=		[K].[KOKRS]
  and			[EP].[VERSN]                =		[K].[VERSN]
--left outer join	[staging].[CE] CE
--   on			[EP].[KSTAR]				=		[CE].[CostElement]
--left outer join	[staging].[CC] CC
--   on			substring([EP].[OBJNR],7,10)				=		[CC].[CostCentre]
where			substring([EP].[OBJNR],1,2) =		'KS'
  and			[EP].[WRTTP]				in	('01',	'04')
  and			[BK].[GJAHR]				in (2024,2025,2026)

