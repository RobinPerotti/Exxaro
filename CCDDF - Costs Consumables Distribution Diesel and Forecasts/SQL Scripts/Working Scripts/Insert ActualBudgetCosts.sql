select      *
into [raw].[CostDataStaged]
            ([Ledger]
            ,[ObjectNumber]
            ,[OBJNO_Prefix]
            ,[OBJNO_Prefix1
            ,[OBJNO_Prefix2
            ,[OBJNO_Suffix]
            ,[CompanyCode]
            ,[Year]
            ,[ValueType]
            ,[Scenario]
            ,[Version]
            ,[CostElement]
            ,[DebitCredit]
            ,[Currency]
            ,[PeriodBlock]
            ,[UnitOfMeasure
            ,[DebitType]
            ,[TimeStamp]
            ,[FunctionalAre
            ,[Segment]
            ,[Fund]
            ,[GrantNumber]
            ,[BudgetPeriod]
            ,[OBJNR]
            ,[WRTTP]
            ,[VRGNG]
            ,[VERSN]
            ,[Jan]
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
            ,[Dec]
            ,[Total]
            ,[LoadDate]           
            )
SELECT       [LEDNR]                                                    [Ledger]
            ,[OBJNR]                                                    [ObjectNumber]
            ,substring([OBJNR], 1, 2)                                   [OBJNO_Prefix]
            ,substring([OBJNR], 3, 4)                                   [OBJNO_Prefix1]
            ,substring([OBJNR], 7, 2)                                   [OBJNO_Prefix2]
            ,substring([OBJNR], 9, 50)                                  [OBJNO_Suffix]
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
            ,[OBJNR]
            ,[WRTTP]
            ,[VRGNG]
            ,[VERSN]
from        [raw].[COSS] S
where       [GJAHR]                         in  ('2023')
  and       [WRTTP]                         in  ('04', '01')
  and       [VERSN]                         =   '000'
  --and       [BUKRS]                         in  ('BC01', 'GG01','EMC1','LP01')
  and       substring([OBJNR], 1, 2)        =   'KS'
union all
SELECT       [LEDNR]                                                    [Ledger]
            ,[OBJNR]                                                    [ObjectNumber]
            ,substring([OBJNR], 1, 2)                                   [OBJNO_Prefix]
            ,substring([OBJNR], 3, 4)                                   [OBJNO_Prefix1]
            ,substring([OBJNR], 7, 2)                                   [OBJNO_Prefix2]
            ,substring([OBJNR], 9, 50)                                  [OBJNO_Suffix]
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
            ,[OBJNR]
            ,[WRTTP]
            ,[VRGNG]
            ,[VERSN]
from        [raw].[COSP] P
where       [GJAHR]                         in  ('2023')
  and       [WRTTP]                         in  ('04')
  and       [VERSN]                         =   '000'
  --and       [BUKRS]                         in  ('BC01', 'GG01','EMC1','LP01')
  and       substring([OBJNR], 1, 2)        =   'KS'
union all
SELECT       [LEDNR]                                                    [Ledger]
            ,[OBJNR]                                                    [ObjectNumber]
            ,substring([OBJNR], 1, 2)                                   [OBJNO_Prefix]
            ,substring([OBJNR], 3, 4)                                   [OBJNO_Prefix1]
            ,substring([OBJNR], 7, 2)                                   [OBJNO_Prefix2]
            ,substring([OBJNR], 9, 50)                                  [OBJNO_Suffix]
            ,case when isnull([BUKRS],'') = '' then 'EMC1' else [BUKRS] end                                                    [CompanyCode]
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
            ,[OBJNR]
            ,[WRTTP]
            ,[VRGNG]
            ,[VERSN]
from        [dbo].[COSP] p
where       [GJAHR]                         in  ('2023', '2024', '2025', '2026')
  and       [WRTTP]                         in  ('01')
  and       [VERSN]                         =   '000'
  --and       isnull([BUKRS],'EMC1')              in  ('BC01', 'GG01','EMC1','LP01')
  and       substring([OBJNR], 1, 2)        =   'KS'

) C

--update #Costs
--set OBJNO_Prefix2 = null
--where CompanyCode = ''
--and OBJNO_Prefix2 not in ('GG', 'LP', 'BC', 'EM')

--select * from #Costs where isnull(CompanyCode,'') = ''
--update #Costs
--set CompanyCode = OBJNO_Prefix2 + '01'
--where isnull(CompanyCode,'') = ''
--  and OBJNO_Prefix2 in ('GG', 'LP', 'BC')

--update #Costs
--set CompanyCode = OBJNO_Prefix2 + 'C1'
--where isnull(CompanyCode,'') = ''
--  and OBJNO_Prefix2 in ('EM')
  
insert into dbo.ActualBudgetCostsStg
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
,[StatistisID]
,[ValuatioNView]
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
select [Ledger],[ObjectNumber],[Year],[ValueType],[Version],[CostElement],[VRGNG] [BusTran],( select VTYPE_BIW from staging.COSP_VTYPE
                    WHERE WRTTP_OLTP = CP.WRTTP
                    AND VRGNG_OLTP= CP.VRGNG ) as ValueTypeReporting
                    ,( select MEASTYPE_BIW from staging.COSP_VTYPE
                    WHERE WRTTP_OLTP = CP.WRTTP
                    AND VRGNG_OLTP= CP.VRGNG ) as MeasureTypeReporting
                    ,( select VTDETAIL_BIW from staging.COSP_VTYPE
                    WHERE WRTTP_OLTP = CP.WRTTP
                    AND VRGNG_OLTP= CP.VRGNG ) as ValueTypeDetailReporting
                    ,( select VTSTAT_BIW from staging.COSP_VTYPE
                    WHERE WRTTP_OLTP = CP.WRTTP
                    AND VRGNG_OLTP= CP.VRGNG ) as StatistisID
                    ,( Select VALUTYP from staging.TKA09
                    WHERE KOKRS = SUBSTRING(CP.OBJNR,3,4)
                    AND VERSN = CP.VERSN ) as ValuatioNView,[DebitCredit],[Currency],[PeriodBlock],[UnitOfMeasure]
,'WTG001'           [ActualTC]
,'01'               [Month]
,[Jan]              [Value],Scenario [Type],[DebitType],[TimeStamp] [TIMESTMP],[CompanyCode],[FunctionalArea],[Segment],[Fund],[GrantNumber] [Grant],[BudgetPeriod],[LoadDate]
from #Costs CP
union all
select [Ledger],[ObjectNumber],[Year],[ValueType],[Version],[CostElement],[VRGNG] [BusTran],( select VTYPE_BIW from staging.COSP_VTYPE
                    WHERE WRTTP_OLTP = CP.WRTTP
                    AND VRGNG_OLTP= CP.VRGNG ) as ValueTypeReporting
                    ,( select MEASTYPE_BIW from staging.COSP_VTYPE
                    WHERE WRTTP_OLTP = CP.WRTTP
                    AND VRGNG_OLTP= CP.VRGNG ) as MeasureTypeReporting
                    ,( select VTDETAIL_BIW from staging.COSP_VTYPE
                    WHERE WRTTP_OLTP = CP.WRTTP
                    AND VRGNG_OLTP= CP.VRGNG ) as ValueTypeDetailReporting
                    ,( select VTSTAT_BIW from staging.COSP_VTYPE
                    WHERE WRTTP_OLTP = CP.WRTTP
                    AND VRGNG_OLTP= CP.VRGNG ) as StatistisID
                    ,( Select VALUTYP from staging.TKA09
                    WHERE KOKRS = SUBSTRING(CP.OBJNR,3,4)
                    AND VERSN = CP.VERSN ) as ValuatioNView,[DebitCredit],[Currency],[PeriodBlock],[UnitOfMeasure]
,'WTG002'           [ActualTC]
,'02'               [Month]
,[Feb]              [Value],Scenario [Type],[DebitType],[TimeStamp] [TIMESTMP],[CompanyCode],[FunctionalArea],[Segment],[Fund],[GrantNumber] [Grant],[BudgetPeriod],[LoadDate]
from #Costs CP
union all
select [Ledger],[ObjectNumber],[Year],[ValueType],[Version],[CostElement],[VRGNG] [BusTran],( select VTYPE_BIW from staging.COSP_VTYPE
                    WHERE WRTTP_OLTP = CP.WRTTP
                    AND VRGNG_OLTP= CP.VRGNG ) as ValueTypeReporting
                    ,( select MEASTYPE_BIW from staging.COSP_VTYPE
                    WHERE WRTTP_OLTP = CP.WRTTP
                    AND VRGNG_OLTP= CP.VRGNG ) as MeasureTypeReporting
                    ,( select VTDETAIL_BIW from staging.COSP_VTYPE
                    WHERE WRTTP_OLTP = CP.WRTTP
                    AND VRGNG_OLTP= CP.VRGNG ) as ValueTypeDetailReporting
                    ,( select VTSTAT_BIW from staging.COSP_VTYPE
                    WHERE WRTTP_OLTP = CP.WRTTP
                    AND VRGNG_OLTP= CP.VRGNG ) as StatistisID
                    ,( Select VALUTYP from staging.TKA09
                    WHERE KOKRS = SUBSTRING(CP.OBJNR,3,4)
                    AND VERSN = CP.VERSN ) as ValuatioNView,[DebitCredit],[Currency],[PeriodBlock],[UnitOfMeasure]
,'WTG003'           [ActualTC]
,'03'               [Month]
,[Mar]              [Value],Scenario [Type],[DebitType],[TimeStamp] [TIMESTMP],[CompanyCode],[FunctionalArea],[Segment],[Fund],[GrantNumber] [Grant],[BudgetPeriod],[LoadDate]
from #Costs CP
union all
select [Ledger],[ObjectNumber],[Year],[ValueType],[Version],[CostElement],[VRGNG] [BusTran],( select VTYPE_BIW from staging.COSP_VTYPE
                    WHERE WRTTP_OLTP = CP.WRTTP
                    AND VRGNG_OLTP= CP.VRGNG ) as ValueTypeReporting
                    ,( select MEASTYPE_BIW from staging.COSP_VTYPE
                    WHERE WRTTP_OLTP = CP.WRTTP
                    AND VRGNG_OLTP= CP.VRGNG ) as MeasureTypeReporting
                    ,( select VTDETAIL_BIW from staging.COSP_VTYPE
                    WHERE WRTTP_OLTP = CP.WRTTP
                    AND VRGNG_OLTP= CP.VRGNG ) as ValueTypeDetailReporting
                    ,( select VTSTAT_BIW from staging.COSP_VTYPE
                    WHERE WRTTP_OLTP = CP.WRTTP
                    AND VRGNG_OLTP= CP.VRGNG ) as StatistisID
                    ,( Select VALUTYP from staging.TKA09
                    WHERE KOKRS = SUBSTRING(CP.OBJNR,3,4)
                    AND VERSN = CP.VERSN ) as ValuatioNView,[DebitCredit],[Currency],[PeriodBlock],[UnitOfMeasure]
,'WTG004'           [ActualTC]
,'04'               [Month]
,[Apr]              [Value],Scenario [Type],[DebitType],[TimeStamp] [TIMESTMP],[CompanyCode],[FunctionalArea],[Segment],[Fund],[GrantNumber] [Grant],[BudgetPeriod],[LoadDate]
from #Costs CP
union all
select [Ledger],[ObjectNumber],[Year],[ValueType],[Version],[CostElement],[VRGNG] [BusTran],( select VTYPE_BIW from staging.COSP_VTYPE
                    WHERE WRTTP_OLTP = CP.WRTTP
                    AND VRGNG_OLTP= CP.VRGNG ) as ValueTypeReporting
                    ,( select MEASTYPE_BIW from staging.COSP_VTYPE
                    WHERE WRTTP_OLTP = CP.WRTTP
                    AND VRGNG_OLTP= CP.VRGNG ) as MeasureTypeReporting
                    ,( select VTDETAIL_BIW from staging.COSP_VTYPE
                    WHERE WRTTP_OLTP = CP.WRTTP
                    AND VRGNG_OLTP= CP.VRGNG ) as ValueTypeDetailReporting
                    ,( select VTSTAT_BIW from staging.COSP_VTYPE
                    WHERE WRTTP_OLTP = CP.WRTTP
                    AND VRGNG_OLTP= CP.VRGNG ) as StatistisID
                    ,( Select VALUTYP from staging.TKA09
                    WHERE KOKRS = SUBSTRING(CP.OBJNR,3,4)
                    AND VERSN = CP.VERSN ) as ValuatioNView,[DebitCredit],[Currency],[PeriodBlock],[UnitOfMeasure]
,'WTG005'           [ActualTC]
,'05'               [Month]
,[May]              [Value],Scenario [Type],[DebitType],[TimeStamp] [TIMESTMP],[CompanyCode],[FunctionalArea],[Segment],[Fund],[GrantNumber] [Grant],[BudgetPeriod],[LoadDate]
from #Costs CP
union all
select [Ledger],[ObjectNumber],[Year],[ValueType],[Version],[CostElement],[VRGNG] [BusTran],( select VTYPE_BIW from staging.COSP_VTYPE
                    WHERE WRTTP_OLTP = CP.WRTTP
                    AND VRGNG_OLTP= CP.VRGNG ) as ValueTypeReporting
                    ,( select MEASTYPE_BIW from staging.COSP_VTYPE
                    WHERE WRTTP_OLTP = CP.WRTTP
                    AND VRGNG_OLTP= CP.VRGNG ) as MeasureTypeReporting
                    ,( select VTDETAIL_BIW from staging.COSP_VTYPE
                    WHERE WRTTP_OLTP = CP.WRTTP
                    AND VRGNG_OLTP= CP.VRGNG ) as ValueTypeDetailReporting
                    ,( select VTSTAT_BIW from staging.COSP_VTYPE
                    WHERE WRTTP_OLTP = CP.WRTTP
                    AND VRGNG_OLTP= CP.VRGNG ) as StatistisID
                    ,( Select VALUTYP from staging.TKA09
                    WHERE KOKRS = SUBSTRING(CP.OBJNR,3,4)
                    AND VERSN = CP.VERSN ) as ValuatioNView,[DebitCredit],[Currency],[PeriodBlock],[UnitOfMeasure]
,'WTG006'           [ActualTC]
,'06'               [Month]
,[Jun]              [Value],Scenario [Type],[DebitType],[TimeStamp] [TIMESTMP],[CompanyCode],[FunctionalArea],[Segment],[Fund],[GrantNumber] [Grant],[BudgetPeriod],[LoadDate]
from #Costs CP
union all
select [Ledger],[ObjectNumber],[Year],[ValueType],[Version],[CostElement],[VRGNG] [BusTran],( select VTYPE_BIW from staging.COSP_VTYPE
                    WHERE WRTTP_OLTP = CP.WRTTP
                    AND VRGNG_OLTP= CP.VRGNG ) as ValueTypeReporting
                    ,( select MEASTYPE_BIW from staging.COSP_VTYPE
                    WHERE WRTTP_OLTP = CP.WRTTP
                    AND VRGNG_OLTP= CP.VRGNG ) as MeasureTypeReporting
                    ,( select VTDETAIL_BIW from staging.COSP_VTYPE
                    WHERE WRTTP_OLTP = CP.WRTTP
                    AND VRGNG_OLTP= CP.VRGNG ) as ValueTypeDetailReporting
                    ,( select VTSTAT_BIW from staging.COSP_VTYPE
                    WHERE WRTTP_OLTP = CP.WRTTP
                    AND VRGNG_OLTP= CP.VRGNG ) as StatistisID
                    ,( Select VALUTYP from staging.TKA09
                    WHERE KOKRS = SUBSTRING(CP.OBJNR,3,4)
                    AND VERSN = CP.VERSN ) as ValuatioNView,[DebitCredit],[Currency],[PeriodBlock],[UnitOfMeasure]
,'WTG007'           [ActualTC]
,'07'               [Month]
,[Jul]              [Value],Scenario [Type],[DebitType],[TimeStamp] [TIMESTMP],[CompanyCode],[FunctionalArea],[Segment],[Fund],[GrantNumber] [Grant],[BudgetPeriod],[LoadDate]
from #Costs CP
union all
select [Ledger],[ObjectNumber],[Year],[ValueType],[Version],[CostElement],[VRGNG] [BusTran],( select VTYPE_BIW from staging.COSP_VTYPE
                    WHERE WRTTP_OLTP = CP.WRTTP
                    AND VRGNG_OLTP= CP.VRGNG ) as ValueTypeReporting
                    ,( select MEASTYPE_BIW from staging.COSP_VTYPE
                    WHERE WRTTP_OLTP = CP.WRTTP
                    AND VRGNG_OLTP= CP.VRGNG ) as MeasureTypeReporting
                    ,( select VTDETAIL_BIW from staging.COSP_VTYPE
                    WHERE WRTTP_OLTP = CP.WRTTP
                    AND VRGNG_OLTP= CP.VRGNG ) as ValueTypeDetailReporting
                    ,( select VTSTAT_BIW from staging.COSP_VTYPE
                    WHERE WRTTP_OLTP = CP.WRTTP
                    AND VRGNG_OLTP= CP.VRGNG ) as StatistisID
                    ,( Select VALUTYP from staging.TKA09
                    WHERE KOKRS = SUBSTRING(CP.OBJNR,3,4)
                    AND VERSN = CP.VERSN ) as ValuatioNView,[DebitCredit],[Currency],[PeriodBlock],[UnitOfMeasure]
,'WTG008'           [ActualTC]
,'08'               [Month]
,[Aug]              [Value],Scenario [Type],[DebitType],[TimeStamp] [TIMESTMP],[CompanyCode],[FunctionalArea],[Segment],[Fund],[GrantNumber] [Grant],[BudgetPeriod],[LoadDate]
from #Costs CP
union all
select [Ledger],[ObjectNumber],[Year],[ValueType],[Version],[CostElement],[VRGNG] [BusTran],( select VTYPE_BIW from staging.COSP_VTYPE
                    WHERE WRTTP_OLTP = CP.WRTTP
                    AND VRGNG_OLTP= CP.VRGNG ) as ValueTypeReporting
                    ,( select MEASTYPE_BIW from staging.COSP_VTYPE
                    WHERE WRTTP_OLTP = CP.WRTTP
                    AND VRGNG_OLTP= CP.VRGNG ) as MeasureTypeReporting
                    ,( select VTDETAIL_BIW from staging.COSP_VTYPE
                    WHERE WRTTP_OLTP = CP.WRTTP
                    AND VRGNG_OLTP= CP.VRGNG ) as ValueTypeDetailReporting
                    ,( select VTSTAT_BIW from staging.COSP_VTYPE
                    WHERE WRTTP_OLTP = CP.WRTTP
                    AND VRGNG_OLTP= CP.VRGNG ) as StatistisID
                    ,( Select VALUTYP from staging.TKA09
                    WHERE KOKRS = SUBSTRING(CP.OBJNR,3,4)
                    AND VERSN = CP.VERSN ) as ValuatioNView,[DebitCredit],[Currency],[PeriodBlock],[UnitOfMeasure]
,'WTG009'           [ActualTC]
,'09'               [Month]
,[Sep]              [Value],Scenario [Type],[DebitType],[TimeStamp] [TIMESTMP],[CompanyCode],[FunctionalArea],[Segment],[Fund],[GrantNumber] [Grant],[BudgetPeriod],[LoadDate]
from #Costs CP
union all
select [Ledger],[ObjectNumber],[Year],[ValueType],[Version],[CostElement],[VRGNG] [BusTran],( select VTYPE_BIW from staging.COSP_VTYPE
                    WHERE WRTTP_OLTP = CP.WRTTP
                    AND VRGNG_OLTP= CP.VRGNG ) as ValueTypeReporting
                    ,( select MEASTYPE_BIW from staging.COSP_VTYPE
                    WHERE WRTTP_OLTP = CP.WRTTP
                    AND VRGNG_OLTP= CP.VRGNG ) as MeasureTypeReporting
                    ,( select VTDETAIL_BIW from staging.COSP_VTYPE
                    WHERE WRTTP_OLTP = CP.WRTTP
                    AND VRGNG_OLTP= CP.VRGNG ) as ValueTypeDetailReporting
                    ,( select VTSTAT_BIW from staging.COSP_VTYPE
                    WHERE WRTTP_OLTP = CP.WRTTP
                    AND VRGNG_OLTP= CP.VRGNG ) as StatistisID
                    ,( Select VALUTYP from staging.TKA09
                    WHERE KOKRS = SUBSTRING(CP.OBJNR,3,4)
                    AND VERSN = CP.VERSN ) as ValuatioNView,[DebitCredit],[Currency],[PeriodBlock],[UnitOfMeasure]
,'WTG010'           [ActualTC]
,'10'               [Month]
,[Oct]              [Value],Scenario [Type],[DebitType],[TimeStamp] [TIMESTMP],[CompanyCode],[FunctionalArea],[Segment],[Fund],[GrantNumber] [Grant],[BudgetPeriod],[LoadDate]
from #Costs CP
union all
select [Ledger],[ObjectNumber],[Year],[ValueType],[Version],[CostElement],[VRGNG] [BusTran],( select VTYPE_BIW from staging.COSP_VTYPE
                    WHERE WRTTP_OLTP = CP.WRTTP
                    AND VRGNG_OLTP= CP.VRGNG ) as ValueTypeReporting
                    ,( select MEASTYPE_BIW from staging.COSP_VTYPE
                    WHERE WRTTP_OLTP = CP.WRTTP
                    AND VRGNG_OLTP= CP.VRGNG ) as MeasureTypeReporting
                    ,( select VTDETAIL_BIW from staging.COSP_VTYPE
                    WHERE WRTTP_OLTP = CP.WRTTP
                    AND VRGNG_OLTP= CP.VRGNG ) as ValueTypeDetailReporting
                    ,( select VTSTAT_BIW from staging.COSP_VTYPE
                    WHERE WRTTP_OLTP = CP.WRTTP
                    AND VRGNG_OLTP= CP.VRGNG ) as StatistisID
                    ,( Select VALUTYP from staging.TKA09
                    WHERE KOKRS = SUBSTRING(CP.OBJNR,3,4)
                    AND VERSN = CP.VERSN ) as ValuatioNView,[DebitCredit],[Currency],[PeriodBlock],[UnitOfMeasure]
,'WTG011'           [ActualTC]
,'11'               [Month]
,[Nov]              [Value],Scenario [Type],[DebitType],[TimeStamp] [TIMESTMP],[CompanyCode],[FunctionalArea],[Segment],[Fund],[GrantNumber] [Grant],[BudgetPeriod],[LoadDate]
from #Costs CP
union all
select [Ledger],[ObjectNumber],[Year],[ValueType],[Version],[CostElement],[VRGNG] [BusTran],( select VTYPE_BIW from staging.COSP_VTYPE
                    WHERE WRTTP_OLTP = CP.WRTTP
                    AND VRGNG_OLTP= CP.VRGNG ) as ValueTypeReporting
                    ,( select MEASTYPE_BIW from staging.COSP_VTYPE
                    WHERE WRTTP_OLTP = CP.WRTTP
                    AND VRGNG_OLTP= CP.VRGNG ) as MeasureTypeReporting
                    ,( select VTDETAIL_BIW from staging.COSP_VTYPE
                    WHERE WRTTP_OLTP = CP.WRTTP
                    AND VRGNG_OLTP= CP.VRGNG ) as ValueTypeDetailReporting
                    ,( select VTSTAT_BIW from staging.COSP_VTYPE
                    WHERE WRTTP_OLTP = CP.WRTTP
                    AND VRGNG_OLTP= CP.VRGNG ) as StatistisID
                    ,( Select VALUTYP from staging.TKA09
                    WHERE KOKRS = SUBSTRING(CP.OBJNR,3,4)
                    AND VERSN = CP.VERSN ) as ValuatioNView,[DebitCredit],[Currency],[PeriodBlock],[UnitOfMeasure]
,'WTG012'           [ActualTC]
,'12'               [Month]
,[Dec]              [Value],Scenario [Type],[DebitType],[TimeStamp] [TIMESTMP],[CompanyCode],[FunctionalArea],[Segment],[Fund],[GrantNumber] [Grant],[BudgetPeriod],[LoadDate]
from #Costs CP

truncate table dbo.ActualBudgetCosts

insert into dbo.ActualBudgetCosts
( [Ledger]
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
 ,[StatistisID]
 ,[ValuatioNView]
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
	 then ( select BUKRS FROM ecc.RD_CostCenter   cc             
	   where cc.KOSTL = SUBSTRING(OBJECTNUMBER,7,10) 
	       and DATBI = '9999-12-31' )
		  else CompanyCode end  as CompanyCode   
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
      ,[StatistisID]
      ,[ValuatioNView]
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
      ,[Year]
      ,[ValueType]
      ,[Version]
      ,[CostElement]
      ,[BusTran]
      ,[ValueTypeReporting]
      ,[MeasureTypeReporting]
      ,[ValueTypeDetailReporting]
      ,[StatistisID]
      ,[ValuatioNView]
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
  FROM [dbo].[ActualBudgetCostsStg]
) A



