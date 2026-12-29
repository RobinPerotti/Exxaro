
--Truncate table ecc.RD_ActualBudgetCostsStg;
--Truncate table ecc.RD_ActualBudgetCosts;


--truncate table [staging].[ActualBudgetCosts]
--truncate table [fact].[ActualBudgetCosts]
insert into [staging].[ActualBudgetCosts]
([Ledger]
      ,[ObjectNumber]
      ,[Year]
      ,[ValueType]
      ,[Version]
      ,[CostElement]
      ,[BusTran]
      ,[ValueTypeReporting]
      ,[MeasureTypeReporting]
      ,[ValueTypeDetailReporting]
      ,[StatisticsID]
      ,[ValuationView]
      ,[DebitCredit]
      ,[Currency]
      ,[PeriodBlock]
      ,[UnitOfMeasure]
      ,[ActualTC]
      ,[Month]
      ,[Value]
      ,[Type]
      ,[DebitType]
      ,[TIMESTMP]
      ,[CompanyCode]
      ,[FunctionalArea]
      ,[Segment]
      ,[Fund]
      ,[Grant]
      ,[BudgetPeriod]
      ,[LoadDate])
SELECT [LEDNR] Ledger
      ,[OBJNR] ObjectNumber
      ,[GJAHR] [Year]
      ,[WRTTP] [ValueType]
      ,[VERSN] [Version]
      ,[KSTAR] [CostElement]
     -- ,[HRKFT] 
      ,[VRGNG] [BusTran]
	  	  ,(  select VTYPE_BIW from [staging].COSP_VTYPE 
	  WHERE WRTTP_OLTP = CS.WRTTP
	  AND VRGNG_OLTP= CS.VRGNG ) as ValueTypeReporting
	  ,(  select MEASTYPE_BIW from [staging].COSP_VTYPE 
	  WHERE WRTTP_OLTP = CS.WRTTP
	  AND VRGNG_OLTP= CS.VRGNG ) as MeasureTypeReporting
	  ,(  select VTDETAIL_BIW from [staging].COSP_VTYPE 
	  WHERE WRTTP_OLTP = CS.WRTTP
	  AND VRGNG_OLTP= CS.VRGNG ) as ValueTypeDetailReporting
	  ,(  select VTSTAT_BIW from [staging].COSP_VTYPE 
	  WHERE WRTTP_OLTP = CS.WRTTP
	  AND VRGNG_OLTP= CS.VRGNG ) as StatistisID
	  ,( Select VALUTYP from [staging].TKA09 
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
      ,[BUKRS] CompanyCode
      ,[FKBER] FunctionalArea
      ,[SEGMENT] Segment
      ,[GEBER] Fund
      ,[GRANT_NBR] [Grant]
      ,[BUDGET_PD] [BudgetPeriod]
      ,[LOAD_DATE] LoadDate
  FROM ( SELECT * FROM [staging].[COSS] 
  where SUBSTRING(OBJNR, 1, 2) = 'KS'
  AND
    GJAHR >= DATEPART(YYYY,GETDATE())-3
  AND WRTTP = '04'
  AND VERSN = '000'
  AND BUKRS in ('BC01', 'GG01','EMC1','LP01')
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

SELECT [LEDNR] Ledger
      ,[OBJNR] ObjectNumber
      ,[GJAHR] [Year]
      ,[WRTTP] [ValueType]
      ,[VERSN] [Version]
      ,[KSTAR] [CostElement]
     -- ,[HRKFT] 
      ,[VRGNG] [BusTran]
	  	  ,(  select VTYPE_BIW from [staging].COSP_VTYPE 
	  WHERE WRTTP_OLTP = CS.WRTTP
	  AND VRGNG_OLTP= CS.VRGNG ) as ValueTypeReporting
	  ,(  select MEASTYPE_BIW from [staging].COSP_VTYPE 
	  WHERE WRTTP_OLTP = CS.WRTTP
	  AND VRGNG_OLTP= CS.VRGNG ) as MeasureTypeReporting
	  ,(  select VTDETAIL_BIW from [staging].COSP_VTYPE 
	  WHERE WRTTP_OLTP = CS.WRTTP
	  AND VRGNG_OLTP= CS.VRGNG ) as ValueTypeDetailReporting
	  ,(  select VTSTAT_BIW from [staging].COSP_VTYPE 
	  WHERE WRTTP_OLTP = CS.WRTTP
	  AND VRGNG_OLTP= CS.VRGNG ) as StatistisID
	  ,( Select VALUTYP from [staging].TKA09 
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
      ,[BUKRS] CompanyCode
      ,[FKBER] FunctionalArea
      ,[SEGMENT] Segment
      ,[GEBER] Fund
      ,[GRANT_NBR] [Grant]
      ,[BUDGET_PD] [BudgetPeriod]
      ,[LOAD_DATE] LoadDate
  FROM ( SELECT * FROM [staging].[COSP] 
  where SUBSTRING(OBJNR, 1, 2) = 'KS'
  AND
    GJAHR >= DATEPART(YYYY,GETDATE())-3
  AND WRTTP = '04'
  AND VERSN = '000'
  AND BUKRS in ('BC01', 'GG01','EMC1','LP01')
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

SELECT [LEDNR] Ledger
      ,[OBJNR] ObjectNumber
      ,[GJAHR] [Year]
      ,[WRTTP] [ValueType]
      ,[VERSN] [Version]
      ,[KSTAR] [CostElement]
     -- ,[HRKFT] 
      ,[VRGNG] [BusTran]
	  	  ,(  select VTYPE_BIW from [staging].COSP_VTYPE 
	  WHERE WRTTP_OLTP = CP.WRTTP
	  AND VRGNG_OLTP= CP.VRGNG ) as ValueTypeReporting
	  ,(  select MEASTYPE_BIW from [staging].COSP_VTYPE 
	  WHERE WRTTP_OLTP = CP.WRTTP
	  AND VRGNG_OLTP= CP.VRGNG ) as MeasureTypeReporting
	  ,(  select VTDETAIL_BIW from [staging].COSP_VTYPE 
	  WHERE WRTTP_OLTP = CP.WRTTP
	  AND VRGNG_OLTP= CP.VRGNG ) as ValueTypeDetailReporting
	  ,(  select VTSTAT_BIW from [staging].COSP_VTYPE 
	  WHERE WRTTP_OLTP = CP.WRTTP
	  AND VRGNG_OLTP= CP.VRGNG ) as StatistisID
	  ,( Select VALUTYP from [staging].TKA09 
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
      ,[BUKRS] CompanyCode
      ,[FKBER] FunctionalArea
      ,[SEGMENT] Segment
      ,[GEBER] Fund
      ,[GRANT_NBR] [Grant]
      ,[BUDGET_PD] [BudgetPeriod]
      ,[LOAD_DATE] LoadDate
  FROM ( SELECT * FROM [staging].[COSP] 
  where SUBSTRING(OBJNR, 1, 2) = 'KS'
  AND
    GJAHR >= DATEPART(YYYY,GETDATE())-3
  AND WRTTP = '01'
  AND VERSN = '000'
  AND BUKRS in ('BC01', 'GG01','EMC1','LP01')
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
      ,[WTG012]  ) ) AS CP