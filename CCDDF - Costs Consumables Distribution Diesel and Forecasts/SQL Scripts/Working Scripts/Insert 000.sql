insert into		 [staging].[CostTransactionDetail]
				([Client]
				,[ControllingArea]
				,[DocumentNumber]
				,[ObjectNumber]
				,[LedgerNumber]
				,[FunctionalArea]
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
				,[FinancialPeriod]
				,[FinancialMonthShort]
				,[DocumentDate]
				,[DocumentYear]
				,[DocumentPeriod]
				,[ProcessingDate]
				,[SystemDate]
				,[Currency]
				,[Amount]
				,[Quantity]
				,[Narration]
				,[CompanyCode]
				,[CostCentre]
				,[CostElement]
				,[TranDetTimestamp]
				,[LoadDate])
select			 [EP].[Client]												[Client]
				,[EP].[ControllingArea]										[ControllingArea]
				,[EP].[DocumentNumber]										[DocumentNumber]
				,[EP].[ObjectNumber]										[ObjectNumber]
				,[EP].[LedgerNumber]										[LedgerNumber]
				,[EP].[FunctionalArea]										[FunctionalArea]
				,[EP].[Scenario]											[Scenario]
				,[EP].[ValueTypeCode]										[ValueTypeCode]
				,[EP].[TranDetVersion]										[TranDetVersion]
				,[EP].[BusinessTransaction]									[BusinessTransaction]
				,[T].[ValueTypeReporting]									[ValueTypeReporting]
				,[T].[MeasureTypeReporting]									[MeasureTypeReporting]
				,[T].[ValueTypeDetailReporting]								[ValueTypeDetailReporting]
				,[T].[StatisticsID]											[StatisticsID]
				,[K].[ValuationView] 										[ValuationView]
				,[EP].[DebitCredit]											[DebitCredit]
				,[EP].[DebitType]											[DebitType]
				,[EP].[Segment]												[Segment]
				,[EP].[Fund]												[Fund]
				,[EP].[Grant]												[Grant]
				,[EP].[BudgetPeriod]										[BudgetPeriod]
				,[BK].[PeriodBlock]											[PeriodBlock]
				,[EP].[UnitOfMeasure]										[UnitOfMeasure]
				,[EP].[GLAccount]											[GLAccount]
				,[EP].[FinancialYear]										[FinancialYear]
				,[BK].[FinancialMonthNo]									[FinancialPeriod]
				,case when [BK].[FinancialMonthNo] = '01' then 'Jan'					   
					  when [BK].[FinancialMonthNo] = '02' then 'Feb'
					  when [BK].[FinancialMonthNo] = '03' then 'Mar'
					  when [BK].[FinancialMonthNo] = '04' then 'Apr'
					  when [BK].[FinancialMonthNo] = '05' then 'May'
					  when [BK].[FinancialMonthNo] = '06' then 'Jun'
					  when [BK].[FinancialMonthNo] = '07' then 'Jul'
					  when [BK].[FinancialMonthNo] = '08' then 'Aug'
					  when [BK].[FinancialMonthNo] = '09' then 'Sep'
					  when [BK].[FinancialMonthNo] = '10' then 'Oct'
					  when [BK].[FinancialMonthNo] = '11' then 'Nov'
					  else 'Dec' end										[FinancialMonthShort]
				,[BK].[DocumentDate]										[DocumentDate]
				,[BK].[DocumentYear]										[DocumentYear]
				,[BK].[DocumentMonthNo]										[DocumentPeriod]
				,[BK].[ProcessingDate]										[ProcessingDate]
				,[BK].[SystemDate]											[SystemDate]
				,[EP].[Currency]											[Currency]
				,[EP].[Amount]												[Amount]
				,0															[Quantity]
				,[EP].[Narration]											[Narration]
				,[EP].[CompanyCode]											[CompanyCode]
				,[EP].[CostCentre]											[CostCentre]
				,[EP].[CostElement]											[CostElement]
				,[EP].[TranDetTimestamp]									[TranDetTimestamp]
				,getdate()													[LoadDate]
