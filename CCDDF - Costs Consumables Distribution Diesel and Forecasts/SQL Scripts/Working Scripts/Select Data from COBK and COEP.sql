select		 [EP].[Client]																					[Client]							
				,[EP].[ControllingArea]																		[ControllingArea]				
				,[EP].[DocumentNumber]																		[DocumentNumber]				
				,[EP].[ObjectNumber]																			[ObjectNumber]					
				,[EP].[LedgerNumber]																			[LedgerNumber]					
				,[EP].[FunctionalArea]																		[FunctionalArea]
				,[Sc].[ScenarioID]																			[ScenarioID]
				,[EP].[Scenario]																				[Scenario]
				,[EP].[ValueTypeCode]																		[ValueTypeCode]
				,[EP].[TranDetVersion]																		[TranDetVersion]				
				,[EP].[BusinessTransaction]																[BusinessTransaction]		
				,[T].[ValueTypeReporting]																	[ValueTypeReporting]			
				,[T].[MeasureTypeReporting]																[MeasureTypeReporting]		
				,[T].[ValueTypeDetailReporting]															[ValueTypeDetailReporting] 
				,[T].[StatisticsID]																			[StatisticsID]					
				,[K].[ValuationView] 																		[ValuationView]				
				,[EP].[DebitCredit]																			[DebitCredit]					
				,[EP].[DebitType]																				[DebitType]						
				,[EP].[Segment]																				[Segment]						
				,[EP].[Fund]																					[Fund]							
				,[EP].[Grant]																					[Grant]							
				,[EP].[BudgetPeriod]																			[BudgetPeriod]					
				,[BK].[PeriodBlock]																			[PeriodBlock]					
				,[EP].[UnitOfMeasure]																		[UnitOfMeasure]	
				,[U].[UnitOfMeasureID]																		[UnitOfMeasureID]
				,[EP].[GLAccount]																				[GLAccount]						
				,[EP].[FinancialYear]																		[FinancialYear]	
				,cast([EP].[FinancialYear] as nvarchar(4))											[FinancialYearTxt]
				,[EP].[FinancialPeriod]																		[FinancialPeriod]
				,cast([EP].[FinancialPeriod] as nvarchar(2))											[FinancialPeriodTxt]
				,(([EP].[FinancialYear] *100) + [EP].[FinancialPeriod])							[YYYYMM]
				,try_cast(concat(
							cast([EP].[FinancialYear] as nvarchar(4)),'-',
							case when len([EP].[FinancialPeriod]) = 1 then '0' else '' end,
							cast([EP].[FinancialPeriod] as nvarchar(2)),'-01') as date)			[CostTranDate]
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
					   else 'Dec' end																			[FinancialMonthShort]
				,[BK].[DocumentDate]																			[DocumentDate]
				,[BK].[DocumentYear]																			[DocumentYear]	
				,[BK].[DocumentMonthNo]																		[DocumentPeriod]
				,[BK].[ProcessingDate]																		[ProcessingDate]		
				,[BK].[SystemDate]																			[SystemDate]				
				,[EP].[Currency]																		 		[Currency]			
				,[Cu].[CurrencyID]																			[CurrencyID]				
				,[EP].[Amount]																					[Amount]						
				,[EP].[Quantity]														 						[Quantity]
				,[EP].[Narration]																				[Narration]	
				,[EP].[CompanyCode]																			[CompanyCode]
				,[Co].[CompanyID]																				[CompanyID]	
				,[Bu].[BusinessUnit]																			[BusinessUnitCode]
				,[Bu].[BusinessUnitID]																		[BusinessUnitID]
				,[CCE].[CC_CE_ID]																				[CC_CE_ID]
				,[CCE].[CC_CE_Code]																			[CC_CE_Code]
				,[CC].[CostCentreID] 																		[CostCentreID]
				,[EP].[CostCentre]																			[CostCentre]
				,[CC].[CostCentreName]																		[CostCentreName]
				,[CC].[CC_Level1]																				[CC_Level1]
				,[CC].[CC_Level1_Name]																		[CC_Level1_Name]
				,[CC].[CC_Level2]																				[CC_Level2]
				,[CC].[CC_Level2_Name]																		[CC_Level2_Name]
				,[CC].[CC_Level3]																				[CC_Level3]
				,[CC].[CC_Level3_Name]																		[CC_Level3_Name]
				,[CC].[CC_Level4]																				[CC_Level4]
				,[CC].[CC_Level4_Name]																		[CC_Level4_Name]
				,[CC].[CC_Level5]																				[CC_Level5]
				,[CC].[CC_Level5_Name]																		[CC_Level5_Name]
				,[CC].[CC_Level6]																				[CC_Level6]
				,[CC].[CC_Level6_Name]																		[CC_Level6_Name]
				,[CC].[CC_Level7]																				[CC_Level7]
				,[CC].[CC_Level7_Name]																		[CC_Level7_Name]
				,[CC].[CC_Level8]																				[CC_Level8]
				,[CC].[CC_Level8_Name]																		[CC_Level8_Name]
				,[CC].[CC_Level9]																				[CC_Level9]
				,[CC].[CC_Level9_Name]																		[CC_Level9_Name]
				,[CC].[CC_Level10]																			[CC_Level10]
				,[CC].[CC_Level10_Name]																		[CC_Level10_Name]
				,[CC].[CC_Level11]																			[CC_Level11]
				,[CC].[CC_Level11_Name]																		[CC_Level11_Name]
				,[CE].[CostElementID]																		[CostElementID]
				,[EP].[CostElement]																			[CostElement]					
				,[CE].[CostElementName]																		[CostElementName]
				,[CE].[CE_Level1]																				[CE_Level1]
				,[CE].[CE_Level1_Name]																		[CE_Level1_Name]
				,[CE].[CE_Level2]																				[CE_Level2]
				,[CE].[CE_Level2_Name]																		[CE_Level2_Name]
				,[CE].[CE_Level3]																				[CE_Level3]
				,[CE].[CE_Level3_Name]																		[CE_Level3_Name]
				,[CE].[CE_Level4]																				[CE_Level4]
				,[CE].[CE_Level4_Name]																		[CE_Level4_Name]
				,[CE].[CE_Level5]																				[CE_Level5]
				,[CE].[CE_Level5_Name]																		[CE_Level5_Name]
				,[CE].[CE_Level6]																				[CE_Level6]
				,[CE].[CE_Level6_Name]																		[CE_Level6_Name]
				,[CE].[CE_Level7]																				[CE_Level7]
				,[CE].[CE_Level7_Name]																		[CE_Level7_Name]
				,[CE].[CE_Level8]																				[CE_Level8]
				,[CE].[CE_Level8_Name]																		[CE_Level8_Name]
				,[CE].[CE_Level9]																				[CE_Level9]
				,[CE].[CE_Level9_Name]																		[CE_Level9_Name]
				,[CE].[CE_Level10]																			[CE_Level10]
				,[CE].[CE_Level10_Name]																		[CE_Level10_Name]
				,[CE].[CE_Level11]																			[CE_Level11]
				,[CE].[CE_Level11_Name]																		[CE_Level11_Name]
				,getdate()																						[LoadDate]
				,'staging.COBK, staging.COEP'																[SourceTable]
