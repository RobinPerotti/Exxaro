
insert into staging.CostTranDetail (
				[Client]
      ,[ControllingArea]
      ,[DocumentNumber]
      ,[ObjectNumber]
      ,[LedgerNumber]
      ,[FunctionalArea]
      ,[CompanyCode]
      ,[BusinessUnitCode]
      ,[CostCentre]
      ,[CostElement]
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
      ,[DocumentMonthShort]
      ,[DocumentYear]
      ,[DocumentPeriod]
      ,[DocumentDate]
      ,[ProcessingDate]
      ,[SystemDate]
      ,[Currency]
      ,[Narration]
      ,[TranDetTimestamp]
      ,[Amount]
      ,[Quantity]
      ,[LoadDate])

select		 [EP].[Client]																				  [Client]							
				,[EP].[ControllingArea]																	  [ControllingArea]				
				,[EP].[DocumentNumber]																	  [DocumentNumber]				
				,[EP].[ObjectNumber]																		  [ObjectNumber]					
				,[EP].[LedgerNumber]																		  [LedgerNumber]					
				,[EP].[FunctionalArea]																	  [FunctionalArea]				
				,[EP].[CompanyCode]																		  [CompanyCode]					
				,case when [EP].[CompanyCode] = 'BC01' then 'BEL'								  
					   when [EP].[CompanyCode] = 'GG01' then 'GGC'								  
					   when [EP].[CompanyCode] = 'LP01' then 'LPN'								  
					   when [EP].[CompanyCode] = 'EMC1' then 'MAT'								  
						when [EP].[CompanyCode] = 'MF01' then 'MAF'								  
				 else 'XXC' end																			  [BusinessUnitCode]			
				,[EP].[CostCentre]																		  [CostCentre]					
				,[EP].[CostElement]																		  [CostElement]					
				,[EP].[Scenario]																			  [Scenario]						
				,[EP].[ValueTypeCode]																	  [ValueTypeCode]				
				,[EP].[TranDetVersion]																	  [TranDetVersion]				
				,[EP].[BusinessTransaction]															  [BusinessTransaction]		
				,[T].[ValueTypeReporting]																  [ValueTypeReporting]			
				,[T].[MeasureTypeReporting]															  [MeasureTypeReporting]		
				,[T].[ValueTypeDetailReporting]														  [ValueTypeDetailReporting] 
				,[T].[StatisticsID]																		  [StatisticsID]					
				,[K].[ValuationView] 																	  [ValuationView]				
				,[EP].[DebitCredit]																		  [DebitCredit]					
				,[EP].[DebitType]																			  [DebitType]						
				,[EP].[Segment]																			  [Segment]						
				,[EP].[Fund]																				  [Fund]							
				,[EP].[Grant]																				  [Grant]							
				,[EP].[BudgetPeriod]																		  [BudgetPeriod]					
				,[BK].[PeriodBlock]																		  [PeriodBlock]					
				,[EP].[UnitOfMeasure]																	  [UnitOfMeasure]				
				,[EP].[GLAccount]																			  [GLAccount]						
				,[EP].[FinancialYear]																	  [FinancialYear]				
				,[EP].[FinancialPeriod]																	  [FinancialPeriod]				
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
					  else 'Dec' end																		  [DocumentMonthShort]					 	
				,[BK].[DocumentYear]																		  [DocumentYear]								 
				,[BK].[DocumentMonthNo]																	  [DocumentPeriod]		
				,[BK].[DocumentDate]																		  [DocumentDate]			
				,[BK].[ProcessingDate]																	  [ProcessingDate]		
				,[BK].[SystemDate]																		  [SystemDate]				
				,[EP].[Currency]																		 	  [Currency]				
				,[EP].[Narration]																			  [Narration]				
				,[EP].[TranDetTimestamp]																  [TranDetTimestamp]		
				,[EP].[Amount]																				  [Amount]						
				,0																			 					  [Quantity]		
				,getdate()																					  [LoadDate]		
from			(select      [BK].[BLDAT] [DocumentDate], [BK].[BUDAT] [ProcessingDate], [BK].[CPUDT] [SystemDate], [BK].[BELNR] [DocumentNumber], 
							 left([BK].[BLDAT],4) DocumentYear, cast((concat(left([BK].[BLDAT],4),substring([BK].[BLDAT],6,2))) as int) [PeriodBlock], [BK].[GJAHR] FinancialYear, 
							 [BK].[VERSN] TranVersion, cast((substring([BK].[BLDAT],6,2)) as int) [DocumentMonthNo]
				 from        [staging].[COBK] BK) [BK]
