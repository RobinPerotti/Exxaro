select *
from dbo.COSP
where 
  	[GJAHR] = 2026
  and	[KSTAR] = '0000405030'
  and [WRTTP] = '04'

  /*
  KS: Cost Center
  OR: Internal Order
  PR: Project / WBS ElementAU: Production/Process Order
  KL: Cost Element
  BS: Business Process
  */
  select distinct OBJNR, GJAHR from dbo.COSS
  select distinct OBJNR, GJAHR from dbo.COSP


select      'COSS'                                                     [SourceTable]
            ,[LEDNR]                                                    [Ledger]
            ,[OBJNR]                                                    [ObjectNumber]
            ,substring([OBJNR], 7, 2)
            ,[BUKRS]                                                    [CompanyCode]
            ,[GJAHR]                                                    [Year]
            ,[WRTTP]                                                    [ValueType]
            ,case when [WRTTP] = '04' then 'Actual'
                when [WRTTP] = '01' then 'Budget'
                else 'Other' end                                        [Scenario]
            ,[VERSN]                                                    [Version]
            ,[KSTAR]                                                    [CostElement]
            ,[BEKNZ]                                                    [DebitCredit]
            ,[TWAER]                                                    [Currency]
            ,[PERBL]                                                    [PeriodBlock]
            ,[MEINH]                                                    [UnitOfMeasure]
            ,[BELTP]                                                    [DebitType]
            ,[TIMESTMP]                                                 [TimeStamp]
            ,[FKBER]                                                    [FunctionalArea]
            ,[SEGMENT]                                                  [Segment]
            ,[GEBER]                                                    [Fund]
            ,[GRANT_NBR]                                                [GrantNumber]
            ,[BUDGET_PD]                                                [BudgetPeriod]
            ,[LOAD_DATE]                                                [LoadDate]
            ,[WTG001]                                                   [Jan]
            ,[WTG002]                                                   [Feb]
            ,[WTG003]                                                   [Mar]
            ,[WTG004]                                                   [Apr]
            ,[WTG005]                                                   [May]
            ,[WTG006]                                                   [Jun]
            ,[WTG007]                                                   [Jul]
            ,[WTG008]                                                   [Aug]
            ,[WTG009]                                                   [Sep]
            ,[WTG010]                                                   [Oct]
            ,[WTG011]                                                   [Nov]
            ,[WTG012]                                                   [Dec]
            ,([WTG001]+[WTG002]+[WTG003]+[WTG004]+[WTG005]+[WTG006]+
              [WTG007]+[WTG008]+[WTG009]+[WTG010]+[WTG011]+[WTG012])    [Total]
            ,substring([OBJNR], 1, 2)                                   [KS]
            ,substring([OBJNR], 3, 4)                                   [KOKRS]
            ,len(Objnr)
            ,[OBJNR]
            ,[WRTTP]
            ,[VRGNG]
            ,[VERSN]
from        [dbo].[COSP] c
where       [GJAHR]         in  ('2023', '2024', '2025', '2026')
  and       [WRTTP]         in  ('01')
  and       [VERSN]         =   '000'
  --and       isnull([BUKRS],'ZZ01')         in  ('BC01', 'GG01','EMC1','LP01','ZZ01')
  --and       substring([OBJNR], 1, 2) = 'KS'