from			(select      [BK].[BLDAT] [DocumentDate], [BK].[BUDAT] [ProcessingDate], [BK].[CPUDT] [SystemDate], [BK].[BELNR] [DocumentNumber], 
							 left([BK].[BLDAT],4) DocumentYear, cast((concat(left([BK].[BLDAT],4),substring([BK].[BLDAT],6,2))) as int) [PeriodBlock], [BK].[GJAHR] FinancialYear, 
							 [BK].[VERSN] TranVersion, cast((substring([BK].[BLDAT],6,2)) as int) [DocumentMonthNo]
				 from        [staging].[COBK] (nolock) BK) [BK]
inner join		(select      MANDT Client, KOKRS ControllingArea, BELNR DocumentNumber, OBJNR ObjectNumber, LEDNR LedgerNumber, FKBER FunctionalArea, WRTTP ValueTypeCode, VERSN TranDetVersion, VRGNG BusinessTransaction, 
				 			 BEKNZ DebitCredit, BELTP DebitType, SEGMENT Segment, GEBER Fund, GRANT_NBR [Grant], BUDGET_PD BudgetPeriod, MEINH UnitOfMeasure, GKONT GLAccount, GJAHR FinancialYear, cast(right(PERIO,2) as int) FinancialPeriod, 
				 			 TWAER Currency, isnull(WTGBTR,0) Amount, isnull(MEGBTR,0) Quantity, SGTXT Narration, KSTAR CostElement, TIMESTMP TranDetTimestamp, BUKRS CompanyCode,
				 			 case when [EP].[WRTTP] = '01' then 'Budget' when [EP].[WRTTP] = '04' then 'Actual' else 'Forecast' end Scenario, substring(OBJNR, 7, 10) CostCentreFromObjectNo, left(OBJNR, 2) TranDetType, 
				 			 substring(OBJNR, 7, 2) BUFromObjectNo, substring(OBJNR, 7, 10) CostCentre
				 from		 [staging].[COEP] (nolock) [EP]
				 where		 substring([EP].[OBJNR],1,2)	=			'KS'
				   and		 [EP].[WRTTP]					in			('04', '01')
				   --and		 [EP].[BUKRS]					in			('GG01', 'BC01', 'EMC1', 'LP01', 'MF01')
					and		 [EP].[BUKRS]					in			('BC01', 'GG01', 'LP01', 'EMC1', 'CM01', 'CB01', 'DN01', 'EC01', 'HL01', 'TS01')) [EP]
   on			[BK].[DocumentNumber]						=			[EP].[DocumentNumber]
  and			[BK].[FinancialYear]							=			[EP].[FinancialYear]
  and			[BK].[TranVersion]							=			[EP].[TranDetVersion]
