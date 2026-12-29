insert into		 [staging].[CostTransactionDetail]
				([Client]
				,[ControllingArea]
				,[DocumentNumber]
				,[ObjectNumber]
				,[LedgerNumber]
				,[FunctionalArea]
				,[FinancialMonthShort]
				,[FinancialMonthNo]
				,[Scenario]
				,[ValueTypeCode]
				,[TranDetVersion]
				,[BusinessTransaction]
				,[ValueTypeReporting]
				,[MeasureTypeReporting]
				,[ValueTypeDetailReporting]
				,[StatisticsID]
				,[ValuationView]
				,[DebitCredit]
				,[DebitType]
				,[Segment]
				,[Fund]
				,[Grant]
				,[BudgetPeriod]
				,[PeriodBlock]
				,[UnitOfMeasure]
				,[GLAccount]
				,[FinancialYear]
				,[DocumentDate]
				,[ProcessingDate]
				,[SystemDate]
				,[DocumentYear]
				,[DocumentMonthNo]
				,[Currency]
				,[Amount]
				,[Narration]
				,[CompanyCode]
				,[CostCentre]
				,[CostElement]
				,[TranDetTimestamp]
				,[LoadDate])
select			 [EP].[Client]
				,[EP].[ControllingArea]
				,[EP].[DocumentNumber]
				,[EP].[ObjectNumber]
				,[EP].[LedgerNumber]
				,[EP].[FunctionalArea]
				,case when [BK].[DocumentMonthNo] = '01' then 'Jan'
					  when [BK].[DocumentMonthNo] = '02' then 'Feb'
					  when [BK].[DocumentMonthNo] = '03' then 'Mar'
					  when [BK].[DocumentMonthNo] = '04' then 'Apr'
					  when [BK].[DocumentMonthNo] = '05' then 'May'
					  when [BK].[DocumentMonthNo] = '06' then 'Jun'
					  when [BK].[DocumentMonthNo] = '07' then 'Jul'
					  when [BK].[DocumentMonthNo] = '08' then 'Aug'
					  when [BK].[DocumentMonthNo] = '09' then 'Sep'
					  when [BK].[DocumentMonthNo] = '10' then 'Oct'
					  when [BK].[DocumentMonthNo] = '11' then 'Nov'
					  else 'Dec' end	[FinancialMonthShort]
				,[BK].[FinancialMonthNo]
				,[EP].[Scenario]
				,[EP].[ValueTypeCode]
				,[EP].[TranDetVersion]
				,[EP].[BusinessTransaction]
				,[T].[ValueTypeReporting]
				,[T].[MeasureTypeReporting]
				,[T].[ValueTypeDetailReporting]
				,[T].[StatisticsID]
				,[K].[ValuationView] 
				,[EP].[DebitCredit]
				,[EP].[DebitType]
				,[EP].[Segment]
				,[EP].[Fund]
				,[EP].[Grant]
				,[EP].[BudgetPeriod]
				,[BK].[PeriodBlock]
				,[EP].[UnitOfMeasure]
				,[EP].[GLAccount]				
				,[EP].[FinancialYear]
				,[BK].[DocumentDate]
				,[BK].[ProcessingDate]
				,[BK].[SystemDate]
				,[BK].[DocumentYear]
				,[BK].[DocumentMonthNo]
				,[EP].[Currency]
				,[EP].[Amount]
				,[EP].[Narration]
				,[EP].[CompanyCode]
				,[EP].[CostCentre]
				,[EP].[CostElement]
				,[EP].[TranDetTimestamp]
				,getdate()																								[LoadDate]
--select count (*)
from			(select      [BK].[BLDAT] [DocumentDate], [BK].[BUDAT] [ProcessingDate], [BK].[CPUDT] [SystemDate], substring([BK].[BLDAT],6,2) DocumentMonthNo, [BK].[BELNR] [DocumentNumber], 
							 left([BK].[BLDAT],4) DocumentYear, cast((concat(left([BK].[BLDAT],4),substring([BK].[BLDAT],6,2))) as int) [PeriodBlock], [BK].[GJAHR] FinancialYear, 
							 [BK].[VERSN] TranVersion, cast((substring([BK].[BLDAT],6,2)) as int) [FinancialMonthNo]
				 from        [dbo].[COBK] BK) [BK]
inner join		(select      MANDT Client, KOKRS ControllingArea, BELNR DocumentNumber, OBJNR ObjectNumber, LEDNR LedgerNumber, FKBER FunctionalArea, WRTTP ValueTypeCode, VERSN TranDetVersion, VRGNG BusinessTransaction, 
				 			 BEKNZ DebitCredit, BELTP DebitType, SEGMENT Segment, GEBER Fund, GRANT_NBR [Grant], BUDGET_PD BudgetPeriod, MEINH UnitOfMeasure, GKONT GLAccount, GJAHR FinancialYear, 
				 			 TWAER Currency, isnull(WTGBTR,0) Amount, SGTXT Narration, KSTAR CostElement, TIMESTMP TranDetTimestamp, BUKRS CompanyCode,
				 			 case when [EP].[WRTTP] = '01' then 'Budget' when [EP].[WRTTP] = '04' then 'Actual' else 'Forecast' end Scenario, substring(OBJNR, 7, 10) CostCentreFromObjectNo, left(OBJNR, 2) TranDetType, 
				 			 substring(OBJNR, 7, 2) BUFromObjectNo, substring(OBJNR, 7, 10) CostCentre
				 from		 [dbo].[COEP] [EP]
				 where		 substring([EP].[OBJNR],1,2)	=			'KS'
				   and		 [EP].[WRTTP]					=			'04'
				   and		 [EP].[BUKRS]					in			('GG01', 'BC01', 'EMC1', 'LP01')) [EP]
   on			[BK].[DocumentNumber]						=			[EP].[DocumentNumber]
  and			[BK].[FinancialYear]						=			[EP].[FinancialYear]
  and			[BK].[TranVersion]							=			[EP].[TranDetVersion]
left outer join (select		isnull(VTYPE_BIW,'010') ValueTypeReporting, isnull(MEASTYPE_BIW,'001000') MeasureTypeReporting, isnull(VTDETAIL_BIW,'01') ValueTypeDetailReporting, 
							isnull(VTSTAT_BIW,'0') StatisticsID, WRTTP_OLTP ValueTypeCode, VRGNG_OLTP BusinessTransaction
				 from		[dbo].[COSP_VTYPE]) [T]
   on			[EP].[ValueTypeCode]						=			[T].[ValueTypeCode]
  and			[EP].[BusinessTransaction]					=			[T].[BusinessTransaction]
left outer join (select		isnull([VALUTYP],'') [ValuationView], [KOKRS] [ControllingArea], [VERSN] [TranDetVersion]
				 from		[dbo].[TKA09]) [K]
   on			[EP].[ControllingArea]						=			[K].[ControllingArea]	
  and			[EP].[TranDetVersion]						=			[K].[TranDetVersion]	
where			[EP].[TranDetType]							=			'KS'
  and			[EP].[ValueTypeCode]						=			'04'
  and			[EP].[CompanyCode]							in			('GG01', 'BC01', 'EMC1', 'LP01')
  and			[EP].[FinancialYear]						=			2024


  --2026			-		483088
  --2025			-		991398
  --2024			-		948848