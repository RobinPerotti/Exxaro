--drop table #Budgets


SELECT                  [LEDNR] LedgerNumber
                        ,[MANDT] Client
                        ,[OBJNR] ObjectNumber
                        ,[GJAHR] [FinancialYear]
                        ,[WRTTP] [ValueTypeCode]
                        ,[VERSN] [Version]
                        ,[KSTAR] [CostElement]
                        ,[VRGNG] [BusinessTransaction]
                        ,[BEKNZ] DebitCredit
                        ,[TWAER] Currency
                        ,[PERBL] PeriodBlock
                        ,[MEINH] UnitOfMeasure
                        ,replace(SourceColumn, 'WTG0', '') [FinancialPeriod]
                        ,DocumentNumber
                        ,cast([BLDAT] as date) DocumentDate
                        ,year(cast([BLDAT] as date)) DocumentYear
                        ,month(cast([BLDAT] as date)) DocumentPeriod
                        ,cast([BUDAT] as date) [ProcessingDate]
                        ,cast([CPUDT] as date) [SystemDate]
	                    ,Amount [Value]
                        ,0 Quantity
	                    ,[Scenario]
                        ,[BELTP] DebitType
                        ,[TIMESTMP]
                        ,[CompanyCode]
                        ,[FKBER] FunctionalArea
                        ,[SEGMENT] Segment
                        ,[GEBER] Fund
                        ,[GRANT_NBR] [Grant]
                        ,[BUDGET_PD] [BudgetPeriod]
                        ,[Narration]
                        ,[CostCentre]
                        ,[TIMESTMP] TranDetTimeStamp