left outer join	[dim].[Company] (nolock) [Co]
   on			[EP].[CompanyCode]							=			[Co].[CompanyCode]
left outer join	[dim].[BusinessUnit] (nolock) [Bu]
   on			[Co].[BusinessUnit]							=			[Bu].[BusinessUnit]
left outer join	[dim].[Scenario] (nolock) [Sc]
   on			[EP].[Scenario]								=			[Sc].[Scenario]
left outer join	[dim].[Currency] (nolock) [Cu]
   on			[EP].[Currency]								=			[Cu].[CurrencyCode]
left outer join	[dim].[UnitOfMeasure] (nolock) [U]
   on			[EP].[UnitOfMeasure]							=			[U].[UnitOfMeasureCode]
left outer join	[dim].[CostCentre] (nolock) [CC]
   on			[EP].[CostCentre]								=			[CC].[CostCentre]
left outer join	[dim].[CostElement] (nolock) [CE]
   on			[EP].[CostElement]							=			[CE].[CostElement]
left outer join	[dim].[CostCentreElement] (nolock) [CCE]
   on			[CC].[CostCentreID]							=			[CCE].[CostCentreID]
  and			[CE].[CostElementID]							=			[CCE].[CostElementID]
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
  --and			[EP].[CompanyCode]							in			('GG01', 'BC01', 'EMC1', 'LP01', 'MF01')
  and			[EP].[CompanyCode]							in			('BC01', 'GG01', 'LP01', 'EMC1', 'CM01', 'CB01', 'DN01', 'EC01', 'HL01', 'TS01')

