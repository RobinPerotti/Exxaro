-- Select for Actual Detail Transactions	
-- ***************** Actual ****************
		insert into											 	[staging].[CostingRawData]
																   ([Client]
																   ,[ControllingArea]
																   ,[LedgerNumber]
																   ,[FunctionalArea]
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
																   ,[CompanyCode]
																   ,[CostCentreCode]
																   ,[CostElementCode]
																   ,[FinancialYear]
																   ,[FinancialPeriod]
																   ,[DocumentYear]
																   ,[DocumentPeriod]
																   ,[DocumentDate]
																   ,[ProcessingDate]
																   ,[SystemDate]
																   ,[GLAccount]
																   ,[DocumentNumber]
																   ,[ObjectNumber]
																   ,[Scenario]
																   ,[ScenarioDet]
																   ,[UnitOfMeasureCode]
																   ,[CurrencyCode]
																   ,[Amount]
																   ,[Quantity]
																   ,[Narration]
																   ,[Grouping]
																   ,[SourceTables]
																   ,[TranDetTimestamp]
																   ,[LoadDateTime])
		select													 [EP].[Client]													[Client]														 				
																	,[EP].[LedgerNumber]											[LedgerNumber]												 				
																	,[EP].[ContArea]												[ControllingArea]											 				
																	,[EP].[FunctionalArea]										[FunctionalArea]											 				
																	,[EP].[ValType]												[ValueTypeCode]															
																	,[EP].[Vsn]														[TranDetVersion]															
																	,[EP].[BusTran]												[BusinessTransaction]													
																	,[T].[ValueTypeReporting]									[ValueTypeReporting]														
																	,[T].[MeasureTypeReporting]								[MeasureTypeReporting]													
																	,[T].[ValueTypeDetailReporting]							[ValueTypeDetailReporting] 											
																	,[T].[StatisticsID]											[StatisticsID]																
																	,[K].[ValuationView] 										[ValuationView]															
																	,[EP].[DrCr]													[DebitCredit]																
																	,[EP].[DrType]													[DebitType]																	
																	,[EP].[Segment]												[Segment]																	
																	,[EP].[Fund]													[Fund]																		
																	,[EP].[Grant]													[Grant]																		
																	,[EP].[BudgetPeriod]											[BudgetPeriod]																
																	,[BK].[PeriodBlock]											[PeriodBlock]																
																	,[EP].[CompanyCode]											[CompanyCode]																
																	,[EP].[CostCentreCode]										[CostCentreCode]															
																	,[EP].[CostElementCode]										[CostElementCode]															
																	,[EP].[FinYear]												[FinancialYear]															
																	,[EP].[FinPeriod]												[FinancialPeriod]															
																	,year([BK].[DocDate])										[DocumentYear]																
																	,month([BK].[DocDate])										[DocumentPeriod]															
																	,[BK].[DocDate]												[DocumentDate]																
																	,[BK].[PostDate]												[PostingDate]																
																	,[BK].[SysDate]												[SystemDate]																
																	,[EP].[GLAccount]												[GLAccount]																	
																	,[EP].[DocNumber]												[DocumentNumber]															
																	,[EP].[ObjNumber]												[ObjectNumber]																
																	,[EP].[Scenario]												[Scenario]													 				
																	,[EP].[Scenario]												[ScenarioDet]												 				
																	,[EP].[UnitOfMeasureCode]									[UnitOfMeasureCode]														
																	,[EP].[CurrencyCode]											[CurrencyCode]																
																	,[EP].[Amount]													[Amount]																		
																	,[EP].[Quantity]												[Quantity]																	
																	,[EP].[Narration]												[Narration]																	
																	,'CoalMine'														[Grouping]
																	,'[staging].[COEP]'											[SourceTables]
																	,[COEPTimestamp]												[DetTimestamp]
																	,getdate()														[LoadDateTime]	
 /* COBK ----------------------- */	
		from					(
								select							[MANDT]															[Client],
																	[KOKRS]    														[ContArea],
																	[PERAB] 															[FromPeriod],
																	[PERBI]															[ToPeriod],
																	[STFLG]															[Reversal],
																	try_convert(date, [BK].[BUDAT])							[PostDate], 
																	try_convert(date, [BK].[CPUDT])							[SysDate], 
																	try_convert(date, [BK].[BLDAT])							[DocDate],
																	[BK].[BELNR]													[DocNumber],
																	left([BK].[BLDAT],4)											[DocYear],
																	cast(substring([BK].[BLDAT],6,2) as int)				[DocPeriod],
																	((cast(left([BK].[BLDAT],4) as int) * 100) 
																	+ cast(substring([BK].[BLDAT],6,2) as int))			[PeriodBlock],
																	[BK].[GJAHR]													[FinYear], 
																	case when substring([BK].[BUDAT],6,2) > 12 then 12
																	else cast(substring([BK].[BUDAT],6,2) as int) end	[FinPeriod],
																	[BK].[VERSN]													[Vsn], 
																	convert(decimal(28,0), [BK].[TIMESTMP])				[COBKTimeStamp]
								from								[staging].[COBK] (nolock) [BK]
								) [BK]
 /* COEP ----------------------- */		
		inner join						(
											select				[MANDT]															[Client], 
																	[KOKRS]															[ContArea], 
																	[BELNR]															[DocNumber], 
																	[OBJNR]															[ObjNumber], 
																	[LEDNR]															[LedgerNumber], 
																	[FKBER]															[FunctionalArea], 
																	[WRTTP]															[ValType], 
																	[VERSN]															[Vsn], 
																	[VRGNG]															[BusTran], 
				 													[BEKNZ]															[DrCr], 
																	[BELTP]															[DrType], 
																	[SEGMENT]														[Segment], 
																	[GEBER]															[Fund], 
																	[GRANT_NBR]														[Grant], 
																	[BUDGET_PD]														[BudgetPeriod], 
																	[MEINH]															[UnitOfMeasureCode], 
																	[GKONT]															[GLAccount], 
																	[GJAHR]															[FinYear], 
																	cast([PERIO] as int)											[FinPeriod], 
				 													[TWAER]															[CurrencyCode],
																	isnull([WTGBTR],0)											[Amount], 
																	isnull([MEGBTR],0)											[Quantity], 
																	[SGTXT]															[Narration], 
																	[BUKRS]  														[CompanyCode],
																	case when substring([OBJNR],7,2) = 'BC' then 'BC01'
																		  when substring([OBJNR],7,2) = 'GG' then 'GG01'
																		  when substring([OBJNR],7,2) = 'LP' then 'LP01'
																		  when substring([OBJNR],7,2) = 'EM' then 'EMC1'
																		  when substring([OBJNR],7,2) = 'CM' then 'CM01'
																		  when substring([OBJNR],7,2) = 'CB' then 'CB01'
																		  when substring([OBJNR],7,2) = 'DN' then 'DN01'
																		  when substring([OBJNR],7,2) = 'EC' then 'EC01'
																		  when substring([OBJNR],7,2) = 'HL' then 'HL01'
																		  when substring([OBJNR],7,2) = 'TS' then 'TS01'
																		  else 'UN01' end											[ObjCompanyCode], 
																	[KSTAR]															[CostElementCode], 
																	substring([OBJNR],7,10)										[CostCentreCode],
																	[TIMESTMP]														[COEPTimestamp], 
				 													case when [EP].[WRTTP] = '01' then 'Budget' 
																		  when [EP].[WRTTP] = '04' then 'Recon-Actual' 
																		  else 'Forecast' end									[Scenario], 
																	left([OBJNR], 2)												[TranType]
											from					[staging].[COEP] (nolock) [EP]
											where					substring([EP].[OBJNR],1,2)					=			'KS'
											  and					[EP].[WRTTP]										in			('04')
											  and					[EP].[BUKRS]										in			('BC01', 'GG01', 'LP01', 'EMC1', 'CM01', 
																																		 'CB01', 'DN01', 'EC01', 'HL01', 'TS01')
											) [EP]
		   on					[BK].[DocNumber]		=		[EP].[DocNumber]
		  and					[BK].[FinYear]			=		[EP].[FinYear]
		  and					[BK].[Vsn]				=		[EP].[Vsn]
 /* COSP_VTYPE ----------------------- */	
		left outer join				(
											select				isnull([VTYPE_BIW],'010')									[ValueTypeReporting], 
																	isnull([MEASTYPE_BIW],'001000')							[MeasureTypeReporting], 
																	isnull([VTDETAIL_BIW],'01')								[ValueTypeDetailReporting], 
																	isnull([VTSTAT_BIW],'0')									[StatisticsID], 
																	[WRTTP_OLTP]													[ValType], 
																	[VRGNG_OLTP]													[BusTran]
											from					[staging].[COSP_VTYPE] (nolock)
											) [T]
		   on					[EP].[ValType]			=	  	[T].[ValType]
		  and					[EP].[BusTran]			=		[T].[BusTran]
 /* TKA09 ----------------------- */	
		left outer join				(
											select				isnull([VALUTYP],'')											[ValuationView], 
																	[KOKRS]															[ControllingArea], 
																	[VERSN]															[Vsn]
											from					[staging].[TKA09] (nolock)
											) [K]
		   on					[EP].[ContArea]		=		[K].[ControllingArea]	
		  and					[EP].[Vsn]				=		[K].[Vsn]	

		where					[EP].[TranType]		=		'KS'
		  and					[EP].[ValType]			in		('04')
		  and					[EP].[CompanyCode]	in		('BC01', 'GG01', 'LP01', 'EMC1', 'CM01', 
																	 'CB01', 'DN01', 'EC01', 'HL01', 'TS01')

