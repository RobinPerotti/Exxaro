select *
from (
select			 [EP].[Client]																			  
				,[EP].[ControllingArea]																	  
				,[EP].[DocumentNumber]																	  
				,[EP].[ObjectNumber]																	  
				,[EP].[LedgerNumber]																	  
				,[EP].[FunctionalArea]																	  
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
				,[EP].[FinancialPeriod]														
				,case when [EP].[FinancialPeriod] = 1  then 'Jan'										  
					  when [EP].[FinancialPeriod] = 2  then 'Feb'										  
					  when [EP].[FinancialPeriod] = 3  then 'Mar'										  
					  when [EP].[FinancialPeriod] = 4  then 'Apr'										  
					  when [EP].[FinancialPeriod] = 5  then 'May'										  
					  when [EP].[FinancialPeriod] = 6  then 'Jun'										  
					  when [EP].[FinancialPeriod] = 7  then 'Jul'										  
					  when [EP].[FinancialPeriod] = 8  then 'Aug'										  
					  when [EP].[FinancialPeriod] = 9  then 'Sep'										  
					  when [EP].[FinancialPeriod] = 10 then 'Oct'										  
					  when [EP].[FinancialPeriod] = 11 then 'Nov'										  
					  else 'Dec' end [FinancialMonthShort]			  
				,[BK].[DocumentDate]														
				,[BK].[DocumentYear]														
				,[BK].[DocumentPeriod]														
				,[BK].[ProcessingDate]														
				,[BK].[SystemDate]															
				,[EP].[Currency]															
				,[EP].[Amount]																
				,[EP].[Quantity]
				,[EP].[Narration]															
				,[EP].[CompanyCode]															
				,[EP].[CostCentre]																	
				,[EP].[CostElement]															
				,[EP].[TranDetTimestamp]													
				,getdate() [LoadDate]
from			(select      cast([B].[BLDAT] as date) [DocumentDate], cast([B].[BUDAT] as date) [ProcessingDate], cast([B].[CPUDT] as date) [SystemDate], month(cast([B].[BLDAT] as date)) [DocumentPeriod], [B].[BELNR] [DocumentNumber], 
							 left([B].[BLDAT],4) DocumentYear, cast((concat(left([B].[BLDAT],4),substring([B].[BLDAT],6,2))) as int) [PeriodBlock], [B].[GJAHR] FinancialYear, 
							 [B].[VERSN] TranVersion
				 from        [staging].[COBK] B) [BK]
inner join		(select      MANDT Client, KOKRS ControllingArea, BELNR DocumentNumber, OBJNR ObjectNumber, LEDNR LedgerNumber, FKBER FunctionalArea, WRTTP ValueTypeCode, VERSN TranDetVersion, VRGNG BusinessTransaction, 
				 			 BEKNZ DebitCredit, BELTP DebitType, SEGMENT Segment, GEBER Fund, GRANT_NBR [Grant], BUDGET_PD BudgetPeriod, MEINH UnitOfMeasure, PAOBJNR GLAccount, GJAHR FinancialYear, 
				 			 TWAER Currency, isnull(MEG001,0) [Quantity],	SGTXT Narration, KSTAR CostElement, TIMESTMP TranDetTimestamp, 
							 isnull(WTG001,0) Amount, 
							 1 FinancialPeriod, 
							 case when substring(OBJNR,7,2) = 'EM' then 'EMC1' when substring(OBJNR,7,2) = 'BC' then 'BC01' when substring(OBJNR,7,2) = 'LP' then 'LP01' else 'GG01' end CompanyCode,
				 			 case when [EP].[WRTTP] = '01' then 'Budget' when [EP].[WRTTP] = '04' then 'Actual' else 'Forecast' end Scenario, substring(OBJNR, 7, 10) CostCentreFromObjectNo, left(OBJNR, 2) TranDetType, 
				 			 substring(OBJNR, 7, 2) BUFromObjectNo, substring(OBJNR, 7, 20) CostCentre
				 from		 [staging].[COEJ] [J]
				 where		 substring([EP].[OBJNR],1,2)	in			('KS', 'KL')
				   and		 [EP].[WRTTP]					=			'01'
				   and		 substring(OBJNR,7,2)			in			('GG', 'BC', 'EM', 'LP')
				   and		 WTG001							<>			0 ) [EP]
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
where			[EP].[TranDetType]							in			('KS', 'KL')
  and			[EP].[ValueTypeCode]						=			'01'
  and			[EP].[CompanyCode]							in			('GG01', 'BC01', 'EMC1', 'LP01')
union all
select			 [EP].[Client]																			  
				,[EP].[ControllingArea]																	  
				,[EP].[DocumentNumber]																	  
				,[EP].[ObjectNumber]																	  
				,[EP].[LedgerNumber]																	  
				,[EP].[FunctionalArea]																	  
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
				,[EP].[FinancialPeriod]														
				,case when [EP].[FinancialPeriod] = 1  then 'Jan'										  
					  when [EP].[FinancialPeriod] = 2  then 'Feb'										  
					  when [EP].[FinancialPeriod] = 3  then 'Mar'										  
					  when [EP].[FinancialPeriod] = 4  then 'Apr'										  
					  when [EP].[FinancialPeriod] = 5  then 'May'										  
					  when [EP].[FinancialPeriod] = 6  then 'Jun'										  
					  when [EP].[FinancialPeriod] = 7  then 'Jul'										  
					  when [EP].[FinancialPeriod] = 8  then 'Aug'										  
					  when [EP].[FinancialPeriod] = 9  then 'Sep'										  
					  when [EP].[FinancialPeriod] = 10 then 'Oct'										  
					  when [EP].[FinancialPeriod] = 11 then 'Nov'										  
					  else 'Dec' end [FinancialMonthShort]			  
				,[BK].[DocumentDate]														
				,[BK].[DocumentYear]														
				,[BK].[DocumentPeriod]														
				,[BK].[ProcessingDate]														
				,[BK].[SystemDate]															
				,[EP].[Currency]															
				,[EP].[Amount]																
				,[EP].[Quantity]
				,[EP].[Narration]															
				,[EP].[CompanyCode]															
				,[EP].[CostCentre]																	
				,[EP].[CostElement]															
				,[EP].[TranDetTimestamp]													
				,getdate() [LoadDate]
from			(select      cast([B].[BLDAT] as date) [DocumentDate], cast([B].[BUDAT] as date) [ProcessingDate], cast([B].[CPUDT] as date) [SystemDate], month(cast([B].[BLDAT] as date)) [DocumentPeriod], [B].[BELNR] [DocumentNumber], 
							 left([B].[BLDAT],4) DocumentYear, cast((concat(left([B].[BLDAT],4),substring([B].[BLDAT],6,2))) as int) [PeriodBlock], [B].[GJAHR] FinancialYear, 
							 [B].[VERSN] TranVersion
				 from        [staging].[COBK] B) [BK]
inner join		(select      MANDT Client, KOKRS ControllingArea, BELNR DocumentNumber, OBJNR ObjectNumber, LEDNR LedgerNumber, FKBER FunctionalArea, WRTTP ValueTypeCode, VERSN TranDetVersion, VRGNG BusinessTransaction, 
				 			 BEKNZ DebitCredit, BELTP DebitType, SEGMENT Segment, GEBER Fund, GRANT_NBR [Grant], BUDGET_PD BudgetPeriod, MEINH UnitOfMeasure, PAOBJNR GLAccount, GJAHR FinancialYear, 
				 			 TWAER Currency, isnull(MEG001,0) [Quantity],	SGTXT Narration, KSTAR CostElement, TIMESTMP TranDetTimestamp, 
							 isnull(WTG002,0) Amount, 
							 2 FinancialPeriod, 
							 case when substring(OBJNR,7,2) = 'EM' then 'EMC1' when substring(OBJNR,7,2) = 'BC' then 'BC01' when substring(OBJNR,7,2) = 'LP' then 'LP01' else 'GG01' end CompanyCode,
				 			 case when [EP].[WRTTP] = '01' then 'Budget' when [EP].[WRTTP] = '04' then 'Actual' else 'Forecast' end Scenario, substring(OBJNR, 7, 10) CostCentreFromObjectNo, left(OBJNR, 2) TranDetType, 
				 			 substring(OBJNR, 7, 2) BUFromObjectNo, substring(OBJNR, 7, 20) CostCentre
				 from		 [staging].[COEJ] [EP]
				 where		 substring([EP].[OBJNR],1,2)	in			('KS', 'KL')
				   and		 [EP].[WRTTP]					=			'01'
				   and		 substring(OBJNR,7,2)			in			('GG', 'BC', 'EM', 'LP')
				   and		 WTG002							<>			0 ) [EP]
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
where			[EP].[TranDetType]							in			('KS', 'KL')
  and			[EP].[ValueTypeCode]						=			'01'
  and			[EP].[CompanyCode]							in			('GG01', 'BC01', 'EMC1', 'LP01')
union all
select			 [EP].[Client]																			  
				,[EP].[ControllingArea]																	  
				,[EP].[DocumentNumber]																	  
				,[EP].[ObjectNumber]																	  
				,[EP].[LedgerNumber]																	  
				,[EP].[FunctionalArea]																	  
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
				,[EP].[FinancialPeriod]														
				,case when [EP].[FinancialPeriod] = 1  then 'Jan'										  
					  when [EP].[FinancialPeriod] = 2  then 'Feb'										  
					  when [EP].[FinancialPeriod] = 3  then 'Mar'										  
					  when [EP].[FinancialPeriod] = 4  then 'Apr'										  
					  when [EP].[FinancialPeriod] = 5  then 'May'										  
					  when [EP].[FinancialPeriod] = 6  then 'Jun'										  
					  when [EP].[FinancialPeriod] = 7  then 'Jul'										  
					  when [EP].[FinancialPeriod] = 8  then 'Aug'										  
					  when [EP].[FinancialPeriod] = 9  then 'Sep'										  
					  when [EP].[FinancialPeriod] = 10 then 'Oct'										  
					  when [EP].[FinancialPeriod] = 11 then 'Nov'										  
					  else 'Dec' end [FinancialMonthShort]			  
				,[BK].[DocumentDate]														
				,[BK].[DocumentYear]														
				,[BK].[DocumentPeriod]														
				,[BK].[ProcessingDate]														
				,[BK].[SystemDate]															
				,[EP].[Currency]															
				,[EP].[Amount]																
				,[EP].[Quantity]
				,[EP].[Narration]															
				,[EP].[CompanyCode]															
				,[EP].[CostCentre]																	
				,[EP].[CostElement]															
				,[EP].[TranDetTimestamp]													
				,getdate() [LoadDate]
from			(select      cast([B].[BLDAT] as date) [DocumentDate], cast([B].[BUDAT] as date) [ProcessingDate], cast([B].[CPUDT] as date) [SystemDate], month(cast([B].[BLDAT] as date)) [DocumentPeriod], [B].[BELNR] [DocumentNumber], 
							 left([B].[BLDAT],4) DocumentYear, cast((concat(left([B].[BLDAT],4),substring([B].[BLDAT],6,2))) as int) [PeriodBlock], [B].[GJAHR] FinancialYear, 
							 [B].[VERSN] TranVersion
				 from        [staging].[COBK] B) [BK]
inner join		(select      MANDT Client, KOKRS ControllingArea, BELNR DocumentNumber, OBJNR ObjectNumber, LEDNR LedgerNumber, FKBER FunctionalArea, WRTTP ValueTypeCode, VERSN TranDetVersion, VRGNG BusinessTransaction, 
				 			 BEKNZ DebitCredit, BELTP DebitType, SEGMENT Segment, GEBER Fund, GRANT_NBR [Grant], BUDGET_PD BudgetPeriod, MEINH UnitOfMeasure, PAOBJNR GLAccount, GJAHR FinancialYear, 
				 			 TWAER Currency, isnull(MEG001,0) [Quantity],	SGTXT Narration, KSTAR CostElement, TIMESTMP TranDetTimestamp, 
							 isnull(WTG003,0) Amount, 
							 3 FinancialPeriod, 
							 case when substring(OBJNR,7,2) = 'EM' then 'EMC1' when substring(OBJNR,7,2) = 'BC' then 'BC01' when substring(OBJNR,7,2) = 'LP' then 'LP01' else 'GG01' end CompanyCode,
				 			 case when [EP].[WRTTP] = '01' then 'Budget' when [EP].[WRTTP] = '04' then 'Actual' else 'Forecast' end Scenario, substring(OBJNR, 7, 10) CostCentreFromObjectNo, left(OBJNR, 2) TranDetType, 
				 			 substring(OBJNR, 7, 2) BUFromObjectNo, substring(OBJNR, 7, 20) CostCentre
				 from		 [staging].[COEJ] [EP]
				 where		 substring([EP].[OBJNR],1,2)	in			('KS', 'KL')
				   and		 [EP].[WRTTP]					=			'01'
				   and		 substring(OBJNR,7,2)			in			('GG', 'BC', 'EM', 'LP')
				   and		 WTG003							<>			0 ) [EP]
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
where			[EP].[TranDetType]							in			('KS', 'KL')
  and			[EP].[ValueTypeCode]						=			'01'
  and			[EP].[CompanyCode]							in			('GG01', 'BC01', 'EMC1', 'LP01')
union all
select			 [EP].[Client]																			  
				,[EP].[ControllingArea]																	  
				,[EP].[DocumentNumber]																	  
				,[EP].[ObjectNumber]																	  
				,[EP].[LedgerNumber]																	  
				,[EP].[FunctionalArea]																	  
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
				,[EP].[FinancialPeriod]														
				,case when [EP].[FinancialPeriod] = 1  then 'Jan'										  
					  when [EP].[FinancialPeriod] = 2  then 'Feb'										  
					  when [EP].[FinancialPeriod] = 3  then 'Mar'										  
					  when [EP].[FinancialPeriod] = 4  then 'Apr'										  
					  when [EP].[FinancialPeriod] = 5  then 'May'										  
					  when [EP].[FinancialPeriod] = 6  then 'Jun'										  
					  when [EP].[FinancialPeriod] = 7  then 'Jul'										  
					  when [EP].[FinancialPeriod] = 8  then 'Aug'										  
					  when [EP].[FinancialPeriod] = 9  then 'Sep'										  
					  when [EP].[FinancialPeriod] = 10 then 'Oct'										  
					  when [EP].[FinancialPeriod] = 11 then 'Nov'										  
					  else 'Dec' end [FinancialMonthShort]			  
				,[BK].[DocumentDate]														
				,[BK].[DocumentYear]														
				,[BK].[DocumentPeriod]														
				,[BK].[ProcessingDate]														
				,[BK].[SystemDate]															
				,[EP].[Currency]															
				,[EP].[Amount]																
				,[EP].[Quantity]
				,[EP].[Narration]															
				,[EP].[CompanyCode]															
				,[EP].[CostCentre]																	
				,[EP].[CostElement]															
				,[EP].[TranDetTimestamp]													
				,getdate() [LoadDate]
from			(select      cast([B].[BLDAT] as date) [DocumentDate], cast([B].[BUDAT] as date) [ProcessingDate], cast([B].[CPUDT] as date) [SystemDate], month(cast([B].[BLDAT] as date)) [DocumentPeriod], [B].[BELNR] [DocumentNumber], 
							 left([B].[BLDAT],4) DocumentYear, cast((concat(left([B].[BLDAT],4),substring([B].[BLDAT],6,2))) as int) [PeriodBlock], [B].[GJAHR] FinancialYear, 
							 [B].[VERSN] TranVersion
				 from        [staging].[COBK] B) [BK]
inner join		(select      MANDT Client, KOKRS ControllingArea, BELNR DocumentNumber, OBJNR ObjectNumber, LEDNR LedgerNumber, FKBER FunctionalArea, WRTTP ValueTypeCode, VERSN TranDetVersion, VRGNG BusinessTransaction, 
				 			 BEKNZ DebitCredit, BELTP DebitType, SEGMENT Segment, GEBER Fund, GRANT_NBR [Grant], BUDGET_PD BudgetPeriod, MEINH UnitOfMeasure, PAOBJNR GLAccount, GJAHR FinancialYear, 
				 			 TWAER Currency, isnull(MEG001,0) [Quantity],	SGTXT Narration, KSTAR CostElement, TIMESTMP TranDetTimestamp, 
							 isnull(WTG004,0) Amount, 
							 4 FinancialPeriod, 
							 case when substring(OBJNR,7,2) = 'EM' then 'EMC1' when substring(OBJNR,7,2) = 'BC' then 'BC01' when substring(OBJNR,7,2) = 'LP' then 'LP01' else 'GG01' end CompanyCode,
				 			 case when [EP].[WRTTP] = '01' then 'Budget' when [EP].[WRTTP] = '04' then 'Actual' else 'Forecast' end Scenario, substring(OBJNR, 7, 10) CostCentreFromObjectNo, left(OBJNR, 2) TranDetType, 
				 			 substring(OBJNR, 7, 2) BUFromObjectNo, substring(OBJNR, 7, 20) CostCentre
				 from		 [staging].[COEJ] [EP]
				 where		 substring([EP].[OBJNR],1,2)	in			('KS', 'KL')
				   and		 [EP].[WRTTP]					=			'01'
				   and		 substring(OBJNR,7,2)			in			('GG', 'BC', 'EM', 'LP')
				   and		 WTG004							<>			0 ) [EP]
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
where			[EP].[TranDetType]							in			('KS', 'KL')
  and			[EP].[ValueTypeCode]						=			'01'
  and			[EP].[CompanyCode]							in			('GG01', 'BC01', 'EMC1', 'LP01')
union all
select			 [EP].[Client]																			  
				,[EP].[ControllingArea]																	  
				,[EP].[DocumentNumber]																	  
				,[EP].[ObjectNumber]																	  
				,[EP].[LedgerNumber]																	  
				,[EP].[FunctionalArea]																	  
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
				,[EP].[FinancialPeriod]														
				,case when [EP].[FinancialPeriod] = 1  then 'Jan'										  
					  when [EP].[FinancialPeriod] = 2  then 'Feb'										  
					  when [EP].[FinancialPeriod] = 3  then 'Mar'										  
					  when [EP].[FinancialPeriod] = 4  then 'Apr'										  
					  when [EP].[FinancialPeriod] = 5  then 'May'										  
					  when [EP].[FinancialPeriod] = 6  then 'Jun'										  
					  when [EP].[FinancialPeriod] = 7  then 'Jul'										  
					  when [EP].[FinancialPeriod] = 8  then 'Aug'										  
					  when [EP].[FinancialPeriod] = 9  then 'Sep'										  
					  when [EP].[FinancialPeriod] = 10 then 'Oct'										  
					  when [EP].[FinancialPeriod] = 11 then 'Nov'										  
					  else 'Dec' end [FinancialMonthShort]			  
				,[BK].[DocumentDate]														
				,[BK].[DocumentYear]														
				,[BK].[DocumentPeriod]														
				,[BK].[ProcessingDate]														
				,[BK].[SystemDate]															
				,[EP].[Currency]															
				,[EP].[Amount]																
				,[EP].[Quantity]
				,[EP].[Narration]															
				,[EP].[CompanyCode]															
				,[EP].[CostCentre]																	
				,[EP].[CostElement]															
				,[EP].[TranDetTimestamp]													
				,getdate() [LoadDate]
from			(select      cast([B].[BLDAT] as date) [DocumentDate], cast([B].[BUDAT] as date) [ProcessingDate], cast([B].[CPUDT] as date) [SystemDate], month(cast([B].[BLDAT] as date)) [DocumentPeriod], [B].[BELNR] [DocumentNumber], 
							 left([B].[BLDAT],4) DocumentYear, cast((concat(left([B].[BLDAT],4),substring([B].[BLDAT],6,2))) as int) [PeriodBlock], [B].[GJAHR] FinancialYear, 
							 [B].[VERSN] TranVersion
				 from        [staging].[COBK] B) [BK]
inner join		(select      MANDT Client, KOKRS ControllingArea, BELNR DocumentNumber, OBJNR ObjectNumber, LEDNR LedgerNumber, FKBER FunctionalArea, WRTTP ValueTypeCode, VERSN TranDetVersion, VRGNG BusinessTransaction, 
				 			 BEKNZ DebitCredit, BELTP DebitType, SEGMENT Segment, GEBER Fund, GRANT_NBR [Grant], BUDGET_PD BudgetPeriod, MEINH UnitOfMeasure, PAOBJNR GLAccount, GJAHR FinancialYear, 
				 			 TWAER Currency, isnull(MEG001,0) [Quantity],	SGTXT Narration, KSTAR CostElement, TIMESTMP TranDetTimestamp, 
							 isnull(WTG005,0) Amount, 
							 5 FinancialPeriod, 
							 case when substring(OBJNR,7,2) = 'EM' then 'EMC1' when substring(OBJNR,7,2) = 'BC' then 'BC01' when substring(OBJNR,7,2) = 'LP' then 'LP01' else 'GG01' end CompanyCode,
				 			 case when [EP].[WRTTP] = '01' then 'Budget' when [EP].[WRTTP] = '04' then 'Actual' else 'Forecast' end Scenario, substring(OBJNR, 7, 10) CostCentreFromObjectNo, left(OBJNR, 2) TranDetType, 
				 			 substring(OBJNR, 7, 2) BUFromObjectNo, substring(OBJNR, 7, 20) CostCentre
				 from		 [staging].[COEJ] [EP]
				 where		 substring([EP].[OBJNR],1,2)	in			('KS', 'KL')
				   and		 [EP].[WRTTP]					=			'01'
				   and		 substring(OBJNR,7,2)			in			('GG', 'BC', 'EM', 'LP')
				   and		 WTG005							<>			0 ) [EP]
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
where			[EP].[TranDetType]							in			('KS', 'KL')
  and			[EP].[ValueTypeCode]						=			'01'
  and			[EP].[CompanyCode]							in			('GG01', 'BC01', 'EMC1', 'LP01')
union all
select			 [EP].[Client]																			  
				,[EP].[ControllingArea]																	  
				,[EP].[DocumentNumber]																	  
				,[EP].[ObjectNumber]																	  
				,[EP].[LedgerNumber]																	  
				,[EP].[FunctionalArea]																	  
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
				,[EP].[FinancialPeriod]														
				,case when [EP].[FinancialPeriod] = 1  then 'Jan'										  
					  when [EP].[FinancialPeriod] = 2  then 'Feb'										  
					  when [EP].[FinancialPeriod] = 3  then 'Mar'										  
					  when [EP].[FinancialPeriod] = 4  then 'Apr'										  
					  when [EP].[FinancialPeriod] = 5  then 'May'										  
					  when [EP].[FinancialPeriod] = 6  then 'Jun'										  
					  when [EP].[FinancialPeriod] = 7  then 'Jul'										  
					  when [EP].[FinancialPeriod] = 8  then 'Aug'										  
					  when [EP].[FinancialPeriod] = 9  then 'Sep'										  
					  when [EP].[FinancialPeriod] = 10 then 'Oct'										  
					  when [EP].[FinancialPeriod] = 11 then 'Nov'										  
					  else 'Dec' end [FinancialMonthShort]			  
				,[BK].[DocumentDate]														
				,[BK].[DocumentYear]														
				,[BK].[DocumentPeriod]														
				,[BK].[ProcessingDate]														
				,[BK].[SystemDate]															
				,[EP].[Currency]															
				,[EP].[Amount]																
				,[EP].[Quantity]
				,[EP].[Narration]															
				,[EP].[CompanyCode]															
				,[EP].[CostCentre]																	
				,[EP].[CostElement]															
				,[EP].[TranDetTimestamp]													
				,getdate() [LoadDate]
from			(select      cast([B].[BLDAT] as date) [DocumentDate], cast([B].[BUDAT] as date) [ProcessingDate], cast([B].[CPUDT] as date) [SystemDate], month(cast([B].[BLDAT] as date)) [DocumentPeriod], [B].[BELNR] [DocumentNumber], 
							 left([B].[BLDAT],4) DocumentYear, cast((concat(left([B].[BLDAT],4),substring([B].[BLDAT],6,2))) as int) [PeriodBlock], [B].[GJAHR] FinancialYear, 
							 [B].[VERSN] TranVersion
				 from        [staging].[COBK] B) [BK]
inner join		(select      MANDT Client, KOKRS ControllingArea, BELNR DocumentNumber, OBJNR ObjectNumber, LEDNR LedgerNumber, FKBER FunctionalArea, WRTTP ValueTypeCode, VERSN TranDetVersion, VRGNG BusinessTransaction, 
				 			 BEKNZ DebitCredit, BELTP DebitType, SEGMENT Segment, GEBER Fund, GRANT_NBR [Grant], BUDGET_PD BudgetPeriod, MEINH UnitOfMeasure, PAOBJNR GLAccount, GJAHR FinancialYear, 
				 			 TWAER Currency, isnull(MEG001,0) [Quantity],	SGTXT Narration, KSTAR CostElement, TIMESTMP TranDetTimestamp, 
							 isnull(WTG006,0) Amount, 
							 6 FinancialPeriod, 
							 case when substring(OBJNR,7,2) = 'EM' then 'EMC1' when substring(OBJNR,7,2) = 'BC' then 'BC01' when substring(OBJNR,7,2) = 'LP' then 'LP01' else 'GG01' end CompanyCode,
				 			 case when [EP].[WRTTP] = '01' then 'Budget' when [EP].[WRTTP] = '04' then 'Actual' else 'Forecast' end Scenario, substring(OBJNR, 7, 10) CostCentreFromObjectNo, left(OBJNR, 2) TranDetType, 
				 			 substring(OBJNR, 7, 2) BUFromObjectNo, substring(OBJNR, 7, 20) CostCentre
				 from		 [staging].[COEJ] [EP]
				 where		 substring([EP].[OBJNR],1,2)	in			('KS', 'KL')
				   and		 [EP].[WRTTP]					=			'01'
				   and		 substring(OBJNR,7,2)			in			('GG', 'BC', 'EM', 'LP')
				   and		 WTG006							<>			0 ) [EP]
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
where			[EP].[TranDetType]							in			('KS', 'KL')
  and			[EP].[ValueTypeCode]						=			'01'
  and			[EP].[CompanyCode]							in			('GG01', 'BC01', 'EMC1', 'LP01')
union all
select			 [EP].[Client]																			  
				,[EP].[ControllingArea]																	  
				,[EP].[DocumentNumber]																	  
				,[EP].[ObjectNumber]																	  
				,[EP].[LedgerNumber]																	  
				,[EP].[FunctionalArea]																	  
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
				,[EP].[FinancialPeriod]														
				,case when [EP].[FinancialPeriod] = 1  then 'Jan'										  
					  when [EP].[FinancialPeriod] = 2  then 'Feb'										  
					  when [EP].[FinancialPeriod] = 3  then 'Mar'										  
					  when [EP].[FinancialPeriod] = 4  then 'Apr'										  
					  when [EP].[FinancialPeriod] = 5  then 'May'										  
					  when [EP].[FinancialPeriod] = 6  then 'Jun'										  
					  when [EP].[FinancialPeriod] = 7  then 'Jul'										  
					  when [EP].[FinancialPeriod] = 8  then 'Aug'										  
					  when [EP].[FinancialPeriod] = 9  then 'Sep'										  
					  when [EP].[FinancialPeriod] = 10 then 'Oct'										  
					  when [EP].[FinancialPeriod] = 11 then 'Nov'										  
					  else 'Dec' end [FinancialMonthShort]			  
				,[BK].[DocumentDate]														
				,[BK].[DocumentYear]														
				,[BK].[DocumentPeriod]														
				,[BK].[ProcessingDate]														
				,[BK].[SystemDate]															
				,[EP].[Currency]															
				,[EP].[Amount]																
				,[EP].[Quantity]
				,[EP].[Narration]															
				,[EP].[CompanyCode]															
				,[EP].[CostCentre]																	
				,[EP].[CostElement]															
				,[EP].[TranDetTimestamp]													
				,getdate() [LoadDate]
from			(select      cast([B].[BLDAT] as date) [DocumentDate], cast([B].[BUDAT] as date) [ProcessingDate], cast([B].[CPUDT] as date) [SystemDate], month(cast([B].[BLDAT] as date)) [DocumentPeriod], [B].[BELNR] [DocumentNumber], 
							 left([B].[BLDAT],4) DocumentYear, cast((concat(left([B].[BLDAT],4),substring([B].[BLDAT],6,2))) as int) [PeriodBlock], [B].[GJAHR] FinancialYear, 
							 [B].[VERSN] TranVersion
				 from        [staging].[COBK] B) [BK]
inner join		(select      MANDT Client, KOKRS ControllingArea, BELNR DocumentNumber, OBJNR ObjectNumber, LEDNR LedgerNumber, FKBER FunctionalArea, WRTTP ValueTypeCode, VERSN TranDetVersion, VRGNG BusinessTransaction, 
				 			 BEKNZ DebitCredit, BELTP DebitType, SEGMENT Segment, GEBER Fund, GRANT_NBR [Grant], BUDGET_PD BudgetPeriod, MEINH UnitOfMeasure, PAOBJNR GLAccount, GJAHR FinancialYear, 
				 			 TWAER Currency, isnull(MEG001,0) [Quantity],	SGTXT Narration, KSTAR CostElement, TIMESTMP TranDetTimestamp, 
							 isnull(WTG007,0) Amount, 
							 7 FinancialPeriod, 
							 case when substring(OBJNR,7,2) = 'EM' then 'EMC1' when substring(OBJNR,7,2) = 'BC' then 'BC01' when substring(OBJNR,7,2) = 'LP' then 'LP01' else 'GG01' end CompanyCode,
				 			 case when [EP].[WRTTP] = '01' then 'Budget' when [EP].[WRTTP] = '04' then 'Actual' else 'Forecast' end Scenario, substring(OBJNR, 7, 10) CostCentreFromObjectNo, left(OBJNR, 2) TranDetType, 
				 			 substring(OBJNR, 7, 2) BUFromObjectNo, substring(OBJNR, 7, 20) CostCentre
				 from		 [staging].[COEJ] [EP]
				 where		 substring([EP].[OBJNR],1,2)	in			('KS', 'KL')
				   and		 [EP].[WRTTP]					=			'01'
				   and		 substring(OBJNR,7,2)			in			('GG', 'BC', 'EM', 'LP')
				   and		 WTG007							<>			0 ) [EP]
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
where			[EP].[TranDetType]							in			('KS', 'KL')
  and			[EP].[ValueTypeCode]						=			'01'
  and			[EP].[CompanyCode]							in			('GG01', 'BC01', 'EMC1', 'LP01')
union all 
select			 [EP].[Client]																			  
				,[EP].[ControllingArea]																	  
				,[EP].[DocumentNumber]																	  
				,[EP].[ObjectNumber]																	  
				,[EP].[LedgerNumber]																	  
				,[EP].[FunctionalArea]																	  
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
				,[EP].[FinancialPeriod]														
				,case when [EP].[FinancialPeriod] = 1  then 'Jan'										  
					  when [EP].[FinancialPeriod] = 2  then 'Feb'										  
					  when [EP].[FinancialPeriod] = 3  then 'Mar'										  
					  when [EP].[FinancialPeriod] = 4  then 'Apr'										  
					  when [EP].[FinancialPeriod] = 5  then 'May'										  
					  when [EP].[FinancialPeriod] = 6  then 'Jun'										  
					  when [EP].[FinancialPeriod] = 7  then 'Jul'										  
					  when [EP].[FinancialPeriod] = 8  then 'Aug'										  
					  when [EP].[FinancialPeriod] = 9  then 'Sep'										  
					  when [EP].[FinancialPeriod] = 10 then 'Oct'										  
					  when [EP].[FinancialPeriod] = 11 then 'Nov'										  
					  else 'Dec' end [FinancialMonthShort]			  
				,[BK].[DocumentDate]														
				,[BK].[DocumentYear]														
				,[BK].[DocumentPeriod]														
				,[BK].[ProcessingDate]														
				,[BK].[SystemDate]															
				,[EP].[Currency]															
				,[EP].[Amount]																
				,[EP].[Quantity]
				,[EP].[Narration]															
				,[EP].[CompanyCode]															
				,[EP].[CostCentre]																	
				,[EP].[CostElement]															
				,[EP].[TranDetTimestamp]													
				,getdate() [LoadDate]
from			(select      cast([B].[BLDAT] as date) [DocumentDate], cast([B].[BUDAT] as date) [ProcessingDate], cast([B].[CPUDT] as date) [SystemDate], month(cast([B].[BLDAT] as date)) [DocumentPeriod], [B].[BELNR] [DocumentNumber], 
							 left([B].[BLDAT],4) DocumentYear, cast((concat(left([B].[BLDAT],4),substring([B].[BLDAT],6,2))) as int) [PeriodBlock], [B].[GJAHR] FinancialYear, 
							 [B].[VERSN] TranVersion
				 from        [staging].[COBK] B) [BK]
inner join		(select      MANDT Client, KOKRS ControllingArea, BELNR DocumentNumber, OBJNR ObjectNumber, LEDNR LedgerNumber, FKBER FunctionalArea, WRTTP ValueTypeCode, VERSN TranDetVersion, VRGNG BusinessTransaction, 
				 			 BEKNZ DebitCredit, BELTP DebitType, SEGMENT Segment, GEBER Fund, GRANT_NBR [Grant], BUDGET_PD BudgetPeriod, MEINH UnitOfMeasure, PAOBJNR GLAccount, GJAHR FinancialYear, 
				 			 TWAER Currency, isnull(MEG001,0) [Quantity],	SGTXT Narration, KSTAR CostElement, TIMESTMP TranDetTimestamp, 
							 isnull(WTG009,0) Amount, 
							 9 FinancialPeriod, 
							 case when substring(OBJNR,7,2) = 'EM' then 'EMC1' when substring(OBJNR,7,2) = 'BC' then 'BC01' when substring(OBJNR,7,2) = 'LP' then 'LP01' else 'GG01' end CompanyCode,
				 			 case when [EP].[WRTTP] = '01' then 'Budget' when [EP].[WRTTP] = '04' then 'Actual' else 'Forecast' end Scenario, substring(OBJNR, 7, 10) CostCentreFromObjectNo, left(OBJNR, 2) TranDetType, 
				 			 substring(OBJNR, 7, 2) BUFromObjectNo, substring(OBJNR, 7, 20) CostCentre
				 from		 [staging].[COEJ] [EP]
				 where		 substring([EP].[OBJNR],1,2)	in			('KS', 'KL')
				   and		 [EP].[WRTTP]					=			'01'
				   and		 substring(OBJNR,7,2)			in			('GG', 'BC', 'EM', 'LP')
				   and		 WTG009							<>			0 ) [EP]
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
where			[EP].[TranDetType]							in			('KS', 'KL')
  and			[EP].[ValueTypeCode]						=			'01'
  and			[EP].[CompanyCode]							in			('GG01', 'BC01', 'EMC1', 'LP01')
union all
select			 [EP].[Client]																			  
				,[EP].[ControllingArea]																	  
				,[EP].[DocumentNumber]																	  
				,[EP].[ObjectNumber]																	  
				,[EP].[LedgerNumber]																	  
				,[EP].[FunctionalArea]																	  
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
				,[EP].[FinancialPeriod]														
				,case when [EP].[FinancialPeriod] = 1  then 'Jan'										  
					  when [EP].[FinancialPeriod] = 2  then 'Feb'										  
					  when [EP].[FinancialPeriod] = 3  then 'Mar'										  
					  when [EP].[FinancialPeriod] = 4  then 'Apr'										  
					  when [EP].[FinancialPeriod] = 5  then 'May'										  
					  when [EP].[FinancialPeriod] = 6  then 'Jun'										  
					  when [EP].[FinancialPeriod] = 7  then 'Jul'										  
					  when [EP].[FinancialPeriod] = 8  then 'Aug'										  
					  when [EP].[FinancialPeriod] = 9  then 'Sep'										  
					  when [EP].[FinancialPeriod] = 10 then 'Oct'										  
					  when [EP].[FinancialPeriod] = 11 then 'Nov'										  
					  else 'Dec' end [FinancialMonthShort]			  
				,[BK].[DocumentDate]														
				,[BK].[DocumentYear]														
				,[BK].[DocumentPeriod]														
				,[BK].[ProcessingDate]														
				,[BK].[SystemDate]															
				,[EP].[Currency]															
				,[EP].[Amount]																
				,[EP].[Quantity]
				,[EP].[Narration]															
				,[EP].[CompanyCode]															
				,[EP].[CostCentre]																	
				,[EP].[CostElement]															
				,[EP].[TranDetTimestamp]													
				,getdate() [LoadDate]
from			(select      cast([B].[BLDAT] as date) [DocumentDate], cast([B].[BUDAT] as date) [ProcessingDate], cast([B].[CPUDT] as date) [SystemDate], month(cast([B].[BLDAT] as date)) [DocumentPeriod], [B].[BELNR] [DocumentNumber], 
							 left([B].[BLDAT],4) DocumentYear, cast((concat(left([B].[BLDAT],4),substring([B].[BLDAT],6,2))) as int) [PeriodBlock], [B].[GJAHR] FinancialYear, 
							 [B].[VERSN] TranVersion
				 from        [staging].[COBK] B) [BK]
inner join		(select      MANDT Client, KOKRS ControllingArea, BELNR DocumentNumber, OBJNR ObjectNumber, LEDNR LedgerNumber, FKBER FunctionalArea, WRTTP ValueTypeCode, VERSN TranDetVersion, VRGNG BusinessTransaction, 
				 			 BEKNZ DebitCredit, BELTP DebitType, SEGMENT Segment, GEBER Fund, GRANT_NBR [Grant], BUDGET_PD BudgetPeriod, MEINH UnitOfMeasure, PAOBJNR GLAccount, GJAHR FinancialYear, 
				 			 TWAER Currency, isnull(MEG001,0) [Quantity],	SGTXT Narration, KSTAR CostElement, TIMESTMP TranDetTimestamp, 
							 isnull(WTG010,0) Amount, 
							 10 FinancialPeriod, 
							 case when substring(OBJNR,7,2) = 'EM' then 'EMC1' when substring(OBJNR,7,2) = 'BC' then 'BC01' when substring(OBJNR,7,2) = 'LP' then 'LP01' else 'GG01' end CompanyCode,
				 			 case when [EP].[WRTTP] = '01' then 'Budget' when [EP].[WRTTP] = '04' then 'Actual' else 'Forecast' end Scenario, substring(OBJNR, 7, 10) CostCentreFromObjectNo, left(OBJNR, 2) TranDetType, 
				 			 substring(OBJNR, 7, 2) BUFromObjectNo, substring(OBJNR, 7, 20) CostCentre
				 from		 [staging].[COEJ] [EP]
				 where		 substring([EP].[OBJNR],1,2)	in			('KS', 'KL')
				   and		 [EP].[WRTTP]					=			'01'
				   and		 substring(OBJNR,7,2)			in			('GG', 'BC', 'EM', 'LP')
				   and		 WTG010							<>			0 ) [EP]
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
where			[EP].[TranDetType]							in			('KS', 'KL')
  and			[EP].[ValueTypeCode]						=			'01'
  and			[EP].[CompanyCode]							in			('GG01', 'BC01', 'EMC1', 'LP01')
union all
select			 [EP].[Client]																			  
				,[EP].[ControllingArea]																	  
				,[EP].[DocumentNumber]																	  
				,[EP].[ObjectNumber]																	  
				,[EP].[LedgerNumber]																	  
				,[EP].[FunctionalArea]																	  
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
				,[EP].[FinancialPeriod]														
				,case when [EP].[FinancialPeriod] = 1  then 'Jan'										  
					  when [EP].[FinancialPeriod] = 2  then 'Feb'										  
					  when [EP].[FinancialPeriod] = 3  then 'Mar'										  
					  when [EP].[FinancialPeriod] = 4  then 'Apr'										  
					  when [EP].[FinancialPeriod] = 5  then 'May'										  
					  when [EP].[FinancialPeriod] = 6  then 'Jun'										  
					  when [EP].[FinancialPeriod] = 7  then 'Jul'										  
					  when [EP].[FinancialPeriod] = 8  then 'Aug'										  
					  when [EP].[FinancialPeriod] = 9  then 'Sep'										  
					  when [EP].[FinancialPeriod] = 10 then 'Oct'										  
					  when [EP].[FinancialPeriod] = 11 then 'Nov'										  
					  else 'Dec' end [FinancialMonthShort]			  
				,[BK].[DocumentDate]														
				,[BK].[DocumentYear]														
				,[BK].[DocumentPeriod]														
				,[BK].[ProcessingDate]														
				,[BK].[SystemDate]															
				,[EP].[Currency]															
				,[EP].[Amount]																
				,[EP].[Quantity]
				,[EP].[Narration]															
				,[EP].[CompanyCode]															
				,[EP].[CostCentre]																	
				,[EP].[CostElement]															
				,[EP].[TranDetTimestamp]													
				,getdate() [LoadDate]
from			(select      cast([B].[BLDAT] as date) [DocumentDate], cast([B].[BUDAT] as date) [ProcessingDate], cast([B].[CPUDT] as date) [SystemDate], month(cast([B].[BLDAT] as date)) [DocumentPeriod], [B].[BELNR] [DocumentNumber], 
							 left([B].[BLDAT],4) DocumentYear, cast((concat(left([B].[BLDAT],4),substring([B].[BLDAT],6,2))) as int) [PeriodBlock], [B].[GJAHR] FinancialYear, 
							 [B].[VERSN] TranVersion
				 from        [staging].[COBK] B) [BK]
inner join		(select      MANDT Client, KOKRS ControllingArea, BELNR DocumentNumber, OBJNR ObjectNumber, LEDNR LedgerNumber, FKBER FunctionalArea, WRTTP ValueTypeCode, VERSN TranDetVersion, VRGNG BusinessTransaction, 
				 			 BEKNZ DebitCredit, BELTP DebitType, SEGMENT Segment, GEBER Fund, GRANT_NBR [Grant], BUDGET_PD BudgetPeriod, MEINH UnitOfMeasure, PAOBJNR GLAccount, GJAHR FinancialYear, 
				 			 TWAER Currency, isnull(MEG001,0) [Quantity],	SGTXT Narration, KSTAR CostElement, TIMESTMP TranDetTimestamp, 
							 isnull(WTG011,0) Amount, 
							 11 FinancialPeriod, 
							 case when substring(OBJNR,7,2) = 'EM' then 'EMC1' when substring(OBJNR,7,2) = 'BC' then 'BC01' when substring(OBJNR,7,2) = 'LP' then 'LP01' else 'GG01' end CompanyCode,
				 			 case when [EP].[WRTTP] = '01' then 'Budget' when [EP].[WRTTP] = '04' then 'Actual' else 'Forecast' end Scenario, substring(OBJNR, 7, 10) CostCentreFromObjectNo, left(OBJNR, 2) TranDetType, 
				 			 substring(OBJNR, 7, 2) BUFromObjectNo, substring(OBJNR, 7, 20) CostCentre
				 from		 [staging].[COEJ] [EP]
				 where		 substring([EP].[OBJNR],1,2)	in			('KS', 'KL')
				   and		 [EP].[WRTTP]					=			'01'
				   and		 substring(OBJNR,7,2)			in			('GG', 'BC', 'EM', 'LP')
				   and		 WTG011							<>			0 ) [EP]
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
where			[EP].[TranDetType]							in			('KS', 'KL')
  and			[EP].[ValueTypeCode]						=			'01'
  and			[EP].[CompanyCode]							in			('GG01', 'BC01', 'EMC1', 'LP01')
union all 
select			 [EP].[Client]																			  
				,[EP].[ControllingArea]																	  
				,[EP].[DocumentNumber]																	  
				,[EP].[ObjectNumber]																	  
				,[EP].[LedgerNumber]																	  
				,[EP].[FunctionalArea]																	  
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
				,[EP].[FinancialPeriod]														
				,case when [EP].[FinancialPeriod] = 1  then 'Jan'										  
					  when [EP].[FinancialPeriod] = 2  then 'Feb'										  
					  when [EP].[FinancialPeriod] = 3  then 'Mar'										  
					  when [EP].[FinancialPeriod] = 4  then 'Apr'										  
					  when [EP].[FinancialPeriod] = 5  then 'May'										  
					  when [EP].[FinancialPeriod] = 6  then 'Jun'										  
					  when [EP].[FinancialPeriod] = 7  then 'Jul'										  
					  when [EP].[FinancialPeriod] = 8  then 'Aug'										  
					  when [EP].[FinancialPeriod] = 9  then 'Sep'										  
					  when [EP].[FinancialPeriod] = 10 then 'Oct'										  
					  when [EP].[FinancialPeriod] = 11 then 'Nov'										  
					  else 'Dec' end [FinancialMonthShort]			  
				,[BK].[DocumentDate]														
				,[BK].[DocumentYear]														
				,[BK].[DocumentPeriod]														
				,[BK].[ProcessingDate]														
				,[BK].[SystemDate]															
				,[EP].[Currency]															
				,[EP].[Amount]																
				,[EP].[Quantity]
				,[EP].[Narration]															
				,[EP].[CompanyCode]															
				,[EP].[CostCentre]																	
				,[EP].[CostElement]															
				,[EP].[TranDetTimestamp]													
				,getdate() [LoadDate]
from			(select      cast([B].[BLDAT] as date) [DocumentDate], cast([B].[BUDAT] as date) [ProcessingDate], cast([B].[CPUDT] as date) [SystemDate], month(cast([B].[BLDAT] as date)) [DocumentPeriod], [B].[BELNR] [DocumentNumber], 
							 left([B].[BLDAT],4) DocumentYear, cast((concat(left([B].[BLDAT],4),substring([B].[BLDAT],6,2))) as int) [PeriodBlock], [B].[GJAHR] FinancialYear, 
							 [B].[VERSN] TranVersion
				 from        [staging].[COBK] B) [BK]
inner join		(select      MANDT Client, KOKRS ControllingArea, BELNR DocumentNumber, OBJNR ObjectNumber, LEDNR LedgerNumber, FKBER FunctionalArea, WRTTP ValueTypeCode, VERSN TranDetVersion, VRGNG BusinessTransaction, 
				 			 BEKNZ DebitCredit, BELTP DebitType, SEGMENT Segment, GEBER Fund, GRANT_NBR [Grant], BUDGET_PD BudgetPeriod, MEINH UnitOfMeasure, PAOBJNR GLAccount, GJAHR FinancialYear, 
				 			 TWAER Currency, isnull(MEG001,0) [Quantity],	SGTXT Narration, KSTAR CostElement, TIMESTMP TranDetTimestamp, 
							 isnull(WTG012,0) Amount, 
							 12 FinancialPeriod, 
							 case when substring(OBJNR,7,2) = 'EM' then 'EMC1' when substring(OBJNR,7,2) = 'BC' then 'BC01' when substring(OBJNR,7,2) = 'LP' then 'LP01' else 'GG01' end CompanyCode,
				 			 case when [EP].[WRTTP] = '01' then 'Budget' when [EP].[WRTTP] = '04' then 'Actual' else 'Forecast' end Scenario, substring(OBJNR, 7, 10) CostCentreFromObjectNo, left(OBJNR, 2) TranDetType, 
				 			 substring(OBJNR, 7, 2) BUFromObjectNo, substring(OBJNR, 7, 20) CostCentre
				 from		 [staging].[COEJ] [EP]
				 where		 substring([EP].[OBJNR],1,2)	in			('KS', 'KL')
				   and		 [EP].[WRTTP]					=			'01'
				   and		 substring(OBJNR,7,2)			in			('GG', 'BC', 'EM', 'LP')
				   and		 WTG012							<>			0 ) [EP]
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
where			[EP].[TranDetType]							in			('KS', 'KL')
  and			[EP].[ValueTypeCode]						=			'01'
  and			[EP].[CompanyCode]							in			('GG01', 'BC01', 'EMC1', 'LP01')) Budgets