union all
select		 [EP].[Client]																					[Client]							
				,[EP].[ControllingArea]																		[ControllingArea]				
				,[EP].[DocumentNumber]																		[DocumentNumber]				
				,[EP].[ObjectNumber]																			[ObjectNumber]					
				,[EP].[LedgerNumber]																			[LedgerNumber]					
				,[EP].[FunctionalArea]																		[FunctionalArea]
				,[Sc].[ScenarioID]																			[ScenarioID]
				,[EP].[Scenario]																				[Scenario]
				,[EP].[ValueTypeCode]																		[ValueTypeCode]
				,[EP].[TranDetVersion]																		[TranDetVersion]				
				,[EP].[BusinessTransaction]																[BusinessTransaction]		
				,[T].[ValueTypeReporting]																	[ValueTypeReporting]			
				,[T].[MeasureTypeReporting]																[MeasureTypeReporting]		
				,[T].[ValueTypeDetailReporting]															[ValueTypeDetailReporting] 
				,[T].[StatisticsID]																			[StatisticsID]					
				,[K].[ValuationView] 																		[ValuationView]				
				,[EP].[DebitCredit]																			[DebitCredit]					
				,[EP].[DebitType]																				[DebitType]						
				,[EP].[Segment]																				[Segment]						
				,[EP].[Fund]																					[Fund]							
				,[EP].[Grant]																					[Grant]							
				,[EP].[BudgetPeriod]																			[BudgetPeriod]					
				,[BK].[PeriodBlock]																			[PeriodBlock]					
				,[EP].[UnitOfMeasure]																		[UnitOfMeasure]	
				,[U].[UnitOfMeasureID]																		[UnitOfMeasureID]
				,[EP].[GLAccount]																				[GLAccount]						
				,[EP].[FinancialYear]																		[FinancialYear]	
				,cast([EP].[FinancialYear] as nvarchar(4))											[FinancialYearTxt]
				,[EP].[FinancialPeriod]																		[FinancialPeriod]
				,cast([EP].[FinancialPeriod] as nvarchar(2))											[FinancialPeriodTxt]
				,(([EP].[FinancialYear] *100) + [EP].[FinancialPeriod])							[YYYYMM]
				,try_cast(concat(
							cast([EP].[FinancialYear] as nvarchar(4)),'-',
							case when len([EP].[FinancialPeriod]) = 1 then '0' else '' end,
							cast([EP].[FinancialPeriod] as nvarchar(2)),'-01') as date)			[CostTranDate]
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
					   else 'Dec' end																			[FinancialMonthShort]
				,[BK].[DocumentDate]																			[DocumentDate]
				,[BK].[DocumentYear]																			[DocumentYear]	
				,[BK].[DocumentMonthNo]																		[DocumentPeriod]
				,[BK].[ProcessingDate]																		[ProcessingDate]		
				,[BK].[SystemDate]																			[SystemDate]				
				,[EP].[Currency]																		 		[Currency]			
				,[Cu].[CurrencyID]																			[CurrencyID]				
				,[EP].[Amount]																					[Amount]						
				,0														 											[Quantity]
				,[EP].[Narration]																				[Narration]	
				,[EP].[CompanyCode]																			[CompanyCode]
				,[Co].[CompanyID]																				[CompanyID]	
				,[Bu].[BusinessUnit]																			[BusinessUnitCode]
				,[Bu].[BusinessUnitID]																		[BusinessUnitID]
				,[CCE].[CC_CE_ID]																				[CC_CE_ID]
				,[CCE].[CC_CE_Code]																			[CC_CE_Code]
				,[CC].[CostCentreID] 																		[CostCentreID]
				,[EP].[CostCentre]																			[CostCentre]
				,[CC].[CostCentreName]																		[CostCentreName]
				,[CC].[CC_Level1]																				[CC_Level1]
				,[CC].[CC_Level1_Name]																		[CC_Level1_Name]
				,[CC].[CC_Level2]																				[CC_Level2]
				,[CC].[CC_Level2_Name]																		[CC_Level2_Name]
				,[CC].[CC_Level3]																				[CC_Level3]
				,[CC].[CC_Level3_Name]																		[CC_Level3_Name]
				,[CC].[CC_Level4]																				[CC_Level4]
				,[CC].[CC_Level4_Name]																		[CC_Level4_Name]
				,[CC].[CC_Level5]																				[CC_Level5]
				,[CC].[CC_Level5_Name]																		[CC_Level5_Name]
				,[CC].[CC_Level6]																				[CC_Level6]
				,[CC].[CC_Level6_Name]																		[CC_Level6_Name]
				,[CC].[CC_Level7]																				[CC_Level7]
				,[CC].[CC_Level7_Name]																		[CC_Level7_Name]
				,[CC].[CC_Level8]																				[CC_Level8]
				,[CC].[CC_Level8_Name]																		[CC_Level8_Name]
				,[CC].[CC_Level9]																				[CC_Level9]
				,[CC].[CC_Level9_Name]																		[CC_Level9_Name]
				,[CC].[CC_Level10]																			[CC_Level10]
				,[CC].[CC_Level10_Name]																		[CC_Level10_Name]
				,[CC].[CC_Level11]																			[CC_Level11]
				,[CC].[CC_Level11_Name]																		[CC_Level11_Name]
				,[CE].[CostElementID]																		[CostElementID]
				,[EP].[CostElement]																			[CostElement]					
				,[CE].[CostElementName]																		[CostElementName]
				,[CE].[CE_Level1]																				[CE_Level1]
				,[CE].[CE_Level1_Name]																		[CE_Level1_Name]
				,[CE].[CE_Level2]																				[CE_Level2]
				,[CE].[CE_Level2_Name]																		[CE_Level2_Name]
				,[CE].[CE_Level3]																				[CE_Level3]
				,[CE].[CE_Level3_Name]																		[CE_Level3_Name]
				,[CE].[CE_Level4]																				[CE_Level4]
				,[CE].[CE_Level4_Name]																		[CE_Level4_Name]
				,[CE].[CE_Level5]																				[CE_Level5]
				,[CE].[CE_Level5_Name]																		[CE_Level5_Name]
				,[CE].[CE_Level6]																				[CE_Level6]
				,[CE].[CE_Level6_Name]																		[CE_Level6_Name]
				,[CE].[CE_Level7]																				[CE_Level7]
				,[CE].[CE_Level7_Name]																		[CE_Level7_Name]
				,[CE].[CE_Level8]																				[CE_Level8]
				,[CE].[CE_Level8_Name]																		[CE_Level8_Name]
				,[CE].[CE_Level9]																				[CE_Level9]
				,[CE].[CE_Level9_Name]																		[CE_Level9_Name]
				,[CE].[CE_Level10]																			[CE_Level10]
				,[CE].[CE_Level10_Name]																		[CE_Level10_Name]
				,[CE].[CE_Level11]																			[CE_Level11]
				,[CE].[CE_Level11_Name]																		[CE_Level11_Name]
				,getdate()																						[LoadDate]
				,'staging.COBK, staging.COEJ'																[SourceTable]