-----------------------------------------------------------------------------------------------------------------------------------
-- ***************** Budget ****************
		insert into											 	[staging].[CostingRawData]
																   ([Client]
																   ,[ControllingArea]
																   ,[LedgerNumber]
																   ,[FunctionalArea]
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
																   ,[CompanyCode]
																   ,[CostCentreCode]
																   ,[CostElementCode]
																   ,[FinancialYear]
																   ,[FinancialPeriod]
																   ,[DocumentYear]
																   ,[DocumentPeriod]
																   ,[DocumentDate]
																   ,[ProcessingDate]
																   ,[SystemDate]
																   ,[GLAccount]
																   ,[DocumentNumber]
																   ,[ObjectNumber]
																   ,[Scenario]
																   ,[ScenarioDet]
																   ,[UnitOfMeasureCode]
																   ,[CurrencyCode]
																   ,[Amount]
																   ,[Quantity]
																   ,[Narration]
																   ,[Grouping]
																   ,[SourceTables]
																   ,[TranDetTimestamp]
																   ,[LoadDateTime])
		select													 [EP].[Client]													[Client]														 				
																	,[EP].[LedgerNumber]											[LedgerNumber]												 				
																	,[EP].[ContArea]												[ControllingArea]											 				
																	,[EP].[FunctionalArea]										[FunctionalArea]											 				
																	,[EP].[ValType]												[ValueTypeCode]															
																	,[EP].[Vsn]														[TranDetVersion]															
																	,[EP].[BusTran]												[BusinessTransaction]													
																	,[T].[ValueTypeReporting]									[ValueTypeReporting]														
																	,[T].[MeasureTypeReporting]								[MeasureTypeReporting]													
																	,[T].[ValueTypeDetailReporting]							[ValueTypeDetailReporting] 											
																	,[T].[StatisticsID]											[StatisticsID]																
																	,[K].[ValuationView] 										[ValuationView]															
																	,[EP].[DrCr]													[DebitCredit]																
																	,[EP].[DrType]													[DebitType]																	
																	,[EP].[Segment]												[Segment]																	
																	,[EP].[Fund]													[Fund]																		
																	,[EP].[Grant]													[Grant]																		
																	,[EP].[BudgetPeriod]											[BudgetPeriod]																
																	,[BK].[PeriodBlock]											[PeriodBlock]																
																	,[EP].[CompanyCode]											[CompanyCode]																
																	,[EP].[CostCentreCode]										[CostCentreCode]															
																	,[EP].[CostElementCode]										[CostElementCode]															
																	,[EP].[FinYear]												[FinancialYear]															
																	,[EP].[FinPeriod]												[FinancialPeriod]															
																	,year([BK].[DocDate])										[DocumentYear]																
																	,month([BK].[DocDate])										[DocumentPeriod]															
																	,[BK].[DocDate]												[DocumentDate]																
																	,[BK].[PostDate]												[PostingDate]																
																	,[BK].[SysDate]												[SystemDate]																
																	,[EP].[GLAccount]												[GLAccount]																	
																	,[EP].[DocNumber]												[DocumentNumber]															
																	,[EP].[ObjNumber]												[ObjectNumber]																
																	,[EP].[Scenario]												[Scenario]													 				
																	,[EP].[Scenario]												[ScenarioDet]												 				
																	,[EP].[UnitOfMeasureCode]									[UnitOfMeasureCode]														
																	,[EP].[CurrencyCode]											[CurrencyCode]																
																	,[EP].[Amount]													[Amount]																		
																	,[EP].[Quantity]												[Quantity]																	
																	,[EP].[Narration]												[Narration]																	
																	,'CoalMine'														[Grouping]
																	,'[staging].[COBK], [staging].[COEJ]'					[SourceTables]
																	,[COEPTimestamp]												[DetTimestamp]
																	,getdate()														[LoadDateTime]	
 /* COBK ----------------------- */	
		from					(
								select							[MANDT]															[Client],
																	[KOKRS]    														[ContArea],
																	[PERAB] 															[FromPeriod],
																	[PERBI]															[ToPeriod],
																	[STFLG]															[Reversal],
																	try_convert(date, [BK].[BUDAT])							[PostDate], 
																	try_convert(date, [BK].[CPUDT])							[SysDate], 
																	try_convert(date, [BK].[BLDAT])							[DocDate],
																	[BK].[BELNR]													[DocNumber],
																	left([BK].[BLDAT],4)											[DocYear],
																	cast(substring([BK].[BLDAT],6,2) as int)				[DocPeriod],
																	((cast(left([BK].[BLDAT],4) as int) * 100) 
																	+ cast(substring([BK].[BLDAT],6,2) as int))			[PeriodBlock],
																	[BK].[GJAHR]													[FinYear], 
																	case when substring([BK].[BUDAT],6,2) > 12 then 12
																	else cast(substring([BK].[BUDAT],6,2) as int) end	[FinPeriod],
																	[BK].[VERSN]													[Vsn], 
																	convert(decimal(28,0), [BK].[TIMESTMP])				[COBKTimeStamp]
								from								[staging].[COBK] (nolock) [BK]
								) [BK]
 /* COEP ----------------------- */		
		inner join						(
											select				[MANDT]															[Client], 
																	[KOKRS]															[ContArea], 
																	[BELNR]															[DocNumber], 
																	[OBJNR]															[ObjNumber], 
																	[LEDNR]															[LedgerNumber], 
																	[FKBER]															[FunctionalArea], 
																	[WRTTP]															[ValType], 
																	[VERSN]															[Vsn], 
																	[VRGNG]															[BusTran], 
				 													[BEKNZ]															[DrCr], 
																	[BELTP]															[DrType], 
																	[SEGMENT]														[Segment], 
																	[GEBER]															[Fund], 
																	[GRANT_NBR]														[Grant], 
																	[BUDGET_PD]														[BudgetPeriod], 
																	[MEINH]															[UnitOfMeasureCode], 
																	[GKONT]															[GLAccount], 
																	[GJAHR]															[FinYear], 
																	cast([PERIO] as int)											[FinPeriod], 
				 													[TWAER]															[CurrencyCode],
																	isnull([WTGBTR],0)											[Amount], 
																	isnull([MEGBTR],0)											[Quantity], 
																	[SGTXT]															[Narration], 
																	[BUKRS]  														[CompanyCode],
																	case when substring([OBJNR],7,2) = 'BC' then 'BC01'
																		  when substring([OBJNR],7,2) = 'GG' then 'GG01'
																		  when substring([OBJNR],7,2) = 'LP' then 'LP01'
																		  when substring([OBJNR],7,2) = 'EM' then 'EMC1'
																		  when substring([OBJNR],7,2) = 'CM' then 'CM01'
																		  when substring([OBJNR],7,2) = 'CB' then 'CB01'
																		  when substring([OBJNR],7,2) = 'DN' then 'DN01'
																		  when substring([OBJNR],7,2) = 'EC' then 'EC01'
																		  when substring([OBJNR],7,2) = 'HL' then 'HL01'
																		  when substring([OBJNR],7,2) = 'TS' then 'TS01'
																		  else 'UN01' end											[ObjCompanyCode], 
																	[KSTAR]															[CostElementCode], 
																	substring([OBJNR],7,10)										[CostCentreCode],
																	[TIMESTMP]														[COEPTimestamp], 
				 													case when [EP].[WRTTP] = '01' then 'Budget' 
																		  when [EP].[WRTTP] = '04' then 'Recon-Actual' 
																		  else 'Forecast' end									[Scenario], 
																	left([OBJNR], 2)												[TranType]
											from					[staging].[COEP] (nolock) [EP]
											where					substring([EP].[OBJNR],1,2)					=			'KS'
											  and					[EP].[WRTTP]										in			('01')
											  and					[EP].[BUKRS]										in			('BC01', 'GG01', 'LP01', 'EMC1', 'CM01', 
																																		 'CB01', 'DN01', 'EC01', 'HL01', 'TS01')
											) [EP]
		   on					[BK].[DocNumber]		=		[EP].[DocNumber]
		  and					[BK].[FinYear]			=		[EP].[FinYear]
		  and					[BK].[Vsn]				=		[EP].[Vsn]
 /* COSP_VTYPE ----------------------- */	
		left outer join				(
											select				isnull([VTYPE_BIW],'010')									[ValueTypeReporting], 
																	isnull([MEASTYPE_BIW],'001000')							[MeasureTypeReporting], 
																	isnull([VTDETAIL_BIW],'01')								[ValueTypeDetailReporting], 
																	isnull([VTSTAT_BIW],'0')									[StatisticsID], 
																	[WRTTP_OLTP]													[ValType], 
																	[VRGNG_OLTP]													[BusTran]
											from					[staging].[COSP_VTYPE] (nolock)
											) [T]
		   on					[EP].[ValType]			=	  	[T].[ValType]
		  and					[EP].[BusTran]			=		[T].[BusTran]
 /* TKA09 ----------------------- */	
		left outer join				(
											select				isnull([VALUTYP],'')											[ValuationView], 
																	[KOKRS]															[ControllingArea], 
																	[VERSN]															[Vsn]
											from					[staging].[TKA09] (nolock)
											) [K]
		   on					[EP].[ContArea]		=		[K].[ControllingArea]	
		  and					[EP].[Vsn]				=		[K].[Vsn]	

		where					[EP].[TranType]		=		'KS'
		  and					[EP].[ValType]			in		('01')
		  and					[EP].[CompanyCode]	in		('BC01', 'GG01', 'LP01', 'EMC1', 'CM01', 
																	 'CB01', 'DN01', 'EC01', 'HL01', 'TS01')

