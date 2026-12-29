drop table #CostData

select *
into #CostData
from 
(SELECT [LEDNR] Ledger, [BELNR], MANDT Client, KOKRS ControllingArea, GJAHR FinancialYear, VERSN TranDetVersion, VRGNG [BusinessTransaction]
      ,[OBJNR] ObjectNumber
      ,[GJAHR] [Year]
      ,[WRTTP] [ValueType]
      ,[VERSN] [Version]
      ,[KSTAR] [CostElement]
     -- ,[HRKFT] 
      ,[VRGNG] [BusTran]
	  	  ,(  select VTYPE_BIW from staging.COSP_VTYPE 
	  WHERE WRTTP_OLTP = CS.WRTTP
	  AND VRGNG_OLTP= CS.VRGNG ) as ValueTypeReporting
	  ,(  select MEASTYPE_BIW from staging.COSP_VTYPE 
	  WHERE WRTTP_OLTP = CS.WRTTP
	  AND VRGNG_OLTP= CS.VRGNG ) as MeasureTypeReporting
	  ,(  select VTDETAIL_BIW from staging.COSP_VTYPE 
	  WHERE WRTTP_OLTP = CS.WRTTP
	  AND VRGNG_OLTP= CS.VRGNG ) as ValueTypeDetailReporting
	  ,(  select VTSTAT_BIW from staging.COSP_VTYPE 
	  WHERE WRTTP_OLTP = CS.WRTTP
	  AND VRGNG_OLTP= CS.VRGNG ) as StatistisID
	  ,( Select VALUTYP from staging.TKA09 
	  WHERE KOKRS =  SUBSTRING(CS.OBJNR,3,4)
	  AND VERSN = CS.VERSN ) as ValuatioNView      -- select  * from tka09
      --,[VBUND]
      --,[PARGB]
      ,[BEKNZ] DebitCredit
      ,[TWAER] Currency
      ,[PERBL] PeriodBlock
      ,[MEINH] UnitOfMeasure
	  ,ActualTC
      , REPLACE(ActualTC,'WTG0','') as [Month]
	   , Actual as [Value]
	  , [Type] = 'Actual'
      ,[BELTP] DebitType
      ,[TIMESTMP]
      ,case when substring([OBJNR],7,2) = 'BC' then 'BC01'
            when substring([OBJNR],7,2) = 'GG' then 'GG01'
            when substring([OBJNR],7,2) = 'LP' then 'LP01'
            when substring([OBJNR],7,2) = 'EM' then 'EMC1'
            when substring([OBJNR],7,2) = 'CM' then 'CM01'
            when substring([OBJNR],7,2) = 'CB' then 'CB01'
            when substring([OBJNR],7,2) = 'DN' then 'DN01'
            when substring([OBJNR],7,2) = 'EC' then 'EC01'
            when substring([OBJNR],7,2) = 'HL' then 'HL01'
            when substring([OBJNR],7,2) = 'TS' then 'TS01'
            else null end  CompanyCode
      ,[FKBER] FunctionalArea
      ,[SEGMENT] Segment
      ,[GEBER] Fund
      ,[GRANT_NBR] [Grant]
      ,[BUDGET_PD] [BudgetPeriod]
	  ,SGTXT Narration
      ,getdate() LoadDate
  FROM ( SELECT * FROM [staging].[COEJ] 
  where SUBSTRING(OBJNR, 1, 2) = 'KS'
  AND
    GJAHR = 2026
  AND WRTTP = '04'
  AND VERSN = '000'
  AND substring([OBJNR],7,2) in ('BC', 'GG', 'LP', 'EM', 'CM', 'CB', 'DN', 'EC', 'HL', 'TS')
  --AND objnr = 'KSIM01BC7283'
  ) CS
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
      ,[WTG012]  ) ) AS CS

union all 