--select				 [EP].[Client]																				  [Client]							
--						,[EP].[ControllingArea]																	  [ControllingArea]				
--						,[EP].[DocumentNumber]																	  [DocumentNumber]				
--						,[EP].[ObjectNumber]																		  [ObjectNumber]					
--						,[EP].[LedgerNumber]																		  [LedgerNumber]					
--						,[EP].[FunctionalArea]																	  [FunctionalArea]				
--						,[EP].[CompanyCode]																		  [CompanyCode]					
--						,case when [EP].[CompanyCode] = 'BC01' then 'BEL'								  
--							   when [EP].[CompanyCode] = 'GG01' then 'GGC'								  
--							   when [EP].[CompanyCode] = 'LP01' then 'LPN'								  
--							   when [EP].[CompanyCode] = 'EMC1' then 'MAT'								  
--								when [EP].[CompanyCode] = 'MF01' then 'MAF'								  
--						 else 'XXC' end																			  [BusinessUnitCode]			
--						,[EP].[CostCentre]																		  [CostCentre]					
--						,[EP].[CostElement]																		  [CostElement]					
--						,[EP].[Scenario]																			  [Scenario]						
--						,[EP].[ValueTypeCode]																	  [ValueTypeCode]				
--						,[EP].[TranDetVersion]																	  [TranDetVersion]				
--						,[EP].[BusinessTransaction]															  [BusinessTransaction]		
--						,[T].[ValueTypeReporting]																  [ValueTypeReporting]			
--						,[T].[MeasureTypeReporting]															  [MeasureTypeReporting]		
--						,[T].[ValueTypeDetailReporting]														  [ValueTypeDetailReporting] 
--						,[T].[StatisticsID]																		  [StatisticsID]					
--						,[K].[ValuationView] 																	  [ValuationView]				
--						,[EP].[DebitCredit]																		  [DebitCredit]					
--						,[EP].[DebitType]																			  [DebitType]						
--						,[EP].[Segment]																			  [Segment]						
--						,[EP].[Fund]																				  [Fund]							
--						,[EP].[Grant]																				  [Grant]							
--						,[EP].[BudgetPeriod]																		  [BudgetPeriod]					
--						,[BK].[PeriodBlock]																		  [PeriodBlock]					
--						,[EP].[UnitOfMeasure]																	  [UnitOfMeasure]				
--						,[EP].[GLAccount]																			  [GLAccount]						
--						,[EP].[FinancialYear]																	  [FinancialYear]				
--						,[EP].[FinancialPeriod]																	  [FinancialPeriod]				
--						,case when [BK].[DocumentMonthNo] = '01' then 'Jan'							  	
--							  when [BK].[DocumentMonthNo] = '02' then 'Feb'								  		
--							  when [BK].[DocumentMonthNo] = '03' then 'Mar'								  		
--							  when [BK].[DocumentMonthNo] = '04' then 'Apr'								  		
--							  when [BK].[DocumentMonthNo] = '05' then 'May'								  		
--							  when [BK].[DocumentMonthNo] = '06' then 'Jun'								  	
--							  when [BK].[DocumentMonthNo] = '07' then 'Jul'								  		
--							  when [BK].[DocumentMonthNo] = '08' then 'Aug'								  		
--							  when [BK].[DocumentMonthNo] = '09' then 'Sep'								  	
--							  when [BK].[DocumentMonthNo] = '10' then 'Oct'								  		
--							  when [BK].[DocumentMonthNo] = '11' then 'Nov'								  		
--							  else 'Dec' end																		  [DocumentMonthShort]					 	
--						,[BK].[DocumentYear]																		  [DocumentYear]								 
--						,[BK].[DocumentMonthNo]																	  [DocumentPeriod]		
--						,[BK].[DocumentDate]																		  [DocumentDate]			
--						,[BK].[ProcessingDate]																	  [ProcessingDate]		
--						,[BK].[SystemDate]																		  [SystemDate]				
--						,[EP].[Currency]																		 	  [Currency]				
--						,[EP].[Narration]																			  [Narration]				
--						,[EP].[TranDetTimestamp]																  [TranDetTimestamp]		
--						,[EP].[Amount]																				  [Amount]						
--						,0																			 					  [Quantity]		
--						,getdate()																					  [LoadDate]		
from					(select		[BK].[BLDAT] [DocumentDate], [BK].[BUDAT] [ProcessingDate], [BK].[CPUDT] [SystemDate], [BK].[BELNR] [DocumentNumber], 
										left([BK].[BLDAT],4) DocumentYear, cast((concat(left([BK].[BLDAT],4),substring([BK].[BLDAT],6,2))) as int) [PeriodBlock], [BK].[GJAHR] FinancialYear, 
										[BK].[VERSN] TranVersion, cast((substring([BK].[BLDAT],6,2)) as int) [DocumentMonthNo]
						 from       [staging].[COBK] (nolock) BK
						) [BK]
