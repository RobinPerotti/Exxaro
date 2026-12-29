select			 [EP].[MANDT]																							[ExxaroCode]
				,[EP].[KOKRS]																							[ControllingArea]
				,[EP].[BELNR]																							[DocumentNumber]
				,[EP].[OBJNR]																							[ObjectNumber]
				,[EP].[LEDNR]																							[Ledger]
				,[EP].[FKBER]																							[FunctionalArea]
				,case when substring([BK].[BLDAT],6,2) = '01' then 'Jan'
					  when substring([BK].[BLDAT],6,2) = '02' then 'Feb'
					  when substring([BK].[BLDAT],6,2) = '03' then 'Mar'
					  when substring([BK].[BLDAT],6,2) = '04' then 'Apr'
					  when substring([BK].[BLDAT],6,2) = '05' then 'May'
					  when substring([BK].[BLDAT],6,2) = '06' then 'Jun'
					  when substring([BK].[BLDAT],6,2) = '07' then 'Jul'
					  when substring([BK].[BLDAT],6,2) = '08' then 'Aug'
					  when substring([BK].[BLDAT],6,2) = '09' then 'Sep'
					  when substring([BK].[BLDAT],6,2) = '10' then 'Oct'
					  when substring([BK].[BLDAT],6,2) = '11' then 'Nov'
					  else 'Dec' end																					[FinMonthShort]
				,cast((substring([BK].[BLDAT],6,2)) as int)																[FinMonthNo]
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
				,cast((concat(left([BK].[BLDAT],4),substring([BK].[BLDAT],6,2))) as int)								[PeriodBlock]
				,[EP].[MEINH]																							[UnitOfMeasure]
				,[EP].[GKONT]																							[GLAccount]				--(GL Account}
				,[EP].[GJAHR]																							[FinYear]
				,case when left([BK].[BLDAT],4)							< 1900	then cast('19000101' as datetime)
					  when left([BK].[BLDAT],4)							> 2099	then cast('20991231' as datetime)
					  when cast((substring([BK].[BLDAT],6,2)) as int)	> 12	then cast('20991231' as datetime)
					  when cast((substring([BK].[BLDAT],6,2)) as int)	< 1		then cast('19000101' as datetime)
					  else cast(concat([BK].[BLDAT],'15') as datetime)			end										[DocumentDate]
				,left([BK].[BLDAT],4)																					[DocumentYear]
				,substring([BK].[BLDAT],6,2)																			[DocumentMonthNo]
				,[EP].[TWAER]																							[Currency]
				,[EP].[WTGBTR]																							[Amount]
				,[EP].[SGTXT]																							[Narration]
				,case when isnull([EP].[BUKRS],'') =  '' 
					  then substring([EP].[OBJNR],7,2)
					  else [EP].[BUKRS] end																				[CompanyCode]
				,substring([EP].[OBJNR],7,10)																			[CostCenter]
				,[EP].[KSTAR]																							[CostElement]
				,[EP].[TIMESTMP]																						[COEPTimeStamp]
				,case when left([BK].[BLDAT],4)							<	1900						then 0											 -- Check that Year is not before 1900
					  when left([BK].[BLDAT],4)							>	(datepart(year, getdate()))	then 0											 -- Check that Year is not After This Year
					  when cast((substring([BK].[BLDAT],6,2)) as int)	>	12							then 0											 -- Check that The Month Number not more than 12
					  when cast((substring([BK].[BLDAT],6,2)) as int)	<	1							then 0											 -- Check that The Month Number not less than 1
					  else 1 end																						[IsDocumentDateValid]
				,getdate()																								[LoadDate]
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
where			[EP].[GJAHR]				in		(2023, 2024, 2025, 2026)
  and			substring([EP].[OBJNR],1,2) =		'KS'
  and			[EP].[WRTTP]				=		'04'

  