SELECT [LEDNR] Ledger, [BELNR], MANDT Client, KOKRS ControllingArea, GJAHR FinancialYear, VERSN TranDetVersion, VRGNG [BusinessTransaction]
      ,[OBJNR] ObjectNumber
      ,[GJAHR] [Year]
      ,[WRTTP] [ValueType]
      ,[VERSN] [Version]
      ,[KSTAR] [CostElement]
     -- ,[HRKFT] 
      ,[VRGNG] [BusTran]
	  	  ,(  select VTYPE_BIW from staging.COSP_VTYPE 
	  WHERE WRTTP_OLTP = CP.WRTTP
	  AND VRGNG_OLTP= CP.VRGNG ) as ValueTypeReporting
	  ,(  select MEASTYPE_BIW from staging.COSP_VTYPE 
	  WHERE WRTTP_OLTP = CP.WRTTP
	  AND VRGNG_OLTP= CP.VRGNG ) as MeasureTypeReporting
	  ,(  select VTDETAIL_BIW from staging.COSP_VTYPE 
	  WHERE WRTTP_OLTP = CP.WRTTP
	  AND VRGNG_OLTP= CP.VRGNG ) as ValueTypeDetailReporting
	  ,(  select VTSTAT_BIW from staging.COSP_VTYPE 
	  WHERE WRTTP_OLTP = CP.WRTTP
	  AND VRGNG_OLTP= CP.VRGNG ) as StatistisID
	  ,( Select VALUTYP from staging.TKA09 
	  WHERE KOKRS = SUBSTRING(CP.OBJNR,3,4) 
	  AND VERSN = CP.VERSN ) as ValuatioNView
      --,[VBUND]
      --,[PARGB]
      ,[BEKNZ] DebitCredit
      ,[TWAER] Currency
      ,[PERBL] PeriodBlock
      ,[MEINH] UnitOfMeasure
	  ,ActualTC
      , REPLACE(ActualTC,'WTG0','') as [Month]
	  , Actual as [Value]
	  , [Type] = 'Budget'
      ,[BELTP] DebitType
      ,[TIMESTMP]
      ,case when substring([OBJNR],7,2) = 'BC' then 'BC01'
            when substring([OBJNR],7,2) = 'GG' then 'GG01'
            when substring([OBJNR],7,2) = 'LP' then 'LP01'
            when substring([OBJNR],7,2) = 'EM' then 'EMC1'
            when substring([OBJNR],7,2) = 'CM' then 'CM01'
            when substring([OBJNR],7,2) = 'CB' then 'CB01'
            when substring([OBJNR],7,2) = 'DN' then 'DN01'
            when substring([OBJNR],7,2) = 'EC' then 'EC01'
            when substring([OBJNR],7,2) = 'HL' then 'HL01'
            when substring([OBJNR],7,2) = 'TS' then 'TS01'
            else null end  CompanyCode
      ,[FKBER] FunctionalArea
      ,[SEGMENT] Segment
      ,[GEBER] Fund
      ,[GRANT_NBR] [Grant]
      ,[BUDGET_PD] [BudgetPeriod]
	  ,SGTXT Narration
      ,getdate() LoadDate
  FROM ( SELECT * FROM [staging].[COEJ] 
  where SUBSTRING(OBJNR, 1, 2) = 'KS'
  AND
    GJAHR = 2026
  AND WRTTP = '01'
  AND VERSN = '000'
  AND substring([OBJNR],7,2) in ('BC', 'GG', 'LP', 'EM', 'CM', 'CB', 'DN', 'EC', 'HL', 'TS')
  --AND objnr = 'KSIM01BC7283'
  ) CP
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
      ,[WTG012]  ) ) AS CP) as CostData


      --select distinct substring([OBJNR],7,2) from staging.COEJ where OBJNR like 'KS%'
      --and substring([OBJNR],7,2) in ('BC', 'GG', 'LP', 'EM', 'CM', 'CB', 'DN', 'EC', 'HL', 'TS')
      --('BC01', 'GG01', 'LP01', 'EMC1', 'CM01', 'CB01', 'DN01', 'EC01', 'HL01', 'TS01')


select top 100 *
from #CostData
where [Month] in ('06','07','08','09')
and CompanyCode in ('BC01','GG01','EMC1','LP01')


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
				,[EP].[ValueType]										[ValueTypeCode]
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
				,'261006B'												[Fund]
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
from			(select      [BK].[BLDAT] [DocumentDate], [BK].[BUDAT] [ProcessingDate], [BK].[CPUDT] [SystemDate], substring([BK].[BLDAT],6,2) DocumentMonthNo, [BK].[BELNR] [DocumentNumber], 
							 left([BK].[BLDAT],4) DocumentYear, cast((concat(left([BK].[BLDAT],4),substring([BK].[BLDAT],6,2))) as int) [PeriodBlock], [BK].[GJAHR] FinancialYear, 
							 [BK].[VERSN] TranVersion, cast((substring([BK].[BLDAT],6,2)) as int) [FinancialMonthNo]
				 from        [staging].[COBK] BK) [BK]
