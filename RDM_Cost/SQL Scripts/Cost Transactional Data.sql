select	top 1		 [EP].[LEDNR]																							[Ledger]
				,[EP].[OBJNR]																							[ObjectNumber]
				,[EP].[BELNR]																							[DocumentNumber]
				,cast(concat([BK].[BLDAT],'15') as datetime)															[DocumentDate]
				,[EP].[GJAHR]																							[Year]
				,[EP].[WRTTP]																							[ValueType]
				,[EP].[VERSN]																							[Version]
				,[EP].[KSTAR]																							[CostElement]
				,[EP].[VRGNG]																							[BusTran]
				,[T].[VTYPE_BIW]																						[ValueTypeReporting]
				,[T].[MEASTYPE_BIW]																						[MeasureTypeReporting]
				,[T].[VTDETAIL_BIW]																						[ValueTypeDetailReporting]
				,[T].[VTSTAT_BIW]																						[StatisticsID]
				,[K].[VALUTYP]																							[ValuationView] 
				,[EP].[BEKNZ]																							[DebitCredit]
				,[EP].[TWAER]																							[Currency]
				,null																									[PeriodBlock]
				,[EP].[MEINH]																							[UnitOfMeasure]
				,case when datepart(month,(cast(concat([BK].[BLDAT],'15') as datetime))) = 1 then 'Jan'
					  when datepart(month,(cast(concat([BK].[BLDAT],'15') as datetime))) = 2 then 'Feb'
					  when datepart(month,(cast(concat([BK].[BLDAT],'15') as datetime))) = 3 then 'Mar'
					  when datepart(month,(cast(concat([BK].[BLDAT],'15') as datetime))) = 4 then 'Apr'
					  when datepart(month,(cast(concat([BK].[BLDAT],'15') as datetime))) = 5 then 'May'
					  when datepart(month,(cast(concat([BK].[BLDAT],'15') as datetime))) = 6 then 'Jun'
					  when datepart(month,(cast(concat([BK].[BLDAT],'15') as datetime))) = 7 then 'Jul'
					  when datepart(month,(cast(concat([BK].[BLDAT],'15') as datetime))) = 8 then 'Aug'
					  when datepart(month,(cast(concat([BK].[BLDAT],'15') as datetime))) = 9 then 'Sep'
					  when datepart(month,(cast(concat([BK].[BLDAT],'15') as datetime))) = 10 then 'Oct'
					  when datepart(month,(cast(concat([BK].[BLDAT],'15') as datetime))) = 11 then 'Nov'
					  else 'Dec' end																					[MonthShort]
				,datepart(month,(cast(concat([BK].[BLDAT],'15') as datetime)))											[Month]	
				,[EP].[WTGBTR]																							[Value]
				,case when [EP].[WRTTP] = '01' then 'Budget'
					  when [EP].[WRTTP] = '04' then 'Actual'
					  else 'Other' end																					[Type]
				,[EP].[BELTP]																							[DebitType]
				,[EP].[TIMESTMP]																						[TimeStamp]
				,case when isnull([EP].[BUKRS],'') <> '' then [EP].[BUKRS]
					  when isnull([EP].[BUKRS],'') =  '' then case when substring([EP].[OBJNR],7,2) = 'BC' then 'BC01'
															  	  when substring([EP].[OBJNR],7,2) = 'GG' then 'GG01'
															  	  when substring([EP].[OBJNR],7,2) = 'EM' then 'EMC1'
															  	  when substring([EP].[OBJNR],7,2) = 'LP' then 'LP01'
															  	  else 'XX01' end
					   else 'XX01' end																					[CompanyCode]
				,[EP].[FKBER]																							[FunctionalArea]
				,[EP].[SEGMENT]																							[Segment]
				,[EP].[GEBER]																							[Fund]
				,[EP].[GRANT_NBR]																						[Grant]
				,[EP].[BUDGET_PD]																						[BudgetPeriod]
				,getdate()																								[LoadDate]
				,[EP].[GKONT]																							[Account]				--(GL Account}
				,[EP].[SGTXT]																							[Narration]
into dbo.CostTransactions
--select count(*)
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
  and			left([BK].[BLDAT],4)		<		2030
  and			left([BK].[BLDAT],4)		>		1900

--select count(*) from [dbo].[COEP]		--10635524	10635524
--select count(*) from [dbo].[COEP] where GJAHR = 2026		--1519699
--select count(*) from [dbo].[COBK] where GJAHR = 2026		--789030
--select top 1000 BLDAT from [dbo].[COBK] where GJAHR = 2026 order by BLDAT desc
--531615