--into #CostDetA
from			(select      [BK].[BLDAT] [DocumentDate], [BK].[BUDAT] [ProcessingDate], [BK].[CPUDT] [SystemDate], substring([BK].[BLDAT],6,2) DocumentMonthNo, [BK].[BELNR] [DocumentNumber], 
							 left([BK].[BLDAT],4) DocumentYear, cast((concat(left([BK].[BLDAT],4),substring([BK].[BLDAT],6,2))) as int) [PeriodBlock], [BK].[GJAHR] FinancialYear, 
							 [BK].[VERSN] TranVersion, cast((substring([BK].[BLDAT],6,2)) as int) [FinancialMonthNo]
				 from        [staging].[COBK] BK) [BK]
inner join		(select      MANDT Client, KOKRS ControllingArea, BELNR DocumentNumber, OBJNR ObjectNumber, LEDNR LedgerNumber, FKBER FunctionalArea, WRTTP ValueTypeCode, VERSN TranDetVersion, VRGNG BusinessTransaction, 
				 			 BEKNZ DebitCredit, BELTP DebitType, SEGMENT Segment, GEBER Fund, GRANT_NBR [Grant], BUDGET_PD BudgetPeriod, MEINH UnitOfMeasure, GKONT GLAccount, GJAHR FinancialYear, 
				 			 TWAER Currency, isnull(WTGBTR,0) Amount, SGTXT Narration, KSTAR CostElement, TIMESTMP TranDetTimestamp, BUKRS CompanyCode,
				 			 case when [EP].[WRTTP] = '01' then 'Budget' when [EP].[WRTTP] = '04' then 'Actual' else 'Forecast' end Scenario, substring(OBJNR, 7, 10) CostCentreFromObjectNo, left(OBJNR, 2) TranDetType, 
				 			 substring(OBJNR, 7, 2) BUFromObjectNo, substring(OBJNR, 7, 10) CostCentre
				 from		 [staging].[COEP] [EJ]
				 where		 substring([EP].[OBJNR],1,2)	=			'KS'
				   and		 [EP].[WRTTP]					in			('04', '01')
				   and		 [EP].[BUKRS]					not in			('BC01', 'GG01', 'LP01', 'EMC1', 'CM01', 'CB01', 'DN01', 'EC01', 'HL01', 'TS01')) [EP]
   on			[BK].[DocumentNumber]						=			[EP].[DocumentNumber]
  and			[BK].[FinancialYear]						=			[EP].[FinancialYear]
  and			[BK].[TranVersion]							=			[EP].[TranDetVersion]
left outer join (select		isnull(VTYPE_BIW,'010') ValueTypeReporting, isnull(MEASTYPE_BIW,'001000') MeasureTypeReporting, isnull(VTDETAIL_BIW,'01') ValueTypeDetailReporting, 
							isnull(VTSTAT_BIW,'0') StatisticsID, WRTTP_OLTP ValueTypeCode, VRGNG_OLTP BusinessTransaction
				 from		[staging].[COSP_VTYPE]) [T]
   on			[EP].[ValueTypeCode]						=			[T].[ValueTypeCode]
  and			[EP].[BusinessTransaction]					=			[T].[BusinessTransaction]
left outer join (select		isnull([VALUTYP],'') [ValuationView], [KOKRS] [ControllingArea], [VERSN] [TranDetVersion]
				 from		[staging].[TKA09]) [K]
   on			[EP].[ControllingArea]						=			[K].[ControllingArea]	
  and			[EP].[TranDetVersion]						=			[K].[TranDetVersion]	
where			[EP].[TranDetType]							=			'KS'
  and			[EP].[ValueTypeCode]						in			('04', '01')
  and			[EP].[CompanyCode]							not in			('BC01', 'GG01', 'LP01', 'EMC1', 'CM01', 'CB01', 'DN01', 'EC01', 'HL01', 'TS01')
  and			[EP].[FinancialYear]						in			(2026)
  and			[BK].[FinancialMonthNo]						in			('06','07','08','09')