insert into staging.ActualBudgetCosts 
(	[Ledger]					  
	,[ObjectNumber]				
	,[ControllingArea]			
	,[CostCenter]				
	,[CostCenterDescription]		
	,[CompanyCode]				
	,[Year]						
	,[ValueType]					
	,[Version]					
	,[CostElement]				
	,[CostElementDescription]	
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
	,[MonthShort]				
	,[Month]						
	,[Value]						
	,[Type]						
	,[DebitType]					
	,[TimeStamp]					
	,[FunctionalArea]			
	,[Segment]					
	,[Fund]						
	,[Grant]						
	,[BudgetPeriod]				
	,[LoadDate])
SELECT 
		 [Ledger]					  
	,[ObjectNumber]				
	,[ControllingArea]			
	,[CostCenter]																
	  , ( SELECT ltext FROM staging.CostCenterDescription ccd							
	   where ccd.KOKRS = 'IM01' 														
	  AND ccd.KOSTL = CostCenter 														
	  AND DATBI = '9999-12-31' ) as CostCentrDescription	
	, case when Valuetype != '04' 														
	 then ( select BUKRS FROM staging.CostCenter   cc   								
	   where cc.KOSTL = SUBSTRING(OBJECTNUMBER,7,10) 									
	       and DATBI = '9999-12-31' )													
		  else CompanyCode end  as CompanyCode 	
	  ,[Year]		
	  ,[ValueType]
	  ,[Version]				
	  ,[CostElement]									
	,( Select  KTEXT FROM   [staging].[CostElementDescription] CED						
	  WHERE SPRAS = 'E' AND KTOPL = 'ISCO'												
	  AND KSTAR = [CostElement] ) as CostElementDesciption           					
      ,[BusTran]																		
      ,[ValueTypeReporting]																
      ,[MeasureTypeReporting]															
      ,[ValueTypeDetailReporting]														
      ,[StatisticsID]																	
      ,[ValuatioNView]																	
      ,[DebitCredit]																
      ,[Currency]																	
      ,[PeriodBlock]																
      ,[UnitOfMeasure]															
      ,[MonthShort]																	
      ,[Month]																	
      ,[Value]												
      ,[Scenario]											
      ,[DebitType]											
      ,[TimeStamp]											
      ,[FunctionalArea]										
      ,[Segment]											
      ,[Fund]												
      ,[Grant]												
      ,[BudgetPeriod]										
      ,getdate() [LoadDate]											
 

FROM 

(

SELECT [Ledger]
      ,[ObjectNumber]
	  ,substring(OBJECTNUMBER,3,4) AS ControllingArea
	  ,substring(OBJECTNUMBER,7,10) AS CostCenter
	  ,CompanyCode
      ,[Year]
      ,[ValueType]
      ,[Version]
      ,[CostElement]
      ,[BusTran]
      ,[ValueTypeReporting]
      ,[MeasureTypeReporting]
      ,[ValueTypeDetailReporting]
      ,[StatisticsID]
      ,[ValuatioNView]
      ,[DebitCredit]
      ,[Currency]
      ,[PeriodBlock]
      ,[UnitOfMeasure]
      ,[MonthShort]
      ,[Month]
      ,[Value]
      ,[Scenario]
      ,[DebitType]
      ,[Timestamp]
      ,[FunctionalArea]
      ,[Segment]
      ,[Fund]
      ,[Grant]
      ,[BudgetPeriod]
      ,[LoadDate]
  FROM [staging].[ActualBudgetCostsStg]
) A


--2458020
--2458020