--into                    #Budgets2024
from  (select           [BK].[MANDT], [LEDNR], [OBJNR], [BK].[GJAHR], [WRTTP], [BK].[VERSN], [KSTAR], [BK].[VRGNG], [BEKNZ], [TWAER], [PERBL], [MEINH], [BELTP], [EJ].[TIMESTMP], null [BUKRS], [FKBER], [SEGMENT], [GEBER], [GRANT_NBR], [BUDGET_PD],
                        [WTG001], [WTG002], [WTG003], [WTG004], [WTG005], [WTG006], [WTG007], [WTG008], [WTG009], [WTG010], [WTG011], [WTG012],
                        case when substring([OBJNR],7,2) = 'EM' then 'EMC1'
                             when substring([OBJNR],7,2) = 'BC' then 'BC01'
                             when substring([OBJNR],7,2) = 'LP' then 'LP01'
                             when substring([OBJNR],7,2) = 'GG' then 'GG01'
                             else 'XX01' end  [CompanyCode],    
                        substring([OBJNR],7,20) [CostCentre],
                        case when [WRTTP] = '01' then 'Budget' when [WRTTP] = '04' then 'Actual' else 'Forecast' end [Scenario],
                        substring(OBJNR, 1, 2) [TranType],
                        [BK].[BLDAT], [BK].[BUDAT], [BK].[CPUDT], [EJ].[SGTXT] Narration, [BK].[PERBI], [EJ].[BELNR] DocumentNumber
      from              [staging].[COEJ] EJ
      inner join        [staging].[COBK] BK
         on			    [BK].[BELNR]						=			[EJ].[BELNR]
        --and			    [BK].[GJAHR]						=			[EJ].[GJAHR]
        and			    [BK].[KOKRS]						=			[EJ].[KOKRS]
        and			    [BK].[MANDT]						=			[EJ].[MANDT]
      where             substring(OBJNR, 1, 2)              in          ('KS', 'KL')
        and             [EJ].[GJAHR]                        in          (2024)
        and             [EJ].[WRTTP]                        =           '01'
        and             [EJ].[VERSN]                        =           '000'
        and             case when substring([OBJNR],7,2) = 'EM' then 'EMC1' 
       	                     when substring([OBJNR],7,2) = 'BC' then 'BC01' 
       	                     when substring([OBJNR],7,2) = 'LP' then 'LP01' 
       	                     when substring([OBJNR],7,2) = 'GG' then 'GG01' 
       	                     else 'XX01' end                                in     ('BC01', 'GG01','EMC1','LP01')

      ) CP
                        unpivot 
                                (Amount for     [SourceColumn] 
                                        in  (   [WTG001] 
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


--Correct Budget Data


INSERT INTO      [staging].[CostTransactionDetail]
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
select 			 [Client]							                                        
				,substring([B].[ObjectNumber],2,4)  [ControllingArea]	                    
				,[B].[DocumentNumber]							                            
				,[B].[ObjectNumber]										                    
				,[B].[LedgerNumber]										                    
				,[B].[FunctionalArea]									                    
				,[B].[Scenario]											                    
				,[B].[ValueTypeCode]										                    
				,[B].[Version] [TranDetVersion]							                    	
				,[B].[BusinessTransaction]								                    
				,ValueTypeReporting										                    
				,MeasureTypeReporting									                    
				,ValueTypeDetailReporting								                    
				,StatisticsID										                        
				,null ValuationView									                        
				,[B].[DebitCredit]						                    
				,[B].[DebitType]							                    
				,[B].[Segment]							                    
				,[B].[Fund]								                    
				,[B].[Grant]								                    
				,[B].[BudgetPeriod]						                    
				,[B].[PeriodBlock]						                    
				,[B].[UnitOfMeasure]						                    
				,null [GLAccount]						                    
				,[B].[FinancialYear]						                    
				,[B].[FinancialPeriod]					                    
				,case when [B].[FinancialPeriod] = 1  then 'Jan'				
				     when [B].[FinancialPeriod] = 2  then 'Feb'			
				     when [B].[FinancialPeriod] = 3  then 'Mar'			
				     when [B].[FinancialPeriod] = 4  then 'Apr'									    
				     when [B].[FinancialPeriod] = 5  then 'May'									    
				     when [B].[FinancialPeriod] = 6  then 'Jun'
                     when [B].[FinancialPeriod] = 7  then 'Jul'
                     when [B].[FinancialPeriod] = 8  then 'Aug'
                     when [B].[FinancialPeriod] = 9  then 'Sep'
                     when [B].[FinancialPeriod] = 10 then 'Oct'
                     when [B].[FinancialPeriod] = 11 then 'Nov'
                 else 'Dec' end [FinancialMonthShort]		      
                ,[B].[DocumentDate]	                                    
                ,[B].[DocumentYear]	                                    
                ,[B].[DocumentPeriod]                                     
                ,[B].[ProcessingDate]	                                    
                ,[B].[SystemDate]			                                
                ,[B].[Currency]		                                    
                ,[Value] [Amount]                                         
                ,0 [Quantity]                                             
                ,[B].[Narration]	                                        
                ,[B].[CompanyCode]	                                    
                ,[B].[CostCentre]	                                        
                ,[B].[CostElement]                                        
                ,TranDetTimestamp   
                ,getdate() LoadDate
from            #Budgets2024 B
left outer join (select		isnull(VTYPE_BIW,'010') ValueTypeReporting, isnull(MEASTYPE_BIW,'001000') MeasureTypeReporting, isnull(VTDETAIL_BIW,'01') ValueTypeDetailReporting, 
							isnull(VTSTAT_BIW,'0') StatisticsID, WRTTP_OLTP ValueTypeCode, VRGNG_OLTP BusinessTransaction
				 from		[dbo].[COSP_VTYPE]) [T]
   on			[B].[ValueTypeCode]						=			[T].[ValueTypeCode]
  and			[B].[BusinessTransaction]				=			[T].[BusinessTransaction]
















--LedgerNumber	
--ObjectNumber	
--FinancialYear	
--ValueTypeCode	
--Version	
--CostElement	
--BusinessTransaction	
--DebitCredit	
--Currency	
--PeriodBlock	
--UnitOfMeasure	
--SourceColumn	
--FinancialPeriod	
--Value	
--Scenario	
--DebitType	
--TIMESTMP	
--CompanyCode	
--FunctionalArea	
--Segment	
--Fund	
--Grant	
--BudgetPeriod