inner join		(select      MANDT Client, KOKRS ControllingArea, BELNR DocumentNumber, OBJNR ObjectNumber, LEDNR LedgerNumber, FKBER FunctionalArea, WRTTP ValueTypeCode, VERSN TranDetVersion, VRGNG BusinessTransaction, 
				 			 BEKNZ DebitCredit, BELTP DebitType, SEGMENT Segment, GEBER Fund, GRANT_NBR [Grant], BUDGET_PD BudgetPeriod, MEINH UnitOfMeasure, GKONT GLAccount, GJAHR FinancialYear, cast(right(PERIO,2) as int) FinancialPeriod, 
				 			 TWAER Currency, isnull(WTGBTR,0) Amount, SGTXT Narration, KSTAR CostElement, TIMESTMP TranDetTimestamp, BUKRS CompanyCode,
				 			 case when [EP].[WRTTP] = '01' then 'Budget' when [EP].[WRTTP] = '04' then 'Actual' else 'Forecast' end Scenario, substring(OBJNR, 7, 10) CostCentreFromObjectNo, left(OBJNR, 2) TranDetType, 
				 			 substring(OBJNR, 7, 2) BUFromObjectNo, substring(OBJNR, 7, 10) CostCentre
				 from		 [staging].[COEP] [EP]
				 where		 substring([EP].[OBJNR],1,2)	=			'KS'
				   and		 [EP].[WRTTP]					in			('04', '01')
				   and		 [EP].[BUKRS]					in			('GG01', 'BC01', 'EMC1', 'LP01', 'MF01')) [EP]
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
  and			[EP].[ValueTypeCode]							in			('04', '01')
  and			[EP].[CompanyCode]							in			('GG01', 'BC01', 'EMC1', 'LP01', 'MF01')
  and			[EP].[FinancialYear]							in			('2023','2024','2025','2026')			
union all
select		 [EP].[Client]																				  [Client]							
				,[EP].[ControllingArea]																	  [ControllingArea]				
				,[EP].[DocumentNumber]																	  [DocumentNumber]				
				,[EP].[ObjectNumber]																		  [ObjectNumber]					
				,[EP].[LedgerNumber]																		  [LedgerNumber]					
				,[EP].[FunctionalArea]																	  [FunctionalArea]				
				,[EP].[CompanyCode]																		  [CompanyCode]					
				,case when [EP].[CompanyCode] = 'BC01' then 'BEL'								  
					   when [EP].[CompanyCode] = 'GG01' then 'GGC'								  
					   when [EP].[CompanyCode] = 'LP01' then 'LPN'								  
					   when [EP].[CompanyCode] = 'EMC1' then 'MAT'								  
						when [EP].[CompanyCode] = 'MF01' then 'MAF'								  
				 else 'XXC' end																			  [BusinessUnitCode]			
				,[EP].[CostCentre]																		  [CostCentre]					
				,[EP].[CostElement]																		  [CostElement]					
				,[EP].[Scenario]																			  [Scenario]						
				,[EP].[ValueTypeCode]																	  [ValueTypeCode]				
				,[EP].[TranDetVersion]																	  [TranDetVersion]				
				,[EP].[BusinessTransaction]															  [BusinessTransaction]		
				,[T].[ValueTypeReporting]																  [ValueTypeReporting]			
				,[T].[MeasureTypeReporting]															  [MeasureTypeReporting]		
				,[T].[ValueTypeDetailReporting]														  [ValueTypeDetailReporting] 
				,[T].[StatisticsID]																		  [StatisticsID]					
				,[K].[ValuationView] 																	  [ValuationView]				
				,[EP].[DebitCredit]																		  [DebitCredit]					
				,[EP].[DebitType]																			  [DebitType]						
				,[EP].[Segment]																			  [Segment]						
				,[EP].[Fund]																				  [Fund]							
				,[EP].[Grant]																				  [Grant]							
				,[EP].[BudgetPeriod]																		  [BudgetPeriod]					
				,[BK].[PeriodBlock]																		  [PeriodBlock]					
				,[EP].[UnitOfMeasure]																	  [UnitOfMeasure]				
				,[EP].[GLAccount]																			  [GLAccount]						
				,[EP].[FinancialYear]																	  [FinancialYear]				
				,[EP].[FinancialPeriod]																	  [FinancialPeriod]				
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
					  else 'Dec' end																		  [DocumentMonthShort]					 	
				,[BK].[DocumentYear]																		  [DocumentYear]								 
				,[BK].[DocumentMonthNo]																	  [DocumentPeriod]		
				,[BK].[DocumentDate]																		  [DocumentDate]			
				,[BK].[ProcessingDate]																	  [ProcessingDate]		
				,[BK].[SystemDate]																		  [SystemDate]				
				,[EP].[Currency]																		 	  [Currency]				
				,[EP].[Narration]																			  [Narration]				
				,[EP].[TranDetTimestamp]																  [TranDetTimestamp]		
				,[EP].[Amount]																				  [Amount]						
				,0																			 					  [Quantity]		
				,getdate()																					  [LoadDate]		