----------------------------------------------------------------------------------------------------------------------------

		select													 [EP].[Client]													[Client]														 				
																	,[EP].[LedgerNumber]											[LedgerNumber]												 				
																	,[EP].[ContArea]												[ControllingArea]											 				
																	,[EP].[FunctionalArea]										[FunctionalArea]											 				
																	,[EP].[ValType]												[ValueTypeCode]															
																	,[EP].[Vsn]														[TranDetVersion]															
																	,[EP].[BusTran]												[BusinessTransaction]													
																	,[T].[ValueTypeReporting]									[ValueTypeReporting]														
																	,[T].[MeasureTypeReporting]								[MeasureTypeReporting]													
																	,[T].[ValueTypeDetailReporting]							[ValueTypeDetailReporting] 											
																	,[T].[StatisticsID]											[StatisticsID]																
																	,[K].[ValuationView] 										[ValuationView]															
																	,[EP].[DrCr]													[DebitCredit]																
																	,[EP].[DrType]													[DebitType]																	
																	,[EP].[Segment]												[Segment]																	
																	,[EP].[Fund]													[Fund]																		
																	,[EP].[Grant]													[Grant]																		
																	,[EP].[BudgetPeriod]											[BudgetPeriod]																
																	,[BK].[PeriodBlock]											[PeriodBlock]																
																	,[EP].[CompanyCode]											[CompanyCode]																
																	,[EP].[CostCentreCode]										[CostCentreCode]															
																	,[EP].[CostElementCode]										[CostElementCode]															
																	,[EP].[FinYear]												[FinancialYear]															
																	,[EP].[FinPeriod]												[FinancialPeriod]															
																	,year([BK].[DocDate])										[DocumentYear]																
																	,month([BK].[DocDate])										[DocumentPeriod]															
																	,[BK].[DocDate]												[DocumentDate]																
																	,[BK].[PostDate]												[PostingDate]																
																	,[BK].[SysDate]												[SystemDate]																
																	,[EP].[GLAccount]												[GLAccount]																	
																	,[EP].[DocNumber]												[DocumentNumber]															
																	,[EP].[ObjNumber]												[ObjectNumber]																
																	,[EP].[Scenario]												[Scenario]													 				
																	,[EP].[Scenario]												[ScenarioDet]												 				
																	,[EP].[UnitOfMeasureCode]									[UnitOfMeasureCode]														
																	,[EP].[CurrencyCode]											[CurrencyCode]																
																	,[EP].[Amount]													[Amount]																		
																	,[EP].[Quantity]												[Quantity]																	
																	,[EP].[Narration]												[Narration]																	
																	,'CoalMine'														[Grouping]
																	,'[staging].[COBK], [staging].[COEJ]'					[SourceTables]
																	,[COEPTimestamp]												[DetTimestamp]
																	,getdate()														[LoadDateTime]	