inner join		(select      [Month], Client, ControllingArea, BELNR DocumentNumber, ObjectNumber, Ledger LedgerNumber, FunctionalArea, ValueType, TranDetVersion, BusinessTransaction, 
				 			 DebitCredit, DebitType, Segment, Fund, [Grant], BudgetPeriod, UnitOfMeasure, '' GLAccount, FinancialYear, 
				 			 Currency, [Value] Amount, Narration, CostElement, TIMESTMP TranDetTimestamp, CompanyCode,
				 			 'Budget' Scenario, substring(ObjectNumber, 7, 10) CostCentreFromObjectNo, left(ObjectNumber, 2) TranDetType, 
				 			 left(CompanyCode,2) BUFromObjectNo, substring(ObjectNumber, 7, 10) CostCentre
				 from		 #CostData [EP]
				   where		 [EP].CompanyCode				in			('BC01', 'GG01', 'LP01', 'EMC1')) [EP]  --, 'CM01', 'CB01', 'DN01', 'EC01', 'HL01', 'TS01'
   on			[BK].[DocumentNumber]						=			[EP].[DocumentNumber]
  and			[BK].[FinancialYear]						=			[EP].[FinancialYear]
  --and			[BK].[TranVersion]							=			[EP].[TranDetVersion]
left outer join (select		isnull(VTYPE_BIW,'010') ValueTypeReporting, isnull(MEASTYPE_BIW,'001000') MeasureTypeReporting, isnull(VTDETAIL_BIW,'01') ValueTypeDetailReporting, 
							isnull(VTSTAT_BIW,'0') StatisticsID, WRTTP_OLTP ValueTypeCode, VRGNG_OLTP BusinessTransaction
				 from		[staging].[COSP_VTYPE]) [T]
   on			[EP].[ValueType]						=			[T].[ValueTypeCode]
  and			[EP].[BusinessTransaction]					=			[T].[BusinessTransaction]
left outer join (select		isnull([VALUTYP],'') [ValuationView], [KOKRS] [ControllingArea], [VERSN] [TranDetVersion]
				 from		[staging].[TKA09]) [K]
   on			[EP].[ControllingArea]						=			[K].[ControllingArea]	
  and			[EP].[TranDetVersion]						=			[K].[TranDetVersion]	
where			[EP].[TranDetType]							=			'KS'
  and			[EP].[ValueType]						in			('04', '01')
  and			[EP].[CompanyCode]							in			('BC01', 'GG01', 'LP01', 'EMC1')   --, 'CM01', 'CB01', 'DN01', 'EC01', 'HL01', 'TS01'
  and			[EP].[FinancialYear]						in			(2026)
  and			[Month] in ('06','07','08','09')





insert into [staging].[CostTransactionHeirarchy](
			[CostTransactionDetailID]		
			,[Client]						
			,[ControllingArea]				
			,[DocumentNumber]				
			,[ObjectNumber]					
			,[GLAccount]						
			,[FinancialYear]					
			,[FinancialPeriod]				
			,[CompanyCode]					
			,[CostCentre]					
			,[CostCentreDescription]			
			,[CC_Level1]						
			,[CC_Level1_Description]			
			,[CC_Level2]						
			,[CC_Level2_Description]			
			,[CC_Level3]						
			,[CC_Level3_Description]			
			,[CC_Level4]						
			,[CC_Level4_Description]			
			,[CC_Level5]						
			,[CC_Level5_Description]			
			,[CC_Level6]						
			,[CC_Level6_Description]			
			,[CC_Level7]						
			,[CC_Level7_Description]			
			,[CC_Level8]						
			,[CC_Level8_Description]			
			,[CC_Level9]						
			,[CC_Level9_Description]			
			,[CC_Level10]					
			,[CC_Level10_Description]		
			,[CC_Level11]					
			,[CC_Level11_Description]		
			,[CostElement]					
			,[CostElementDescription]		
			,[CE_Level1]						
			,[CE_Level1_Description]			
			,[CE_Level2]						
			,[CE_Level2_Description]			
			,[CE_Level3]						
			,[CE_Level3_Description]			
			,[CE_Level4]						
			,[CE_Level4_Description]			
			,[CE_Level5]						
			,[CE_Level5_Description]			
			,[CE_Level6]						
			,[CE_Level6_Description]			
			,[CE_Level7]						
			,[CE_Level7_Description]			
			,[CE_Level8]						
			,[CE_Level8_Description]			
			,[CE_Level9]						
			,[CE_Level9_Description]			
			,[CE_Level10]					
			,[CE_Level10_Description]		
			,[CE_Level11]					
			,[CE_Level11_Description]		
			,[TranDetTimestamp]				
			,[LoadDate])
