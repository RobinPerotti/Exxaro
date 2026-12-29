                        select               [EP].[MANDT]                                       [Client]                                     --} key fields      
                                            ,[EP].[KOKRS]                                       [ControllingArea]                            --} key fields      
                                            ,[EP].[BELNR]                                       [DocumentNumber]                             --} key fields      
                                            ,[EP].[OBJNR]                                       [ObjectNumber]
                                            ,[EP].[GJAHR]                                       [FinancialYear]
                                            ,cast([EP].[PERIO] as int)                          [FinancialPeriod]
                                            ,[EP].[LEDNR]                                       [LedgerNumber]
                                            ,[EP].[FKBER]                                       [FunctionalArea]
                                            ,[EP].[WRTTP]                                       [ValueTypeCode]
                                            ,case when [EP].[WRTTP] = '01' then 'Budget' 
                                                  when [EP].[WRTTP] = '04' then 'Recon-Actual' 
                                                  else 'Forecast' end                           [Scenario]
                                            ,case when [EP].[WRTTP] = '01' then 'Budget' 
                                                  when [EP].[WRTTP] = '04' then 'Recon-Actual' 
                                                  else 'Forecast' end                           [ScenarioDet]
                                            ,[EP].[VERSN]                                       [TranDetVersion]
                                            ,[EP].[VRGNG]                                       [BusinessTransaction]
                                            ,[T].[ValueTypeReporting]			                  [ValueTypeReporting]			
                                            ,[T].[MeasureTypeReporting]		                     [MeasureTypeReporting]		
                                            ,[T].[ValueTypeDetailReporting]	                  [ValueTypeDetailReporting]	
                                            ,[T].[StatisticsID]					                  [StatisticsID]					
                                            ,[K].[ValuationView]				                     [ValuationView]	
                                            ,[EP].[BEKNZ]                                       [DebitCredit]
                                            ,[EP].[BELTP]                                       [DebitType]
                                            ,[EP].[SEGMENT]                                     [Segment]
                                            ,[EP].[GEBER]                                       [Fund]
                                            ,[EP].[GRANT_NBR]                                   [Grant]                    
                                            ,Cast(((cast([EP].[GJAHR] as int) * 100) + 
                                             cast([EP].[PERIO] as int)) as nvarchar(8))         [BudgetPeriod]
                                            ,((cast([EP].[GJAHR] as int) * 100) + 
                                             cast([EP].[PERIO] as int))                         [PeriodBlock]
                                            ,[EP].[BUKRS]                                       [CompanyCode]
                                            ,substring([EP].[OBJNR],7,10)                       [CostCentre]
                                            ,[EP].[KSTAR]                                       [CostElement]
                                            ,cast(left([BLDAT],4) as int)                       [DocumentYear]
                                            ,cast(substring([BK].[BLDAT],5,2) as int)           [DocumentPeroid]
                                            ,try_convert(date,[BK].[BLDAT])                     [DocumentDate]
                                            ,try_convert(date,[BK].[BUDAT])                     [PostingDate]
                                            ,[EP].[GKONT]                                       [GLAccount]
                                            ,[EP].[BUZEI]                                       [LineNumber]
                                            ,[EP].[TWAER]                                       [CurrencyCode]
                                            ,[EP].[MEINH]                                       [UnitOfMeasureCode]
                                            ,isnull([EP].[WKFBTR],0)                            [AmountZAR]
                                            ,isnull([EP].[WOGBTR],0)                            [AmountObjCur]
                                            ,isnull([EP].[WTGBTR],0)                            [AmountTrxCur]
                                            ,isnull([EP].[MEGBTR],0)                            [Quantity]
                                            ,[BK].[BLTXT]                                       [HeadText]
                                            ,[EP].[SGTXT]                                       [Narration]
                                            ,[Gr].[GroupName]                                   [Grouping]
                                            ,[EP].[TIMESTMP]                                    [HeadTimeStamp]
                                            ,[EP].[TIMESTMP]                                    [LineTimeStamp]
                                            ,getdate()                                          [LoadDateTime]
                        from                 [staging].[COEP] (nolock) [EP]
                        left outer join      [staging].[COBK] (nolock) [BK]
                           on                [BK].[MANDT]                                    =  [EP].[MANDT]
                          and                [BK].[KOKRS]                                    =  [EP].[KOKRS]
                          and                [BK].[BELNR]                                    =  [EP].[BELNR]
                        left outer join      (select  isnull(VTYPE_BIW,'010')                   [ValueTypeReporting], 
                                                      isnull(MEASTYPE_BIW,'001000')             [MeasureTypeReporting], 
                                                      isnull(VTDETAIL_BIW,'01')                 [ValueTypeDetailReporting], 
						 		                              isnull(VTSTAT_BIW,'0')                    [StatisticsID], 
                                                      [WRTTP_OLTP]                              [WRTTP_OLTP],
                                                      [VRGNG_OLTP]                              [VRGNG_OLTP]
					                              from		[staging].[COSP_VTYPE] (nolock)) [T]
                           on			         [EP].[WRTTP]							               =  [T].[WRTTP_OLTP]
                          and			         [EP].[VRGNG]					                     =  [T].[VRGNG_OLTP]
                        left outer join      (select  isnull([VALUTYP],'')                      [ValuationView], 
                                                      [KOKRS]                                   [KOKRS],
                                                      [VERSN]                                   [VERSN]
					                              from		[staging].[TKA09] (nolock)) [K]
                           on			         [EP].[KOKRS]						                  =  [K].[KOKRS]	
                          and			         [EP].[VERSN]						                  =  [K].[VERSN]
                        left outer join      [dim].[Company] (nolock) [Co]
                           on                [EP].[BUKRS]                                    =  [Co].[CompanyCode]
                        left outer join      [dim].[Group] (nolock) [Gr]
                          on                 [Co].[GroupID]                                  =  [Gr].[GroupID]
                        where                [EP].[WRTTP]                                    =  '04'
                          --and                left([EP].[OBJNR],2)                            in  ('PR','OR')     --'KS'
                          and                cast([EP].[GJAHR] as int)                       =  2026
                          and                cast([EP].[PERIO] as int)                       between 1 and 12
                          and			         [EP].[BUKRS]	                                 in ('GG01') --('BC01', 'GG01', 'LP01', 'EMC1', 'CM01', 
   SE16N                                                                                             -- 'CB01', 'DN01', 'EC01', 'HL01', 'TS01')

                        PAROB
                        PAROB1
                        USPOB
                        BELTP - Debit Type
                        BEKNZ - Debit Credit Indicator
                        ZELNR    Document Item Number
                        GKONT -  Offsetting Account
                        GKOAR -  Offset Account Type
                        WERKS - Plant
                        MATNR Material Number
                        RBEST
                        EBELN
                        EBELP
                        
                        GSBER  - Business Area
                        FKBER -  Functional Area
                        SCOPE - Object CLass
                        PKSTAR
                        PBUKRS
                        PFKBER
                        PSCOPE