inner join			(select		Client, ControllingArea, DocumentNumber, ObjectNumber, LedgerNumber, FunctionalArea, ValueTypeCode, TranDetVersion, BusinessTransaction, 
						 				DebitCredit, DebitType, Segment, Fund, [Grant], BudgetPeriod, UnitOfMeasure, '' GLAccount, FinancialYear, replace(ActualTC,'WTG0','') FinancialPeriod, 
						 				Currency, Actual Amount, Narration, CostElement, TranDetTimestamp, CompanyCode, Scenario, CostCentreFromObjectNo, TranDetType, BUFromObjectNo, CostCentre
						 from			(select		MANDT Client, KOKRS ControllingArea, BELNR DocumentNumber, OBJNR ObjectNumber, LEDNR LedgerNumber, FKBER FunctionalArea, WRTTP ValueTypeCode, VERSN TranDetVersion, VRGNG BusinessTransaction, 
						 								BEKNZ DebitCredit, BELTP DebitType, SEGMENT Segment, GEBER Fund, GRANT_NBR [Grant], BUDGET_PD BudgetPeriod, MEINH UnitOfMeasure, '' GLAccount, GJAHR FinancialYear,
						 								TWAER Currency, SGTXT Narration, KSTAR CostElement, TIMESTMP TranDetTimestamp, 
						 								case	when substring(OBJNR, 7, 2) = 'GG' then 'GG01' 
						 										when substring(OBJNR, 7, 2) = 'LP' then 'LP01' 
						 										when substring(OBJNR, 7, 2) = 'BC' then 'BC01' 
						 										when substring(OBJNR, 7, 2) = 'EM' then 'EMC1' 
						 										when substring(OBJNR, 7, 2) = 'CM' then 'CM01' 
						 										when substring(OBJNR, 7, 2) = 'CB' then 'CB01' 
						 										when substring(OBJNR, 7, 2) = 'DN' then 'DN01' 
						 										when substring(OBJNR, 7, 2) = 'EC' then 'EC01' 
						 										when substring(OBJNR, 7, 2) = 'HL' then 'HL01' 
						 										when substring(OBJNR, 7, 2) = 'TS' then 'TS01' 
						 										else 'UN01' end  CompanyCode,
						 								case  when [EJ].[WRTTP] = '01' then 'Budget' 
						 										when [EJ].[WRTTP] = '04' then 'Actual' 
						 										else 'Forecast' end Scenario, 
						 								substring(OBJNR, 7, 10) CostCentreFromObjectNo, 
						 								left(OBJNR, 2) TranDetType, 
						 								substring(OBJNR, 7, 2) BUFromObjectNo, 
						 								substring(OBJNR, 7, 20) CostCentre, [WTG001], [WTG002], [WTG003], [WTG004], [WTG005], [WTG006], [WTG007], [WTG008], [WTG009], [WTG010], [WTG011], [WTG012]
						 				from			[staging].[COEJ] (nolock) [EJ]
						 				where			substring([EJ].[OBJNR],1,2)		=			'KS'
						 				  and			[EJ].[WRTTP]							in			('04', '01')) CP
						 				unpivot		( Actual for [ActualTC]				in			([WTG001] 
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
						 																						,[WTG012])) as CP
						) [EP]
   on					[BK].[DocumentNumber]						=			[EP].[DocumentNumber]
  and					[BK].[FinancialYear]							=			[EP].[FinancialYear]
  and					[BK].[TranVersion]							=			[EP].[TranDetVersion]
