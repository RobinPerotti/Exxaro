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
--select count(*)
from			(select      cast([B].[BLDAT] as date) [DocumentDate], cast([B].[BUDAT] as date) [ProcessingDate], cast([B].[CPUDT] as date) [SystemDate], month(cast([B].[BLDAT] as date)) [DocumentPeriod], [B].[BELNR] [DocumentNumber], 
							 left([B].[BLDAT],4) DocumentYear, cast((concat(left([B].[BLDAT],4),substring([B].[BLDAT],6,2))) as int) [PeriodBlock], [B].[GJAHR] FinancialYear, 
							 [B].[VERSN] TranVersion
				 from        [staging].[COBK] B) [BK]
inner join		(select      MANDT Client, KOKRS ControllingArea, BELNR DocumentNumber, OBJNR ObjectNumber, LEDNR LedgerNumber, FKBER FunctionalArea, WRTTP ValueTypeCode, VERSN TranDetVersion, VRGNG BusinessTransaction, 
				 			 BEKNZ DebitCredit, BELTP DebitType, SEGMENT Segment, GEBER Fund, GRANT_NBR [Grant], BUDGET_PD BudgetPeriod, MEINH UnitOfMeasure, GKONT GLAccount, GJAHR FinancialYear, cast(PERIO as int) FinancialPeriod, 
				 			 TWAER Currency, isnull(WTGBTR,0) Amount, isnull(MEGBTR,0) [Quantity],	SGTXT Narration, KSTAR CostElement, TIMESTMP TranDetTimestamp, BUKRS CompanyCode,
				 			 case when [EP].[WRTTP] = '01' then 'Budget' when [EP].[WRTTP] = '04' then 'Actual' else 'Forecast' end Scenario, substring(OBJNR, 7, 10) CostCentreFromObjectNo, left(OBJNR, 2) TranDetType, 
				 			 substring(OBJNR, 7, 2) BUFromObjectNo, substring(OBJNR, 7, 20) CostCentre
				 from		 [staging].[COEP] [EP]
				 where		 substring([EP].[OBJNR],1,2)	in			('KS', 'KL')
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
where			[EP].[TranDetType]							in			('KS', 'KL')
  and			[EP].[ValueTypeCode]						=			'04'
  and			[EP].[CompanyCode]							in			('GG01', 'BC01', 'EMC1', 'LP01')
  and			[BK].[FinancialYear]						in			(2024)

-- 2093590
-- 1327805 2024
--select count (*)
--from			(select      [BK].[BLDAT] [DocumentDate], [BK].[BUDAT] [ProcessingDate], [BK].[CPUDT] [SystemDate], substring([BK].[BLDAT],6,2) DocumentMonthNo, [BK].[BELNR] [DocumentNumber], 
--							 left([BK].[BLDAT],4) DocumentYear, cast((concat(left([BK].[BLDAT],4),substring([BK].[BLDAT],6,2))) as int) [PeriodBlock], [BK].[GJAHR] FinancialYear, 
--							 [BK].[VERSN] TranVersion, cast((substring([BK].[BLDAT],6,2)) as int) [FinancialMonthNo]
--				 from        [dbo].[COBK] BK) [BK]
--inner join		(select      MANDT Client, KOKRS ControllingArea, BELNR DocumentNumber, OBJNR ObjectNumber, LEDNR LedgerNumber, FKBER FunctionalArea, WRTTP ValueTypeCode, VERSN TranDetVersion, VRGNG BusinessTransaction, 
--				 			 BEKNZ DebitCredit, BELTP DebitType, SEGMENT Segment, GEBER Fund, GRANT_NBR [Grant], BUDGET_PD BudgetPeriod, MEINH UnitOfMeasure, GKONT GLAccount, GJAHR FinancialYear, 
--				 			 TWAER Currency, isnull(WTGBTR,0) Amount, SGTXT Narration, KSTAR CostElement, TIMESTMP TranDetTimestamp, BUKRS CompanyCode,
--				 			 case when [EP].[WRTTP] = '01' then 'Budget' when [EP].[WRTTP] = '04' then 'Actual' else 'Forecast' end Scenario, substring(OBJNR, 7, 10) CostCentreFromObjectNo, left(OBJNR, 2) TranDetType, 
--				 			 substring(OBJNR, 7, 2) BUFromObjectNo, substring(OBJNR, 7, 10) CostCentre
--				 from		 [dbo].[COEP] [EP]
--				 where		 substring([EP].[OBJNR],1,2)	=			'KS'
--				   and		 [EP].[WRTTP]					=			'04'
--				   and		 [EP].[BUKRS]					in			('GG01', 'BC01', 'EMC1', 'LP01')) [EP]
--   on			[BK].[DocumentNumber]						=			[EP].[DocumentNumber]
--  and			[BK].[FinancialYear]						=			[EP].[FinancialYear]
--  and			[BK].[TranVersion]							=			[EP].[TranDetVersion]
--left outer join (select		isnull(VTYPE_BIW,'010') ValueTypeReporting, isnull(MEASTYPE_BIW,'001000') MeasureTypeReporting, isnull(VTDETAIL_BIW,'01') ValueTypeDetailReporting, 
--							isnull(VTSTAT_BIW,'0') StatisticsID, WRTTP_OLTP ValueTypeCode, VRGNG_OLTP BusinessTransaction
--				 from		[dbo].[COSP_VTYPE]) [T]
--   on			[EP].[ValueTypeCode]						=			[T].[ValueTypeCode]
--  and			[EP].[BusinessTransaction]					=			[T].[BusinessTransaction]
--left outer join (select		isnull([VALUTYP],'') [ValuationView], [KOKRS] [ControllingArea], [VERSN] [TranDetVersion]
--				 from		[dbo].[TKA09]) [K]
--   on			[EP].[ControllingArea]						=			[K].[ControllingArea]	
--  and			[EP].[TranDetVersion]						=			[K].[TranDetVersion]	
--where			[EP].[TranDetType]							=			'KS'
--  and			[EP].[ValueTypeCode]						=			'04'
--  and			[EP].[CompanyCode]							in			('GG01', 'BC01', 'EMC1', 'LP01')
--  and			[EP].[FinancialYear]						=			2023


--  --2026			-		483088
--  --2025			-		991398
--  --2024			-		948848
--  --2023			-		922504

--select FinancialYear, count(*)
--from [staging].[CostTransactionDetail]
--group by FinancialYear

--alter table [staging].[CostTransactionDetail]
--alter column CostCentre nvarchar(50)