/* COBK ----------------------- */	
		from					(
								select							[MANDT]															[Client],
																	[KOKRS]    														[ContArea],
																	[PERAB] 															[FromPeriod],
																	[PERBI]															[ToPeriod],
																	[STFLG]															[Reversal],
																	try_convert(date, [BK].[BUDAT])							[PostDate], 
																	try_convert(date, [BK].[CPUDT])							[SysDate], 
																	try_convert(date, [BK].[BLDAT])							[DocDate],
																	[BK].[BELNR]													[DocNumber],
																	left([BK].[BLDAT],4)											[DocYear],
																	cast(substring([BK].[BLDAT],6,2) as int)				[DocPeriod],
																	((cast(left([BK].[BLDAT],4) as int) * 100) 
																	+ cast(substring([BK].[BLDAT],6,2) as int))			[PeriodBlock],
																	[BK].[GJAHR]													[FinYear], 
																	case when substring([BK].[BUDAT],6,2) > 12 then 12
																	else cast(substring([BK].[BUDAT],6,2) as int) end	[FinPeriod],
																	[BK].[VERSN]													[Vsn], 
																	convert(decimal(28,0), [BK].[TIMESTMP])				[COBKTimeStamp]
								from								[staging].[COBK] (nolock) [BK]
								) [BK]
 /* COEP ----------------------- */		
		inner join						(
											select				[MANDT]															[Client], 
																	[KOKRS]															[ContArea], 
																	[BELNR]															[DocNumber], 
																	[OBJNR]															[ObjNumber], 
																	[LEDNR]															[LedgerNumber], 
																	[FKBER]															[FunctionalArea], 
																	[WRTTP]															[ValType], 
																	[VERSN]															[Vsn], 
																	[VRGNG]															[BusTran], 
				 													[BEKNZ]															[DrCr], 
																	[BELTP]															[DrType], 
																	[SEGMENT]														[Segment], 
																	[GEBER]															[Fund], 
																	[GRANT_NBR]														[Grant], 
																	[BUDGET_PD]														[BudgetPeriod], 
																	[MEINH]															[UnitOfMeasureCode], 
																	[GKONT]															[GLAccount], 
																	[GJAHR]															[FinYear], 
																	cast([PERIO] as int)											[FinPeriod], 
				 													[TWAER]															[CurrencyCode],
																	isnull([WTGBTR],0)											[Amount], 
																	isnull([MEGBTR],0)											[Quantity], 
																	[SGTXT]															[Narration], 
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








																	[BUKRS]  														[CompanyCode],
																	case when substring([OBJNR],7,2) = 'BC' then 'BC01'
																		  when substring([OBJNR],7,2) = 'GG' then 'GG01'
																		  when substring([OBJNR],7,2) = 'LP' then 'LP01'
																		  when substring([OBJNR],7,2) = 'EM' then 'EMC1'
																		  when substring([OBJNR],7,2) = 'CM' then 'CM01'
																		  when substring([OBJNR],7,2) = 'CB' then 'CB01'
																		  when substring([OBJNR],7,2) = 'DN' then 'DN01'
																		  when substring([OBJNR],7,2) = 'EC' then 'EC01'
																		  when substring([OBJNR],7,2) = 'HL' then 'HL01'
																		  when substring([OBJNR],7,2) = 'TS' then 'TS01'
																		  else 'UN01' end											[ObjCompanyCode], 
																	[KSTAR]															[CostElementCode], 
																	substring([OBJNR],7,10)										[CostCentreCode],
																	[TIMESTMP]														[COEPTimestamp], 
				 													case when [EP].[WRTTP] = '01' then 'Budget' 
																		  when [EP].[WRTTP] = '04' then 'Recon-Actual' 
																		  else 'Forecast' end									[Scenario], 
																	left([OBJNR], 2)												[TranType]
											from					[staging].[COEJ] (nolock) [EP]
											where					substring([EP].[OBJNR],1,2)					=			'KS'
											  and					[EP].[WRTTP]										in			('01')
											  and					[EP].[BUKRS]										in			('BC01', 'GG01', 'LP01', 'EMC1', 'CM01', 
																																		 'CB01', 'DN01', 'EC01', 'HL01', 'TS01')
											) [EP]


