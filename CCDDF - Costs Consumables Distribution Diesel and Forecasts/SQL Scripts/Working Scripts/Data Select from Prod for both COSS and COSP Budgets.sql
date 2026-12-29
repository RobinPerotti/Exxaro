
--  Create Temp Table for COSS
            select		 case when [BUKRS] = 'BC01' then 'Belfast'
                              when [BUKRS] = 'GG01' then 'Grootegeluk'                  
                              when [BUKRS] = 'LP01' then 'Leeuwpan'                  
                              when [BUKRS] = 'EMC1' then 'Matla'                  
                              else 'Other' end                                      CompanyCode
                        ,case when [WRTTP] = '04' then 'Actual'
                              when [WRTTP] = '01' then 'Budget'
                              else 'Other'  end                                     TransactionType
                        ,[GJAHR]                                                    FinYear
			            ,[KSTAR]                                                    CostElement
                        ,sum([WTG001])                                              'Jan'
                        ,sum([WTG002])                                              'Feb'
                        ,sum([WTG003])                                              'Mar'
                        ,sum([WTG004])                                              'Apr'
                        ,sum([WTG005])                                              'May'
                        ,sum([WTG006])                                              'Jun'
                        ,sum([WTG007])                                              'Jul'
                        ,sum([WTG008])                                              'Aug'
                        ,sum([WTG009])                                              'Sep'
                        ,sum([WTG010])                                              'Oct'
                        ,sum([WTG011])                                              'Nov'
                        ,sum([WTG012])                                              'Dec'
                        ,sum([WTG001]+[WTG002]+[WTG003]+[WTG004]+[WTG005]+[WTG006]+
                          [WTG007]+[WTG008]+[WTG009]+[WTG010]+[WTG011]+[WTG012])    [TotalCost]
            into         #COSS
            from		 [dbo].[COSS] C
            where        substring([OBJNR], 1, 2)   =   'KS'
              and        [GJAHR]                    in  ('2023', '2024', '2025', '2026')
              and        [WRTTP]                    in  ('04', '01')
              and        [VERSN]                    =   '000'
              and        [BUKRS]                    in  ('BC01', 'GG01','EMC1','LP01')
            group by     [BUKRS]
                        ,[WRTTP]
                        ,[GJAHR]
                        ,[KSTAR]


--  Create Temp Table for COSP
            select	[BUKRS], [WRTTP],	 case when [BUKRS] = 'BC01' then 'Belfast'
                              when [BUKRS] = 'GG01' then 'Grootegeluk'                  
                              when [BUKRS] = 'LP01' then 'Leeuwpan'                  
                              when [BUKRS] = 'EMC1' then 'Matla'                  
                              else 'Other' end                                      CompanyCode
                        ,case when [WRTTP] = '04' then 'Actual'
                              when [WRTTP] = '01' then 'Budget'
                              else 'Other'  end                                     TransactionType
                        ,[GJAHR]                                                    FinYear
			            ,[KSTAR]                                                    CostElement
                        ,sum([WTG001])                                              'Jan'
                        ,sum([WTG002])                                              'Feb'
                        ,sum([WTG003])                                              'Mar'
                        ,sum([WTG004])                                              'Apr'
                        ,sum([WTG005])                                              'May'
                        ,sum([WTG006])                                              'Jun'
                        ,sum([WTG007])                                              'Jul'
                        ,sum([WTG008])                                              'Aug'
                        ,sum([WTG009])                                              'Sep'
                        ,sum([WTG010])                                              'Oct'
                        ,sum([WTG011])                                              'Nov'
                        ,sum([WTG012])                                              'Dec'
                        ,sum([WTG001]+[WTG002]+[WTG003]+[WTG004]+[WTG005]+[WTG006]+
                          [WTG007]+[WTG008]+[WTG009]+[WTG010]+[WTG011]+[WTG012])    [TotalCost]
            into         #COSP_No_BU
            from		 [dbo].[COSP] C
            where        substring([OBJNR], 1, 2)   =   'KS'
              and        [GJAHR]                    in  ('2023', '2024', '2025', '2026')
              and        [WRTTP]                    in  ('01')
              and        [VERSN]                    =   '000'
              --and        [BUKRS]                    in  ('BC01', 'GG01','EMC1','LP01')
            group by     [BUKRS]
                        ,[WRTTP]
                        ,[GJAHR]
                        ,[KSTAR]


select                  CompanyCode, CostElement, TransactionType, FinYear, sum([TotalCost]) [TotalCost]
from                    (
                        select                  CompanyCode, CostElement, TransactionType, FinYear, sum([TotalCost]) [TotalCost]
                        from                    #COSS C
                        group by                CompanyCode, CostElement, TransactionType, FinYear
                        union all
                        select                  CompanyCode, CostElement, TransactionType, FinYear, sum([TotalCost]) [TotalCost]
                        from                    #COSP P
                        group by                CompanyCode, CostElement, TransactionType, FinYear
                        ) Cost
group by                CompanyCode, CostElement, TransactionType, FinYear
order by                FinYear, TransactionType, CompanyCode, CostElement

select count(*), max(Load_Date) from dbo.COSS
select count(*), max(Load_Date) from dbo.COSP