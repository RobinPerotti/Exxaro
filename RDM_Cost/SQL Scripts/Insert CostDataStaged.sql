--select      [Ledger], [ObjectNumber], [OBJNO_Prefix], [OBJNO_Prefix1], [OBJNO_Prefix2], [OBJNO_Suffix], 
--            [CompanyCode], [YearTxt], [YearInt], [ValueType], [Scenario], [Version], [CostElement], [BusTran], 
--            [ValueTypeReporting], [MeasureTypeReporting], [ValueTypeDetailReporting], [StatisticsID], [ValuationView], 
--            [DebitCredit], [Currency], [PeriodBlock], [UnitOfMeasure], [DebitType], [TimeStamp], [FunctionalArea], [Segment], [Fund], [GrantNumber], [BudgetPeriod], 
--            [Jan], [Feb], [Mar], [Apr], [May], [Jun], [Jul], [Aug], [Sep], [Oct], [Nov], [Dec], [Total], [SourceTable]
--from        [raw].[CostDataStaged]



-- Insert from COSS Table - Actuals
insert into [raw].[CostDataStaged]
            ([Ledger], [ObjectNumber], [OBJNO_Prefix], [OBJNO_Prefix1], [OBJNO_Prefix2], [OBJNO_Suffix], 
            [CompanyCode], [YearTxt], [YearInt], [ValueType], [Scenario], [Version], [CostElement], [BusTran], 
            [ValueTypeReporting], [MeasureTypeReporting], [ValueTypeDetailReporting], [StatisticsID], [ValuationView], 
            [DebitCredit], [Currency], [PeriodBlock], [UnitOfMeasure], [DebitType], [TimeStamp], [FunctionalArea], [Segment], [Fund], [GrantNumber], [BudgetPeriod], 
            [Jan], [Feb], [Mar], [Apr], [May], [Jun], [Jul], [Aug], [Sep], [Oct], [Nov], [Dec], [Total], [SourceTable], [LoadDate])
select      [LEDNR]                                                     [Ledger]
            ,[OBJNR]                                                    [ObjectNumber]
            ,substring([OBJNR], 1, 2)                                   [OBJNO_Prefix]
            ,substring([OBJNR], 3, 4)                                   [OBJNO_Prefix1]
            ,substring([OBJNR], 7, 2)                                   [OBJNO_Prefix2]
            ,substring([OBJNR], 9, 50)                                  [OBJNO_Suffix]
            ,[BUKRS]                                                    [CompanyCode]
            ,[GJAHR]                                                    [YearTxt]
            ,cast([GJAHR] as int)                                       [YearInt]
            ,[WRTTP]                                                    [ValueType]
            ,case when [WRTTP] = '04' then 'Actual'
                when [WRTTP] = '01' then 'Budget'
                else 'Other' end                                        [Scenario]
            ,[VERSN]                                                    [Version]
            ,[KSTAR]                                                    [CostElement]
            ,[VRGNG]                                                    [BusTran]
	  	    ,null                                                       [ValueTypeReporting]
	        ,null                                                       [MeasureTypeReporting]
	        ,null                                                       [ValueTypeDetailReporting]
	        ,null                                                       [StatisticsID]
	        ,null                                                       [ValuationView]
            ,[BEKNZ]                                                    [DebitCredit]
            ,[TWAER]                                                    [Currency]
            ,[PERBL]                                                    [PeriodBlock]
            ,[MEINH]                                                    [UnitOfMeasure]
            ,[BELTP]                                                    [DebitType]
            ,[TIMESTMP]                                                 [TimeStamp]
            ,[FKBER]                                                    [FunctionalArea]
            ,[SEGMENT]                                                  [Segment]
            ,[GEBER]                                                    [Fund]
            ,[GRANT_NBR]                                                [Grant]
            ,[BUDGET_PD]                                                [BudgetPeriod]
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
            ,'COSS'                                                     [SourceTable]
            ,getdate()                                                  [LoadDate]
from        [dbo].[COSS] C
where       substring([OBJNR], 1, 2)                                    =   'KS'
  and       [GJAHR]                                                     >=  datepart(YYYY,getdate())-3
  and       [WRTTP]                                                     =   '04'
  and       [VERSN]                                                     =   '000'
  and       [BUKRS]                                                     in  ('BC01', 'GG01', 'EMC1', 'LP01')

-- Insert from COSP Table - Actuals
insert into [raw].[CostDataStaged]
            ([Ledger], [ObjectNumber], [OBJNO_Prefix], [OBJNO_Prefix1], [OBJNO_Prefix2], [OBJNO_Suffix], 
            [CompanyCode], [YearTxt], [YearInt], [ValueType], [Scenario], [Version], [CostElement], [BusTran], 
            [ValueTypeReporting], [MeasureTypeReporting], [ValueTypeDetailReporting], [StatisticsID], [ValuationView], 
            [DebitCredit], [Currency], [PeriodBlock], [UnitOfMeasure], [DebitType], [TimeStamp], [FunctionalArea], [Segment], [Fund], [GrantNumber], [BudgetPeriod], 
            [Jan], [Feb], [Mar], [Apr], [May], [Jun], [Jul], [Aug], [Sep], [Oct], [Nov], [Dec], [Total], [SourceTable], [LoadDate])
