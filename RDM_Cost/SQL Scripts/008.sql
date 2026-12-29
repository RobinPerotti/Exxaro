insert into [fact].[ActualBudgetCosts]
       ([Ledger]
      ,[ObjectNumber]
      ,[ControllingArea]
      ,[CostCenter]
      ,[CostCentrDescription]
      ,[CompanyCode]
      ,[Year]
      ,[ValueType]
      ,[Version]
      ,[CostElement]
      ,[CostElementDesciption]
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
      ,[FunctionalArea]
      ,[Segment]
      ,[Fund]
      ,[Grant]
      ,[BudgetPeriod]
      ,[LoadDate])


SELECT 
 [Ledger]
      ,[ObjectNumber]
	  ,ControllingArea
	  ,CostCenter
	  , ( SELECT ltext FROM ecc.RD_CostCenterDescription ccd
	   where ccd.KOKRS = 'IM01' 
	  AND ccd.KOSTL = CostCenter 
	  AND DATBI = '9999-12-31' ) as CostCentrDescription
	, case when Valuetype != '04' 
	 then ( select BUKRS FROM ecc.RD_CostCenter   cc              -- select * from ecc.rd_costCenterdescription where KOSTL = 'GGEM14202'
	   where cc.KOSTL = SUBSTRING(OBJECTNUMBER,7,10) 
	       and DATBI = '9999-12-31' )
		  else CompanyCode end  as CompanyCode    -- select top 10 * from ecc.RD_CostCenter
	  --,CompanyCode
      ,[Year]
      ,[ValueType]
      ,[Version]
      ,[CostElement]	  
	,( Select  KTEXT FROM   [ecc].[RD_CostElementDescription] CED
	  WHERE SPRAS = 'E' AND KTOPL = 'ISCO'
	  AND KSTAR = [CostElement] ) as CostElementDesciption           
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
      ,[FunctionalArea]
      ,[Segment]
      ,[Fund]
      ,[Grant]
      ,[BudgetPeriod]
      ,[LoadDate]
 

FROM 

(

SELECT [Ledger]
      ,[ObjectNumber]
	  ,SUBSTRING(OBJECTNUMBER,3,4) AS ControllingArea
	  ,SUBSTRING(OBJECTNUMBER,7,10) AS CostCenter
	  ,CompanyCode
	  --, ( SELECT ltext FROM ecc.RD_CostCenterDescription ccd
	  -- where ccd.KOSTL = SUBSTRING(OBJECTNUMBER,7,10) ) as CostCentrDescription
	  --,( select BUKRS FROM ecc.RD_CostCenter   cc              -- select * from ecc.rd_costCenterdescription where KOSTL = 'GGEM14202'
	  -- where cc.KOSTL = SUBSTRING(OBJECTNUMBER,7,10) ) as CompanyCode
      
      ,[Year]
      ,[ValueType]
      ,[Version]
      ,[CostElement]
	            -- select top 10 * from [ecc].[RD_CostElementDescription]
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
      ,[FunctionalArea]
      ,[Segment]
      ,[Fund]
      ,[Grant]
      ,[BudgetPeriod]
      ,[LoadDate]
  FROM [staging].[ActualBudgetCosts]
) A