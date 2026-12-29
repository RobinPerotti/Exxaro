drop table #Budgets


SELECT                   [LEDNR] LedgerNumber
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
                        ,cast(replace(SourceColumn,'WTG0','') as int) [FinancialPeriod]
                        ,cast(concat(GJAHR,'-',right(SourceColumn,2),'-01') as date) DocumentDate
                        ,cast(replace(SourceColumn,'WTG0','') as int) DocumentPeriod
                        ,cast(concat(GJAHR,'-',right(SourceColumn,2),'-15') as date) [ProcessingDate]
                        ,cast(concat(GJAHR,'-',right(SourceColumn,2),'-20') as date) [SystemDate]
	                    ,Amount [Value]
	                    ,[Scenario]
                        ,[BELTP] DebitType
                        ,[TIMESTMP]
                        ,[CompanyCode]
                        ,[FKBER] FunctionalArea
                        ,[SEGMENT] Segment
                        ,[GEBER] Fund
                        ,[GRANT_NBR] [Grant]
                        ,[BUDGET_PD] [BudgetPeriod]
into                    #Budgets
from  (select           [LEDNR], [OBJNR], [GJAHR], [WRTTP], [VERSN], [KSTAR], [VRGNG], [BEKNZ], [TWAER], [PERBL], [MEINH], [BELTP], [TIMESTMP], BUKRS, [FKBER], [SEGMENT], [GEBER], [GRANT_NBR], [BUDGET_PD],
                        [WTG001], [WTG002], [WTG003], [WTG004], [WTG005], [WTG006], [WTG007], [WTG008], [WTG009], [WTG010], [WTG011], [WTG012],
                        case when len([BUKRS]) > 1 then [BUKRS] else
                             case when substring([OBJNR],7,2) = 'EM' then 'EMC1'
                                  when substring([OBJNR],7,2) = 'BC' then 'BC01'
                                  when substring([OBJNR],7,2) = 'LP' then 'LP01'
                                  when substring([OBJNR],7,2) = 'GG' then 'GG01'
                                  else 'XX01' end 
                        end [CompanyCode],    
                        substring([OBJNR],7,20) [CostCentre],
                        case when [WRTTP] = '01' then 'Budget' when [WRTTP] = '04' then 'Actual' else 'Forecast' end [Scenario],
                        substring(OBJNR, 1, 2) [TranType]
      from              [dbo].[COSP] 
      where             substring(OBJNR, 1, 2)                                   in     ('KS', 'KL')
        and             GJAHR                                                    in     (2025, 2026)
        and             WRTTP                                                    =      '01'
        and             VERSN                                                    =      '000'
        and             case when len([BUKRS]) > 1 then [BUKRS] else
                             case when substring([OBJNR],7,2) = 'EM' then 'EMC1' 
       	                          when substring([OBJNR],7,2) = 'BC' then 'BC01' 
       	                          when substring([OBJNR],7,2) = 'LP' then 'LP01' 
       	                          when substring([OBJNR],7,2) = 'GG' then 'GG01' 
       	                          else 'XX01' end 
                        end                                                      in     ('BC01', 'GG01','EMC1','LP01')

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



select 			 substring([ObjectNumber],2,4) [ControllingArea]																	  
				,ObjectNumber [DocumentNumber]																	  
				,[ObjectNumber]																	  
				,[LedgerNumber]																	  
				,[FunctionalArea]																	  
				,[Scenario]															
				,[ValueTypeCode]														
				,[Version] [TranDetVersion]														
				,[BusinessTransaction]																											
				,[DebitCredit]															
				,[DebitType]															
				,[Segment]																
				,[Fund]																
				,[Grant]																
				,[BudgetPeriod]														
				,[PeriodBlock]															
				,[UnitOfMeasure]														
				,'' [GLAccount]															
				,[FinancialYear]														
				,[FinancialPeriod]														
				,case when [FinancialPeriod] = 1  then 'Jan'										  
					  when [FinancialPeriod] = 2  then 'Feb'										  
					  when [FinancialPeriod] = 3  then 'Mar'										  
					  when [FinancialPeriod] = 4  then 'Apr'										  
					  when [FinancialPeriod] = 5  then 'May'										  
					  when [FinancialPeriod] = 6  then 'Jun'										  
					  when [FinancialPeriod] = 7  then 'Jul'										  
					  when [FinancialPeriod] = 8  then 'Aug'										  
					  when [FinancialPeriod] = 9  then 'Sep'										  
					  when [FinancialPeriod] = 10 then 'Oct'										  
					  when [FinancialPeriod] = 11 then 'Nov'										  
					  else 'Dec' end [FinancialMonthShort]			  
				,[DocumentDate]														
				,FinancialYear [DocumentYear]														
				,[DocumentPeriod]														
				,[ProcessingDate]														
				,[SystemDate]															
				,[Currency]															
				,[Value] [Amount]																
				,0 [Quantity]
				,'' [Narration]															
				,[CompanyCode]															
				,substring([ObjectNumber],7,20) [CostCentre]																	
				,[CostElement]																											
from            #Budgets B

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