select      [LEDNR]                                                     [Ledger]
            ,[OBJNR]                                                    [ObjectNumber]
            ,substring([OBJNR], 1, 2)                                   [OBJNO_Prefix]
            ,substring([OBJNR], 3, 4)                                   [OBJNO_Prefix1]
            ,substring([OBJNR], 7, 2)                                   [OBJNO_Prefix2]
            ,substring([OBJNR], 9, 50)                                  [OBJNO_Suffix]
            ,[BUKRS]                                                    [CompanyCode]
            ,[GJAHR]                                                    [YearTxt]
            ,cast([GJAHR] as int)                                       [YearInt]
            ,[WRTTP]                                                    [ValueType]
            ,case when [WRTTP] = '04' then 'Actual'
                when [WRTTP] = '01' then 'Budget'
                else 'Other' end                                        [Scenario]
            ,[VERSN]                                                    [Version]
            ,[KSTAR]                                                    [CostElement]
            ,[VRGNG]                                                    [BusTran]
	  	    ,null                                                       [ValueTypeReporting]
	        ,null                                                       [MeasureTypeReporting]
	        ,null                                                       [ValueTypeDetailReporting]
	        ,null                                                       [StatisticsID]
	        ,null                                                       [ValuationView]
            ,[BEKNZ]                                                    [DebitCredit]
            ,[TWAER]                                                    [Currency]
            ,[PERBL]                                                    [PeriodBlock]
            ,[MEINH]                                                    [UnitOfMeasure]
            ,[BELTP]                                                    [DebitType]
            ,[TIMESTMP]                                                 [TimeStamp]
            ,[FKBER]                                                    [FunctionalArea]
            ,[SEGMENT]                                                  [Segment]
            ,[GEBER]                                                    [Fund]
            ,[GRANT_NBR]                                                [Grant]
            ,[BUDGET_PD]                                                [BudgetPeriod]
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
            ,'COSP'                                                     [SourceTable]
            ,getdate()                                                  [LoadDate]
from        [dbo].[COSP] P
where       substring([OBJNR], 1, 2)                                    =   'KS'
  and       [GJAHR]                                                     >=  datepart(YYYY,getdate())-3
  and       [WRTTP]                                                     =   '04'
  and       [VERSN]                                                     =   '000'
  and       [BUKRS]                                                     in  ('BC01', 'GG01', 'EMC1', 'LP01')


-- Insert from COSP Table - Budgets
insert into [raw].[CostDataStaged]
            ([Ledger], [ObjectNumber], [OBJNO_Prefix], [OBJNO_Prefix1], [OBJNO_Prefix2], [OBJNO_Suffix], 
            [CompanyCode], [YearTxt], [YearInt], [ValueType], [Scenario], [Version], [CostElement], [BusTran], 
            [ValueTypeReporting], [MeasureTypeReporting], [ValueTypeDetailReporting], [StatisticsID], [ValuationView], 
            [DebitCredit], [Currency], [PeriodBlock], [UnitOfMeasure], [DebitType], [TimeStamp], [FunctionalArea], [Segment], [Fund], [GrantNumber], [BudgetPeriod], 
            [Jan], [Feb], [Mar], [Apr], [May], [Jun], [Jul], [Aug], [Sep], [Oct], [Nov], [Dec], [Total], [SourceTable], [LoadDate])
select      [LEDNR]                                                     [Ledger]
            ,[OBJNR]                                                    [ObjectNumber]
            ,substring([OBJNR], 1, 2)                                   [OBJNO_Prefix]
            ,substring([OBJNR], 3, 4)                                   [OBJNO_Prefix1]
            ,substring([OBJNR], 7, 2)                                   [OBJNO_Prefix2]
            ,substring([OBJNR], 9, 50)                                  [OBJNO_Suffix]
            ,[BUKRS]                                                    [CompanyCode]
            ,[GJAHR]                                                    [YearTxt]
            ,cast([GJAHR] as int)                                       [YearInt]
            ,[WRTTP]                                                    [ValueType]
            ,case when [WRTTP] = '04' then 'Actual'
                when [WRTTP] = '01' then 'Budget'
                else 'Other' end                                        [Scenario]
            ,[VERSN]                                                    [Version]
            ,[KSTAR]                                                    [CostElement]
            ,[VRGNG]                                                    [BusTran]
	  	    ,null                                                       [ValueTypeReporting]
	        ,null                                                       [MeasureTypeReporting]
	        ,null                                                       [ValueTypeDetailReporting]
	        ,null                                                       [StatisticsID]
	        ,null                                                       [ValuationView]
            ,[BEKNZ]                                                    [DebitCredit]
            ,[TWAER]                                                    [Currency]
            ,[PERBL]                                                    [PeriodBlock]
            ,[MEINH]                                                    [UnitOfMeasure]
            ,[BELTP]                                                    [DebitType]
            ,[TIMESTMP]                                                 [TimeStamp]
            ,[FKBER]                                                    [FunctionalArea]
            ,[SEGMENT]                                                  [Segment]
            ,[GEBER]                                                    [Fund]
            ,[GRANT_NBR]                                                [Grant]
            ,[BUDGET_PD]                                                [BudgetPeriod]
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
            ,'COSP'                                                     [SourceTable]
            ,getdate()                                                  [LoadDate]