left outer join	[dim].[Company] (nolock) [Co]
   on					[EP].[CompanyCode]							=			[Co].[CompanyCode]
left outer join	[dim].[BusinessUnit] (nolock) [Bu]
   on					[Co].[BusinessUnit]							=			[Bu].[BusinessUnit]
left outer join	[dim].[Scenario] (nolock) [Sc]
   on					[EP].[Scenario]								=			[Sc].[Scenario]
left outer join	[dim].[Currency] (nolock) [Cu]
   on					[EP].[Currency]								=			[Cu].[CurrencyCode]
left outer join	[dim].[UnitOfMeasure] (nolock) [U]
   on					[EP].[UnitOfMeasure]							=			[U].[UnitOfMeasureCode]
left outer join	[dim].[CostCentre] (nolock) [CC]
   on					[EP].[CostCentre]								=			[CC].[CostCentre]
left outer join	[dim].[CostElement] (nolock) [CE]
   on					[EP].[CostElement]							=			[CE].[CostElement]
left outer join	[dim].[CostCentreElement] (nolock) [CCE]
   on					[CC].[CostCentreID]							=			[CCE].[CostCentreID]
  and					[CE].[CostElementID]							=			[CCE].[CostElementID]
left outer join	(select		isnull(VTYPE_BIW,'010') ValueTypeReporting, 
										isnull(MEASTYPE_BIW,'001000') MeasureTypeReporting, 
										isnull(VTDETAIL_BIW,'01') ValueTypeDetailReporting, 
										isnull(VTSTAT_BIW,'0') StatisticsID, 
										WRTTP_OLTP ValueTypeCode, 
										VRGNG_OLTP BusinessTransaction
						 from			[staging].[COSP_VTYPE] (nolock)) [T]
   on					[EP].[ValueTypeCode]							=			[T].[ValueTypeCode]
  and					[EP].[BusinessTransaction]					=			[T].[BusinessTransaction]
left outer join	(select		isnull([VALUTYP],'') [ValuationView], 
										[KOKRS] [ControllingArea], 
										[VERSN] [TranDetVersion]
					    from			[staging].[TKA09] (nolock)) [K]
   on					[EP].[ControllingArea]						=			[K].[ControllingArea]	
  and					[EP].[TranDetVersion]						=			[K].[TranDetVersion]	
where					[EP].[TranDetType]							=			'KS'
  and					[EP].[ValueTypeCode]							in			('04', '01')
  --and					[EP].[CompanyCode]							in			('GG01', 'BC01', 'EMC1', 'LP01', 'MF01')
  and					[EP].[CompanyCode]							in			('BC01', 'GG01', 'LP01', 'EMC1', 'CM01', 'CB01', 'DN01', 'EC01', 'HL01', 'TS01')