select		D.[CostTransactionDetailID]		
			,D.[Client]						
			,D.[ControllingArea]				
			,D.[DocumentNumber]				
			,D.[ObjectNumber]					
			,D.[GLAccount]						
			,D.[FinancialYear]					
			,D.[FinancialPeriod]				
			,D.[CompanyCode]					
			,D.[CostCentre]					
			,CC.[CostCentreName]			
			,CC.[CC_Level1]						
			,CC.[CC_Level1_Name]			
			,CC.[CC_Level2]			
			,CC.[CC_Level2_Name]			
			,CC.[CC_Level3]			
			,CC.[CC_Level3_Name]			
			,CC.[CC_Level4]			
			,CC.[CC_Level4_Name]			
			,CC.[CC_Level5]			
			,CC.[CC_Level5_Name]			
			,CC.[CC_Level6]			
			,CC.[CC_Level6_Name]			
			,CC.[CC_Level7]			
			,CC.[CC_Level7_Name]			
			,CC.[CC_Level8]			
			,CC.[CC_Level8_Name]			
			,CC.[CC_Level9]			
			,CC.[CC_Level9_Name]			
			,CC.[CC_Level10]					
			,CC.[CC_Level10_Name]		
			,CC.[CC_Level11]					
			,CC.[CC_Level11_Name]		
			,D.[CostElement]					
			,CE.[CostElementName]		
			,CE.[CE_Level1]						
			,CE.[CE_Level1_Name]			
			,CE.[CE_Level2]			
			,CE.[CE_Level2_Name]			
			,CE.[CE_Level3]			
			,CE.[CE_Level3_Name]			
			,CE.[CE_Level4]			
			,CE.[CE_Level4_Name]			
			,CE.[CE_Level5]			
			,CE.[CE_Level5_Name]			
			,CE.[CE_Level6]			
			,CE.[CE_Level6_Name]			
			,CE.[CE_Level7]			
			,CE.[CE_Level7_Name]			
			,CE.[CE_Level8]			
			,CE.[CE_Level8_Name]			
			,CE.[CE_Level9]						
			,CE.[CE_Level9_Name]			
			,CE.[CE_Level10]					
			,CE.[CE_Level10_Name]		
			,CE.[CE_Level11]					
			,CE.[CE_Level11_Name]		
			,D.[TranDetTimestamp]				
			,D.[LoadDate]
from [staging].[CostTransactionDetail] D
left outer join dim.CostCentre CC
	on	D.CostCentre = CC.CostCentre
left outer join dim.CostElement CE
	on	D.CostElement = CE.CostElement
where [FUnd] = '261006B'


select distinct CostCentre, CostElement
into #CCCE
from staging.CostTransactionHeirarchy

insert into dim.CostCentreElement
(CostCentreID,  CostElementID)
select distinct CC.CostCentreID, CE.CostElementID
from #CCCE C
left outer join dim.CostCentre CC
on C.CostCentre = CC.CostCentre
left outer join  dim.CostElement CE
on C.CostElement = CE.CostElement
left outer join dim.CostCentreElement CCE
on CE.CostElementID = CCE.CostElementID
and CC.CostCentreID = CCE.CostCentreID
where CCE.CC_CE_ID is null
and CC.CostCentreID is not null

select distinct CostElement
into #CE
from #CCCE

select C.CostCentre
from #CC C
left outer join dim.CostCentre x
on C.CostCentre = x.CostCentre
where C.CostCentre is null

select E.CostElement
from #CE E
left outer join dim.CostElement z
on E.CostElement = z.CostElement
where z.CostElement is null


select * from staging.CostTransactionHeirarchy where CostTransactionDetailID in (
4818241
,4818242
,4818243
,4818244
,4818245
,4818246
,4818247
,4818248
,4818249
,4818250
,4818251
,4818252
,4818253
,4818254
,4818255
,4818256
,4818257
,4818258
,4818259
,4818260
,4818309
,4818310
,4818311
,4818312
,4818313
,4818314
,4818315
,4818316
,4818317
,4818318
,4818319
,4818320
,4818321
,4818322
,4818323
,4818324
,4818325
,4818326
,4818327
,4818328
,4825533
,4825534
,4825535
,4825536
,4825537
,4825538
,4825539
,4825540
,4825541
,4825542
,4825543
,4825544)