from        [dbo].[COSP] P
where       substring([OBJNR], 1, 2)                                    =   'KS'
  and       [GJAHR]                                                     >=  datepart(YYYY,getdate())-3
  and       [WRTTP]                                                     =   '01'
  and       [VERSN]                                                     =   '000'
  --and       [BUKRS]                                                     in  ('BC01', 'GG01', 'EMC1', 'LP01')


-- update [ValueTypeReporting]
update      S
set         [ValueTypeReporting]        = [VTYPE_BIW]
from        [raw].[CostDataStaged]      S
left join   [raw].[COSP_VTYPE]          T
    on      S.[ValueType]               = T.[WRTTP_OLTP]
    and     S.[BusTran]                 = T.[VRGNG_OLTP]
where       [ValueTypeReporting]        is null

-- update [MeasureTypeReporting]
update      S
set         [MeasureTypeReporting]      = [MEASTYPE_BIW]
from        [raw].[CostDataStaged]      S
left join   [raw].[COSP_VTYPE]          T
    on      S.[ValueType]               = T.[WRTTP_OLTP]
    and     S.[BusTran]                 = T.[VRGNG_OLTP]
where       [MeasureTypeReporting]      is null

-- update [ValueTypeDetailReporting]
update      S
set         [ValueTypeDetailReporting]  = [VTDETAIL_BIW]
from        [raw].[CostDataStaged]      S
left join   [raw].[COSP_VTYPE]          T
    on      S.[ValueType]               = T.[WRTTP_OLTP]
    and     S.[BusTran]                 = T.[VRGNG_OLTP]
where       [ValueTypeDetailReporting]  is null

-- update [StatisticsID]
update      S
set         [StatisticsID]              = [VTSTAT_BIW]
from        [raw].[CostDataStaged]      S
left join   [raw].[COSP_VTYPE]          T
    on      S.[ValueType]               = T.[WRTTP_OLTP]
    and     S.[BusTran]                 = T.[VRGNG_OLTP]
where       [StatisticsID]              is null

-- update [ValuationView]
update      S
set         [ValuationView]             = [VALUTYP]
from        [raw].[CostDataStaged]      S
left join   [raw].[TKA09]               T
    on      S.[OBJNO_Prefix1]           = T.[KOKRS]
    and     S.[Version]                 = T.[VERSN]
where       [ValuationView]             is null



-- Select Data for ActualBudgetCost Table
insert into [raw].[ActualBudgetCostsStg]
            ([Ledger], [ObjectNumber], [Year], [ValueType], [Version], [CostElement], [BusTran], [ValueTypeReporting], 
			[MeasureTypeReporting], [ValueTypeDetailReporting], [StatisticsID], [ValuationView], [DebitCredit], 
			[Currency], [PeriodBlock], [UnitOfMeasure], [MonthShort], [Month], [Value], [Scenario], [DebitType], 
			[TimeStamp], [CompanyCode], [FunctionalArea], [Segment], [Fund], [Grant], [BudgetPeriod], [LoadDate])
select       [Ledger]
            ,[ObjectNumber]
            ,[YearTxt] [Year]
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
	        ,ActualTC [MonthShort]
            ,case when ActualTC = 'Jan' then 1
                  when ActualTC = 'Feb' then 2
                  when ActualTC = 'Mar' then 3
                  when ActualTC = 'Apr' then 4
                  when ActualTC = 'May' then 5
                  when ActualTC = 'Jun' then 6
                  when ActualTC = 'Jul' then 7
                  when ActualTC = 'Aug' then 8
                  when ActualTC = 'Sep' then 9
                  when ActualTC = 'Oct' then 10
                  when ActualTC = 'Nov' then 11
                  else 12 end   [Month]
	        ,Actual as [Value]
	        ,[Scenario]
            ,[DebitType]
            ,[TimeStamp]
            ,[CompanyCode]
            ,[FunctionalArea]
            ,[Segment]
            ,[Fund]
            ,[GrantNumber]
            ,[BudgetPeriod]
            ,getdate()
from        (select * from [raw].[CostDataStaged]) CS
            unpivot 
            (Actual for [ActualTC] in   ([Jan] 
                                        ,[Feb]
                                        ,[Mar] 
                                        ,[Apr] 
                                        ,[May] 
                                        ,[Jun] 
                                        ,[Jul] 
                                        ,[Aug] 
                                        ,[Sep] 
                                        ,[Oct] 
                                        ,[Nov] 
                                        ,[Dec])) as CS