inner join			(select		Client, ControllingArea, DocumentNumber, ObjectNumber, LedgerNumber, FunctionalArea, ValueTypeCode, TranDetVersion, BusinessTransaction, 
						 				DebitCredit, DebitType, Segment, Fund, [Grant], BudgetPeriod, UnitOfMeasure, '' GLAccount, FinancialYear, replace(ActualTC,'WTG0','') FinancialPeriod, 
						 				Currency, Actual Amount, Narration, CostElement, TranDetTimestamp, CompanyCode, Scenario, CostCentreFromObjectNo, TranDetType, BUFromObjectNo, CostCentre
						 from			(select		MANDT Client, KOKRS ControllingArea, BELNR DocumentNumber, OBJNR ObjectNumber, LEDNR LedgerNumber, FKBER FunctionalArea, WRTTP ValueTypeCode, VERSN TranDetVersion, VRGNG BusinessTransaction, 
						 								BEKNZ DebitCredit, BELTP DebitType, SEGMENT Segment, GEBER Fund, GRANT_NBR [Grant], BUDGET_PD BudgetPeriod, MEINH UnitOfMeasure, '' GLAccount, GJAHR FinancialYear,
						 								TWAER Currency, SGTXT Narration, KSTAR CostElement, TIMESTMP TranDetTimestamp, 
\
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
  and					[EP].[CompanyCode]							in			('BC01', 'GG01', 'LP01', 'EMC1', 'CM01', 'CB01', 'DN01', 'EC01', 'HL01', 'TS01')
) as Cost
where FinancialYear = 2025