from			(select      [BK].[BLDAT] [DocumentDate], [BK].[BUDAT] [ProcessingDate], [BK].[CPUDT] [SystemDate], [BK].[BELNR] [DocumentNumber], 
							 left([BK].[BLDAT],4) DocumentYear, cast((concat(left([BK].[BLDAT],4),substring([BK].[BLDAT],6,2))) as int) [PeriodBlock], [BK].[GJAHR] FinancialYear, 
							 [BK].[VERSN] TranVersion, cast((substring([BK].[BLDAT],6,2)) as int) [DocumentMonthNo]
				 from        [staging].[COBK] BK) [BK]
inner join		(select      Client, ControllingArea, DocumentNumber, ObjectNumber, LedgerNumber, FunctionalArea, ValueTypeCode, TranDetVersion, BusinessTransaction, 
				 			 DebitCredit, DebitType, Segment, Fund, [Grant], BudgetPeriod, UnitOfMeasure, '' GLAccount, FinancialYear, REPLACE(ActualTC,'WTG0','') FinancialPeriod, 
				 			 Currency, Actual Amount, Narration, CostElement, TranDetTimestamp, CompanyCode,
				 			 Scenario, CostCentreFromObjectNo, TranDetType, 
				 			 BUFromObjectNo, CostCentre
from
(select      MANDT Client, KOKRS ControllingArea, BELNR DocumentNumber, OBJNR ObjectNumber, LEDNR LedgerNumber, FKBER FunctionalArea, WRTTP ValueTypeCode, VERSN TranDetVersion, VRGNG BusinessTransaction, 
				 			 BEKNZ DebitCredit, BELTP DebitType, SEGMENT Segment, GEBER Fund, GRANT_NBR [Grant], BUDGET_PD BudgetPeriod, MEINH UnitOfMeasure, '' GLAccount, GJAHR FinancialYear,
				 			 TWAER Currency, SGTXT Narration, KSTAR CostElement, TIMESTMP TranDetTimestamp, case when substring(OBJNR, 7, 2) = 'GG' then 'GG01' when substring(OBJNR, 7, 2) = 'LP' then 'LP01' when substring(OBJNR, 7, 2) = 'BC' then 'BC01' when substring(OBJNR, 7, 2) = 'EM' then 'EMC1' when substring(OBJNR, 7, 2) = 'MF' then 'MF01' else 'UN01' end  CompanyCode,
				 			 case when [EJ].[WRTTP] = '01' then 'Budget' when [EJ].[WRTTP] = '04' then 'Actual' else 'Forecast' end Scenario, substring(OBJNR, 7, 10) CostCentreFromObjectNo, left(OBJNR, 2) TranDetType, 
				 			 substring(OBJNR, 7, 2) BUFromObjectNo, substring(OBJNR, 7, 20) CostCentre, [WTG001], [WTG002], [WTG003], [WTG004], [WTG005], [WTG006], [WTG007], [WTG008], [WTG009], [WTG010], [WTG011], [WTG012]
				 from		 [staging].[COEJ] [EJ]
				 where		 substring([EJ].[OBJNR],1,2)	=			'KS'
				   and		 [EJ].[WRTTP]					in			('04', '01')) CP
					unpivot 
  ( Actual FOR [ActualTC] 
    in (    [WTG001] 
      ,[WTG002]
      ,[WTG003] 
      ,[WTG004] 
      ,[WTG005] 
      ,[WTG006] 
      ,[WTG007] 
      ,[WTG008] 
      ,[WTG009] 
      ,[WTG010] 
      ,[WTG011] 
      ,[WTG012]  ) ) AS CP) [EP]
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
  and			[EP].[ValueTypeCode]							in			('04', '01')
  and			[EP].[CompanyCode]							in			('GG01', 'BC01', 'EMC1', 'LP01', 'MF01')
  and			[EP].[FinancialYear]							in			('2023','2024','2025','2026')	


