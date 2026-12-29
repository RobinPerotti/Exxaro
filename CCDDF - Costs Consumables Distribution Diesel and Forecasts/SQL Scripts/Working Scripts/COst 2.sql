declare           @BSFromDate       date           =  '1900-01-01'
declare           @FromDate         date           =  '2026-08-01'
declare           @ToDate           date           =  '2026-08-31'
declare           @CostElementCode  nvarchar(1000) =  '0000415112'   --   '0000415112,0000415113,0000415114'
declare           @AccountInt       int            =  415112        
declare           @FinYear          int            =  2026
declare           @FinPeriod        int            =  8
declare           @Company          nvarchar(1000) =  'GG01'         --  --('BC01,GG01,LP01,EMC1,CM01,CB01,DN01,EC01,HL01,TS01')

select top 10 * from staging.COEP

                        select               [EP].[MANDT]                                                      [Client]                                     --} key fields      
                                            ,[EP].[KOKRS]                                                      [ControllingArea]                            --} key fields      
                                            ,[EP].[BELNR]                                                      [DocumentNumber]                             --} key fields      
                                            ,[EP].[OBJNR]                                                      [ObjectNumber]
                                            ,[EP].[GJAHR]                                                      [FinancialYear]
                                            ,cast([EP].[PERIO] as int)                                         [FinancialPeriod]
                                            ,[EP].[LEDNR]                                                      [LedgerNumber]
                                            ,[EP].[FKBER]                                                      [FunctionalArea]
                                            ,[EP].[WRTTP]                                                      [ValueTypeCode]
                                            ,replace(replace([EP].[WRTTP],'01','Budget'),'04','Recon-Actual')  [Scenario]
                                            ,replace(replace([EP].[WRTTP],'01','Budget'),'04','Recon-Actual')  [ScenarioDet]
                                            ,[EP].[VERSN]                                                      [TranDetVersion]
                                            ,[EP].[VRGNG]                                                      [BusinessTransaction]	
                                            ,[EP].[BEKNZ]                                                      [DebitCredit]
                                            ,[EP].[BELTP]                                                      [DebitType]
                                            ,[EP].[SEGMENT]                                                    [Segment]
                                            ,[EP].[GEBER]                                                      [Fund]
                                            ,[EP].[GRANT_NBR]                                                  [Grant]                    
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
                                            ,[EP].[TIMESTMP]                                    [HeadTimeStamp]
                                            ,[EP].[TIMESTMP]                                    [LineTimeStamp]
                                            ,getdate()                                          [LoadDateTime]
                        from                 [staging].[COEP] (nolock) [EP]
                        left outer join      [staging].[COBK] (nolock) [BK]
                           on                [BK].[MANDT]                                    =  [EP].[MANDT]
                          and                [BK].[KOKRS]                                    =  [EP].[KOKRS]
                          and                [BK].[BELNR]                                    =  [EP].[BELNR]
                        inner join           (select [value] [CompanyCode] 
                                              from string_split(@Company,',')) [Co] 
                           on                [EP].[BUKRS]                                    =  [Co].[CompanyCode]
                        where                [EP].[WRTTP]                                    =  '04'
   
                          and                cast([EP].[GJAHR] as int)                       =  @FinYear
                          and                cast([EP].[PERIO] as int)                       =  @FinPeriod
                          and			         [EP].[BUKRS]	                                 in ('BC01', 'GG01', 'LP01', 'EMC1', 'CM01', 
                                                                                                 'CB01', 'DN01', 'EC01', 'HL01', 'TS01')